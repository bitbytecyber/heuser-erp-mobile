import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';

import '../../../features/student/attendance_fixtures.dart';

void main() {
  test('markKind reads every backend state', () {
    expect(
      [
        for (final s in [
          'present',
          'late',
          'absent',
          'bunk',
          'not_attended',
          'excused',
          'suspended',
          'held',
          'new_one',
          null,
        ])
          markKind(s),
      ],
      [
        MarkKind.present,
        MarkKind.late,
        MarkKind.absent,
        MarkKind.bunk,
        MarkKind.notAttended,
        MarkKind.excused,
        MarkKind.suspended,
        MarkKind.held,
        MarkKind.other,
        MarkKind.other,
      ],
    );
    expect(MarkKind.values.where(isMissed), [
      MarkKind.absent,
      MarkKind.bunk,
      MarkKind.notAttended,
    ]);
  });

  test('months: first, shift across a year, Monday-first grid', () {
    expect(firstOfMonth(DateTime(2026, 11, 30, 9)), DateTime(2026, 11));
    expect(shiftMonth(DateTime(2026), -1), DateTime(2025, 12));
    expect(shiftMonth(DateTime(2026, 12), 1), DateTime(2027));
    // November 2026 starts on a Sunday: six blanks, then 1–30, padded.
    final weeks = monthGrid(DateTime(2026, 11, 17));
    expect(weeks, hasLength(6));
    expect(weeks.every((w) => w.length == 7), isTrue);
    expect(weeks.first.take(6), everyElement(isNull));
    expect(weeks.first.last, DateTime(2026, 11));
    expect(weeks.last.first, DateTime(2026, 11, 30));
    expect(weeks.last.skip(1), everyElement(isNull));
    // February 2027 starts on a Monday and fills four weeks exactly.
    expect(monthGrid(DateTime(2027, 2)), hasLength(4));
  });

  test('dayOf and initialDay (captured November and October)', () {
    final nov = monthFixture('calendar_2026_11');
    expect(dayOf(nov, DateTime(2026, 11, 17, 15))!.classes, hasLength(4));
    expect(dayOf(nov, DateTime(2026, 12)), isNull);
    expect(initialDay(nov, DateTime(2026, 11, 30, 18)), DateTime(2026, 11, 30));
    // A past month opens on its last day with marks.
    final oct = monthFixture('calendar_2026_10');
    expect(initialDay(oct, DateTime(2026, 11, 30)), DateTime(2026, 10, 30));
    expect(
      initialDay(const AttendanceMonth(month: '2026-12'), DateTime(2026, 12)),
      isNull,
    );
  });

  test('excuseOf: leave, an Exemption (reason hidden or not), other', () {
    expect(excuseOf(null), isNull);
    final leave = excuseOf(
      const ExcusedBy(
        kind: 'leave',
        leave: 14,
        startDate: '2026-11-17',
        endDate: '2026-11-18',
      ),
    );
    expect(leave, isA<LeaveExcuse>());
    expect((leave! as LeaveExcuse).leaveId, 14);
    final trip =
        excuseOf(
              const ExcusedBy(
                kind: 'exemption',
                department: 'Student Affairs & Discipline',
                reason: 'Sports / Co-curricular',
                offCampus: true,
              ),
            )!
            as ExemptionExcuse;
    expect(
      (trip.department, trip.reason, trip.offCampus),
      ('Student Affairs & Discipline', 'Sports / Co-curricular', true),
    );
    final hidden =
        excuseOf(const ExcusedBy(kind: 'exemption', department: 'Finance'))!
            as ExemptionExcuse;
    expect(hidden.reason, isNull);
    expect(
      (excuseOf(const ExcusedBy(kind: 'hold', label: 'Called to an office'))!
              as OtherExcuse)
          .label,
      'Called to an office',
    );
  });

  test('classesToRecover: Media Studies needs the next 5 to reach 85', () {
    // 69 of 82 = 84.1 %; 74 of 87 = 85.06 %.
    expect(classesToRecover(attended: 69, delivered: 82, requirement: 85), 5);
    expect(
      classesToRecover(attended: 79, delivered: 81, requirement: 85),
      isNull,
    );
    // Not enough classes left: out of reach.
    expect(
      classesToRecover(
        attended: 10,
        delivered: 40,
        requirement: 85,
        remaining: 20,
      ),
      isNull,
    );
    expect(
      classesToRecover(attended: 0, delivered: 0, requirement: 85),
      isNull,
    );
    expect(
      classesToRecover(attended: 9, delivered: 10, requirement: 100),
      isNull,
    );
  });

  test('marksFor and filterCounts (captured Media Studies)', () {
    final h = subjectFixture('subject_media');
    final counts = filterCounts(h);
    expect(counts, {
      MarkFilter.all: 86,
      MarkFilter.missed: 13,
      MarkFilter.late: 0,
      MarkFilter.excused: 3,
    });
    final all = marksFor(h, MarkFilter.all);
    expect(all.first.date, '2026-11-30'); // newest first
    expect(marksFor(h, MarkFilter.excused).map((c) => c.date), [
      '2026-11-25',
      '2026-11-18',
      '2026-11-17',
    ]);
  });

  test('crpWithFigures keeps active places with a figure', () {
    final mine = attendanceCrpFixture().mine;
    expect(crpWithFigures(mine).map((p) => p.crpName), [
      'Media & journalism',
      'Debating & public speaking',
    ]);
    expect(crpWithFigures(const [CrpPlace(id: 1, status: 'active')]), isEmpty);
  });

  test('gateToday: only a copy of today says anything', () {
    final home = homeGateFixture();
    final gate = gateToday(home, DateTime(2026, 11, 30, 18))!;
    expect(gate.entered, DateTime.parse('2026-11-30T07:52:00+05:00').toLocal());
    expect(gate.left, DateTime.parse('2026-11-30T14:08:00+05:00').toLocal());
    expect(gateToday(home, DateTime(2026, 12, 1, 8)), isNull);
    expect(gateToday(null, DateTime(2026, 11, 30)), isNull);
    final noExit = home.copyWith(
      gate: const GateTimes(inAt: '2026-11-30T07:52:00+05:00'),
    );
    expect(gateToday(noExit, DateTime(2026, 11, 30))!.left, isNull);
  });
}
