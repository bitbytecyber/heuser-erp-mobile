import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/my_hr.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/complaint_draft.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/leave_draft.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_rules.dart';

import '../staff_fixtures.dart';

void main() {
  group('LeaveDraft (leave_requests.py rules)', () {
    test('both days, in order, at most 90, with a reason', () {
      expect(const LeaveDraft().problems(), {
        LeaveProblem.dates,
        LeaveProblem.reason,
      });
      final d = LeaveDraft(
        from: DateTime(2026, 12, 2),
        to: DateTime(2026, 12, 4),
        reason: ' Family ',
      );
      expect(d.problems(), isEmpty);
      expect((d.span, d.days), (3, 3));
      expect(d.copyWith(to: DateTime(2026, 12)).problems(), {
        LeaveProblem.order,
      });
      expect(d.copyWith(to: DateTime(2027, 3)).problems(), isEmpty);
      expect(d.copyWith(to: DateTime(2027, 3, 2)).problems(), {
        LeaveProblem.tooLong,
      });
    });

    test('a half day only for a single day; the body', () {
      final one = LeaveDraft(
        from: DateTime(2026, 12, 2),
        to: DateTime(2026, 12, 2),
        halfDay: true,
        reason: 'r',
        leaveType: 'casual-id',
      );
      expect((one.isHalfDay, one.days), (true, 0.5));
      expect(one.body(1), {
        'campus': 1,
        'leave_type': 'casual-id',
        'from_date': '2026-12-02',
        'to_date': '2026-12-02',
        'half_day': true,
        'reason': 'r',
      });
      final two = one.copyWith(to: DateTime(2026, 12, 3), leaveType: null);
      expect((two.isHalfDay, two.days), (false, 2));
      expect(two.body(1).containsKey('leave_type'), isFalse);
      expect(const LeaveDraft().days, isNull);
    });
  });

  test('ComplaintDraft (file_complaint rules)', () {
    final today = DateTime(2026, 12, 2);
    expect(const ComplaintDraft().problems(today), {
      ComplaintProblem.complainant,
      ComplaintProblem.subjects,
      ComplaintProblem.description,
    });
    const d = ComplaintDraft(
      complainant: 1,
      subjects: {2: 'B'},
      description: ' x ',
    );
    expect(d.problems(today), isEmpty);
    expect(d.copyWith(subjects: {1: 'A', 2: 'B'}).problems(today), {
      ComplaintProblem.subjects,
    });
    expect(d.copyWith(incidentOn: DateTime(2026, 12, 3)).problems(today), {
      ComplaintProblem.date,
    });
    expect(
      d.copyWith(incidentOn: DateTime(2026, 12)).body(1)['incident_on'],
      '2026-12-01',
    );
    expect(d.body(1)['description'], 'x');
  });

  test('money and days as people say them', () {
    expect(paisa(106419), 10641900);
    expect(paisa(3895.83), 389583);
    expect((daysText(1), daysText(0.5), daysText(14.0)), ('1', '0.5', '14'));
    expect(daysFromString('14.00'), '14');
    expect(daysFromString('x'), '0');
  });

  test(
    'payslip lines group under their headings in printed order (captured)',
    () {
      final g = groupLines(fixturePayslips().results.first.lines);
      expect(g.map((x) => x.$1), [
        'earning',
        'deduction',
        'statutory',
        'employer_contribution',
      ]);
      expect(g.first.$2.map((l) => l.label), [
        'Basic Salary',
        'House Rent Allowance',
      ]);
      expect(g[1].$2.map((l) => l.label), [
        'Medical Insurance',
        'Unpaid days (1)',
      ]);
    },
  );

  test('a month at the gate (captured November)', () {
    final t = gateTally(fixtureHr(november: true).days);
    expect(t, (present: 19, late: 1, absent: 1, leave: 1, missing: 1));
    expect(gateTally(const [GateDay(date: 'd', lateMinutes: 4)]).late, 1);
  });

  test('months', () {
    expect(shiftMonth('2026-01', -1), '2025-12');
    expect(shiftMonth('2026-12', 1), '2027-01');
    expect(monthOf(DateTime(2026, 3, 9)), '2026-03');
  });
}
