import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_counselling.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/leave_rules.dart';

import '../../../features/student/student_fixtures.dart';

void main() {
  final now = DateTime(2026, 11, 29, 15);
  final tomorrow = DateTime(2026, 11, 30);

  test('leave starts tomorrow at the earliest', () {
    expect(earliestLeaveDay(now), tomorrow);
    expect(earliestLeaveDay(DateTime(2026, 12, 31, 23)), DateTime(2027));
  });

  group('checkLeaveForm', () {
    test('a good form has no problems', () {
      expect(
        checkLeaveForm(
          start: tomorrow,
          end: tomorrow,
          reason: 'Wedding',
          now: now,
          documentBytes: 1000,
        ),
        isEmpty,
      );
    });

    test('every problem, keyed by backend field', () {
      expect(checkLeaveForm(start: null, end: null, reason: ' ', now: now), {
        'start_date': LeaveFormProblem.pickDates,
        'reason': LeaveFormProblem.reasonRequired,
      });
      expect(
        checkLeaveForm(
          start: DateTime(2026, 11, 29),
          end: DateTime(2026, 11, 28),
          reason: 'x' * 256,
          now: now,
          documentBytes: leaveDocumentMaxBytes + 1,
        ),
        {
          'start_date': LeaveFormProblem.tooSoon,
          'end_date': LeaveFormProblem.endBeforeStart,
          'reason': LeaveFormProblem.reasonTooLong,
          'document': LeaveFormProblem.documentTooLarge,
        },
      );
    });
  });

  group('leaveFieldErrors', () {
    test('an OpsError names its field; one without goes under ""', () {
      expect(
        leaveFieldErrors(
          const Failure.validation(
            code: 'reason_required',
            message: 'Say why.',
            details: {'field': 'reason'},
          ),
        ),
        {'reason': 'Say why.'},
      );
      expect(
        leaveFieldErrors(
          const Failure.validation(code: 'overlap', message: 'Overlap.'),
        ),
        {'': 'Overlap.'},
      );
    });

    test('DRF field errors come through; others give nothing', () {
      expect(
        leaveFieldErrors(
          const Failure.validation(
            code: 'invalid',
            fieldErrors: {'document': 'Too big.'},
          ),
        ),
        {'document': 'Too big.'},
      );
      expect(leaveFieldErrors(const Failure.timeout()), isEmpty);
    });
  });

  test('commitments: awaiting soonest deadline first, the rest apart', () {
    final all = counsellingFixture('counselling').commitments;
    expect(awaitingAnswer(all), hasLength(3));
    expect(
      awaitingAnswer(all).every((c) => c.status == CommitmentStatus.awaiting),
      isTrue,
    );
    const a = Commitment(id: 1, answerBy: '2026-12-05');
    const b = Commitment(id: 2, answerBy: '2026-12-01');
    expect(awaitingAnswer([a, b]).map((c) => c.id), [2, 1]);
    expect(answeredCommitments(all), hasLength(5));
    expect(
      answeredCommitments(all)
          .any((c) => c.status == CommitmentStatus.awaiting),
      isFalse,
    );
  });

  test('leave order: pending soonest first, then decided newest first', () {
    final rows = leaveInOrder(leaveFixture('leave').leave);
    expect(rows.map((r) => r.startDate).take(3), [
      '2026-12-04',
      '2026-12-08',
      '2026-12-21',
    ]);
    expect(rows.last.startDate, '2026-09-30');
  });

  test('date labels', () {
    expect(dateRangeLabel('2026-12-04', '2026-12-04'), '4 Dec');
    expect(dateRangeLabel('2026-12-08', '2026-12-09'), '8–9 Dec');
    expect(dateRangeLabel('2026-11-30', '2026-12-02'), '30 Nov – 2 Dec');
    expect(dateRangeLabel('x', 'y'), 'x – y');
    expect(isoDateLabel('2026-12-02', 'd MMM'), '2 Dec');
    expect(isoDateLabel(null, 'd MMM'), '');
    expect(isoDateLabel('soon', 'd MMM'), 'soon');
  });
}
