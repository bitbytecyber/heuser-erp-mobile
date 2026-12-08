import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/student/presentation/results/result_rows.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_results.dart';

import '../../../../helpers/pump_page.dart';

void main() {
  const m = MarkRow(
    title: 'AS Chemistry — November test',
    subject: 'Chemistry',
    date: '2026-11-23',
    marks: 43,
    maxMarks: 50,
    percent: 86,
  );

  Future<(Rect, Rect)> boxes(WidgetTester tester, double scale) async {
    // iPhone 17 Pro: 402 pt wide.
    tester.view
      ..physicalSize = const Size(1206, 2622)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await pumpPage(
      tester,
      const SingleChildScrollView(child: MarkRowView(m)),
      textScale: scale,
    );
    return (
      tester.getRect(find.text('Chemistry')),
      tester.getRect(find.textContaining('50')),
    );
  }

  testWidgets('the mark sits beside the subject at the default size', (
    tester,
  ) async {
    final (subject, mark) = await boxes(tester, 1);
    expect(mark.left, greaterThan(subject.right));
  });

  testWidgets('the mark goes under the details at the largest size', (
    tester,
  ) async {
    final (subject, mark) = await boxes(tester, 3.1);
    expect(mark.top, greaterThan(subject.bottom));
    expect(tester.takeException(), isNull);
  });
}
