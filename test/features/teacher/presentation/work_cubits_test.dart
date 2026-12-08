import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/discipline_record.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_lookup.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_pick.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meeting_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/changes/change_form_cubit.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/discipline/discipline_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/meetings/meeting_cubits.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:mocktail/mocktail.dart';

import 'teacher_fakes.dart';
import 'work_fakes.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(const DisciplineDraft());
    registerFallbackValue(const MeetingDraft());
    registerFallbackValue(const ChangeDraft());
    registerFallbackValue(const ExemptionDraft());
    registerFallbackValue((comment: '', status: ''));
  });

  group('DisciplineFormCubit', () {
    late MockDisciplineRepository repo;
    setUp(() => repo = MockDisciplineRepository());

    test('refuses an incomplete draft and shows why', () async {
      final c = DisciplineFormCubit(repo, userId: 1);
      await c.submit();
      expect(c.state.checked, isTrue);
      verifyNever(() => repo.create(any()));
      await c.close();
    });

    blocTest<DisciplineFormCubit, dynamic>(
      'sends once; the record comes back',
      build: () {
        when(() => repo.create(any())).thenAnswer(
          (_) async => res.ok(const DisciplineCase(id: 'x', student: 1)),
        );
        return DisciplineFormCubit(repo, userId: 1);
      },
      act: (c) async {
        c.edit((d) => d.copyWith(student: 1, description: 'Left early'));
        await Future.wait([c.submit(), c.submit()]);
      },
      verify: (c) {
        verify(() => repo.create(any())).called(1);
        expect(c.state.done!.id, 'x');
        expect(c.state.sending, isFalse);
      },
    );

    test('a refusal keeps the draft; the search throws on a failure', () async {
      when(() => repo.create(any()))
          .thenAnswer((_) async => res.fail(const Failure.forbidden()));
      when(() => repo.searchStudents(any(), userId: 1))
          .thenAnswer((_) async => res.fail(const Failure.noConnection()));
      final c = DisciplineFormCubit(repo, userId: 1)
        ..edit((d) => d.copyWith(student: 1, description: 'x'));
      await c.submit();
      expect(c.state.failure, isA<Forbidden>());
      expect(c.state.draft.student, 1);
      await expectLater(c.students('a', 0), throwsException);
      c.edit((d) => d);
      expect(c.state.failure, isNull);
      await c.close();
    });

    test('found students come back', () async {
      when(() => repo.searchStudents('a', userId: 1)).thenAnswer(
        (_) async => res.ok(const [StudentPick(id: 1, fullName: 'A')]),
      );
      final c = DisciplineFormCubit(repo, userId: 1);
      expect((await c.students('a', 0)).single.id, 1);
      await c.close();
    });
  });

  test(
    'ChangeFormCubit raises for the teacher; one page of students',
    () async {
      final repo = MockChangesRepository();
      final students = MockStudentsRepository();
      when(() => students.search('al', userId: 1)).thenAnswer(
        (_) async => res.ok(const [StudentHit(student: 1, fullName: 'Ali')]),
      );
      when(() => repo.raise(any(), userId: 1)).thenAnswer(
        (_) async => res.fail(const Failure.validation(code: 'already_open')),
      );
      final c = RaiseChangeCubit(repo, students, userId: 1);
      expect((await c.students('al', 0)).single.student, 1);
      expect(await c.students('al', 20), isEmpty);
      c.edit((d) => d.copyWith(student: 1, course: 14));
      await c.submit();
      expect(c.state.failure, isA<Validation>());
      await c.close();
    },
  );

  test('MeetingFormCubit sends the draft as the user', () async {
    final repo = MockMeetingsRepository();
    when(() => repo.invite(any(), userId: 1))
        .thenAnswer((_) async => res.ok(const PtmRequest(id: 'a', student: 1)));
    when(() => repo.searchStudents('a', userId: 1))
        .thenAnswer((_) async => res.ok(const [StudentPick(id: 1)]));
    final c = MeetingFormCubit(repo, userId: 1)
      ..edit(
        (d) =>
            d.copyWith(student: 1, guardians: {2}, subject: 's', message: 'm'),
      );
    expect(await c.students('a', 0), hasLength(1));
    await c.submit();
    expect(c.state.done!.id, 'a');
    await c.close();
  });

  group('ExemptionFormCubit', () {
    test(
      'starts today from now for an hour, rounded to five minutes',
      () async {
        final c = ExemptionFormCubit(
          MockExemptionsRepository(),
          userId: 1,
          now: DateTime(2026, 12, 2, 9, 7),
        );
        expect(c.state.draft.startsAt, 9 * 60 + 5);
        expect(c.state.draft.endsAt, 10 * 60 + 5);
        expect(c.state.draft.date, DateTime(2026, 12, 2));
        await c.close();
      },
    );

    test(
      'students: added once, removed, a whole class, and the searches',
      () async {
        final repo = MockExemptionsRepository();
        when(() => repo.groupStudents(7, any())).thenAnswer(
          (_) async => res.ok(const [
            ExemptStudent(student: 1),
            ExemptStudent(student: 2),
          ]),
        );
        when(() => repo.groupStudents(8, any()))
            .thenAnswer((_) async => res.fail(const Failure.noConnection()));
        when(() => repo.searchStudents('ah', userId: 1))
            .thenAnswer((_) async => res.ok(const [ExemptStudent(student: 3)]));
        when(() => repo.searchGroups('bio', userId: 1))
            .thenAnswer((_) async => res.ok(const [ExemptGroup(id: 7)]));
        final c = ExemptionFormCubit(repo, userId: 1)
          ..addStudent(const ExemptStudent(student: 1))
          ..addStudent(const ExemptStudent(student: 1));
        expect(c.state.draft.students.length, 1);
        await c.addGroup(const ExemptGroup(id: 7));
        expect([for (final s in c.state.draft.students) s.student], [1, 2]);
        c.removeStudent(1);
        expect([for (final s in c.state.draft.students) s.student], [2]);
        await c.addGroup(const ExemptGroup(id: 8));
        expect(c.state.failure, isA<NoConnection>());
        expect(await c.students('a', 0), isEmpty); // one letter: not asked
        expect((await c.students('ah', 0)).single.student, 3);
        expect((await c.groups('bio', 0)).single.id, 7);
        expect(await c.groups('bio', 100), isEmpty);
        await c.close();
      },
    );

    test('a later start moves an earlier end on', () {
      const d = ExemptionDraft(startsAt: 600, endsAt: 660);
      expect(d.withStart(700).endsAt, 760);
      expect(d.withStart(610).endsAt, 660);
      expect(d.withStart(23 * 60 + 30).endsAt, 23 * 60 + 55);
    });
  });

  test('an action state starts idle', () {
    expect(const ActionState<int>().busy, isFalse);
  });
}
