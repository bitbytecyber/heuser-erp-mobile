import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/student/domain/fees_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';

import '../student_fixtures.dart';

void main() {
  final fees = feesFixture('fees');
  final bill = fees.children.single.invoices.single;

  test('summary from the household totals (captured)', () {
    expect(feeSummary(fees), (
      outstanding: 600000,
      overdue: 0,
      paid: 0,
      billed: 600000,
    ));
    expect(feeSummary(feesFixture('fees_empty')).outstanding, 0);
  });

  test('a bill with money owing is unpaid; settled or closed ones are not', () {
    expect(isUnpaid(bill), isTrue);
    expect(isUnpaid(bill.copyWith(outstandingAmount: '0.00')), isFalse);
    expect(isUnpaid(bill.copyWith(status: 'cancelled')), isFalse);
    expect(isUnpaid(bill.copyWith(status: 'draft')), isFalse);
  });

  test('order: overdue, then due soonest, then settled newest first', () {
    final soon = bill.copyWith(id: 2, dueDate: '2026-12-01');
    final late = bill.copyWith(id: 3, isOverdue: true, dueDate: '2026-11-01');
    final paidOld = bill.copyWith(
      id: 4,
      outstandingAmount: '0.00',
      issueDate: '2026-09-01',
    );
    final paidNew = bill.copyWith(
      id: 5,
      outstandingAmount: '0.00',
      issueDate: '2026-10-01',
    );
    final f = fees.copyWith(
      children: [
        FeeChild(invoices: [paidOld, bill, soon]),
        FeeChild(invoices: [paidNew, late]),
      ],
    );
    expect(invoicesInOrder(f).map((i) => i.id), [3, 2, 1, 5, 4]);
  });
}
