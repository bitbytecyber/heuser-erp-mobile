import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/student_filter.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/students/student_case_cubit.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/students/student_query_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../counselling_fixtures.dart';
import 'counselling_fakes.dart';

void main() {
  setUpAll(registerCounsellingFallbacks);
  late MockCounsellingRepository repo;
  setUp(() => repo = MockCounsellingRepository());
  const refused = Failure.forbidden(message: 'Only the student’s counsellor');
  CounselledStudent row(String name) =>
      fixtureStudents().students.firstWhere((s) => s.name == name);
  StudentCaseCubit cubit(CounselledStudent s) =>
      StudentCaseCubit(repo, student: s, userId: 7);

  group('StudentCaseCubit', () {
    test('raise a flag: the row shows it and says what was done', () async {
      when(() => repo.raiseFlag(any(), any(), userId: any(named: 'userId')))
          .thenAnswer(
            (_) async => res.ok(const CounsellingFlag(id: 3, note: 'Late')),
          );
      final c = cubit(row('Ahmed Abbasi'));
      expect(await c.raiseFlag('Late'), isTrue);
      expect(c.state.student.counsellingFlag!.id, 3);
      expect(
        (c.state.done, c.state.seq, c.state.busy),
        (StudentDone.flagged, 1, false),
      );
      verify(() => repo.raiseFlag(2266, 'Late', userId: 7)).called(1);
    });

    test('a refused flag keeps the row and carries the failure', () async {
      when(() => repo.raiseFlag(any(), any(), userId: any(named: 'userId')))
          .thenAnswer((_) async => res.fail(refused));
      final c = cubit(row('Ahmed Abbasi'));
      expect(await c.raiseFlag('Late'), isFalse);
      expect(
        (c.state.failure, c.state.student.counsellingFlag, c.state.seq),
        (refused, null, 0),
      );
    });

    test('clear the flag; nothing to clear does nothing', () async {
      when(() => repo.clearFlag(any(), any()))
          .thenAnswer((_) async => res.ok(null));
      final flagged = cubit(row('Yahya Memon'));
      expect(await flagged.clearFlag('ok'), isTrue);
      expect(flagged.state.student.counsellingFlag, isNull);
      expect(flagged.state.done, StudentDone.cleared);
      expect(await cubit(row('Ahmed Abbasi')).clearFlag('ok'), isFalse);
      verify(() => repo.clearFlag(2, 'ok')).called(1);
    });

    test('a refused clear keeps the flag', () async {
      when(() => repo.clearFlag(any(), any()))
          .thenAnswer((_) async => res.fail(refused));
      final c = cubit(row('Yahya Memon'));
      expect(await c.clearFlag('ok'), isFalse);
      expect(c.state.student.counsellingFlag, isNotNull);
      expect(c.state.failure, refused);
    });

    test(
      'lift the freeze; a refusal keeps it; no freeze does nothing',
      () async {
        when(() => repo.lift(any(), any()))
            .thenAnswer((_) async => res.ok(null));
        final c = cubit(row('Dua Baig'));
        expect(await c.lift(''), isTrue);
        expect(
          (c.state.student.freeze, c.state.done),
          (null, StudentDone.lifted),
        );
        when(() => repo.lift(any(), any()))
            .thenAnswer((_) async => res.fail(refused));
        final d = cubit(row('Dua Baig'));
        expect(await d.lift(''), isFalse);
        expect(d.state.student.freeze, isNotNull);
        expect(await cubit(row('Ahmed Abbasi')).lift(''), isFalse);
      },
    );

    test('a second action while one is on its way is ignored', () async {
      final gate = Completer<res.Result<void>>();
      when(() => repo.clearFlag(any(), any())).thenAnswer((_) => gate.future);
      final c = cubit(row('Yahya Memon'));
      final first = c.clearFlag('a');
      expect(c.state.busy, isTrue);
      expect(await c.clearFlag('b'), isFalse);
      gate.complete(res.ok(null));
      expect(await first, isTrue);
    });

    test(
      'a freeze or recommendation the form sent; seed only before an action',
      () {
        final c = cubit(
          const CounselledStudent(student: 2266, name: 'Ahmed Abbasi'),
        )..seed(row('Ahmed Abbasi'));
        expect(c.state.student.stdId, '2025000135');
        c.frozen(const FreezeMark(id: 9, reason: 'r'));
        expect(
          (c.state.student.freeze!.id, c.state.done),
          (9, StudentDone.frozen),
        );
        c.recommended(
          const Recommendation(id: 4, wants: 'suspension', at: '2026-12-02'),
        );
        expect(c.state.student.recommendation!.wants, 'suspension');
        expect(c.state.done, StudentDone.recommended);
        c.seed(row('Ahmed Bukhari'));
        expect(c.state.student.name, 'Ahmed Abbasi');
        expect(c.state.seq, 2);
      },
    );

    test('a closed cubit ignores a late answer', () async {
      final gate = Completer<res.Result<CounsellingFlag>>();
      when(() => repo.raiseFlag(any(), any(), userId: any(named: 'userId')))
          .thenAnswer((_) => gate.future);
      final c = cubit(row('Ahmed Abbasi'));
      final f = c.raiseFlag('x');
      await c.close();
      gate.complete(res.ok(const CounsellingFlag(id: 1)));
      expect(await f, isFalse);
    });
  });

  test('StudentQueryCubit keeps the filter and the search apart', () {
    final c = StudentQueryCubit()
      ..pick(StudentFilter.frozen)
      ..search('dua');
    expect(c.state, (filter: StudentFilter.frozen, text: 'dua'));
    c.pick(StudentFilter.all);
    expect(c.state.text, 'dua');
  });
}
