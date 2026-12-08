import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/results_rules.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_results.dart';
import 'package:mocktail/mocktail.dart';

import '../student_fixtures.dart';

class _Repo extends Mock implements StudentRepository;

void main() {
  test('soonest first: by date, then time, untimed last in a day', () {
    const a = UpcomingAssessment(subject: 'A', date: '2026-12-04');
    const b = UpcomingAssessment(
      subject: 'B',
      date: '2026-12-04',
      startsAt: '09:00:00',
    );
    const c = UpcomingAssessment(subject: 'C', date: '2026-12-01');
    expect(soonestFirst([a, b, c]).map((x) => x.subject), ['C', 'B', 'A']);
  });

  test('markLabel drops .0, keeps halves', () {
    expect(markLabel(47), '47');
    expect(markLabel(47.5), '47.5');
  });

  group('markFigure', () {
    final sat = StudentResults.fromJson(
      fixtureJson('results')! as Map<String, dynamic>,
    ).marks.first;

    test('a marked paper: marks / max and the percent (captured)', () {
      final f = markFigure(sat) as Scored;
      expect((f.marks, f.max, f.percent), ('47', '50', '94'));
    });

    test('zero shows its 0', () {
      final f = markFigure(
        sat.copyWith(state: MarkState.zero, marks: null),
      ) as Scored;
      expect((f.marks, f.max, f.percent), ('0', '50', '0'));
    });

    test('excused and unknown states show no figure', () {
      expect(
        markFigure(sat.copyWith(state: MarkState.excused)),
        isA<NotScored>(),
      );
      expect(
        (markFigure(sat.copyWith(state: MarkState.unknown)) as NotScored).state,
        MarkState.unknown,
      );
      expect(markFigure(sat.copyWith(marks: null)), isA<NotScored>());
    });

    test('a missing max or percent is left out', () {
      final f =
          markFigure(sat.copyWith(maxMarks: null, percent: null)) as Scored;
      expect((f.max, f.percent), (null, null));
    });
  });

  group('restrictionBehind', () {
    late _Repo repo;
    setUp(() => repo = _Repo());

    test('a 403 asks home/ and returns its restriction', () async {
      when(() => repo.fetchHome(userId: 1)).thenAnswer(
        (_) async => res.ok<StudentHome>(homeFixture('home_restricted')),
      );
      final r = await restrictionBehind(
        const Failure.forbidden(),
        repo,
        userId: 1,
      );
      expect(r?.office, "Head of Academics' office");
    });

    test('a 403 without a restriction, or home failing, is null', () async {
      when(() => repo.fetchHome(userId: 1))
          .thenAnswer((_) async => res.ok<StudentHome>(homeFixture('home')));
      expect(
        await restrictionBehind(const Failure.forbidden(), repo, userId: 1),
        isNull,
      );
      when(
        () => repo.fetchHome(userId: 1),
      ).thenAnswer((_) async => res.fail<StudentHome>(const Failure.timeout()));
      expect(
        await restrictionBehind(const Failure.forbidden(), repo, userId: 1),
        isNull,
      );
    });

    test('other failures never ask', () async {
      expect(
        await restrictionBehind(const Failure.timeout(), repo, userId: 1),
        isNull,
      );
      verifyNever(() => repo.fetchHome(userId: any(named: 'userId')));
    });
  });
}
