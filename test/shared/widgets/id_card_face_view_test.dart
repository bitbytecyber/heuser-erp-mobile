import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/shared/widgets/id_card_face_view.dart';

import '../../helpers/pump_page.dart';

void main() {
  testWidgets('the ID stays on one line at the largest text size', (
    tester,
  ) async {
    // iPhone 17 Pro: 402 pt wide.
    tester.view
      ..physicalSize = const Size(1206, 2622)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await pumpPage(
      tester,
      const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: IdCardFaceView(
            name: 'Talha Naqvi',
            idLine: 'ID 2026000002',
            lines: ['Heuser College'],
            code: 'HEU-L9Y8YVNT',
            barcodeMissing: 'No barcode yet',
          ),
        ),
      ),
      textScale: 3.1,
    );
    final p = tester.renderObject<RenderParagraph>(
      find.descendant(
        of: find.text('ID 2026000002'),
        matching: find.byType(RichText),
      ),
    );
    expect(p.didExceedMaxLines, isFalse);
    // One line: as tall as the text laid out with no width limit.
    expect(
      p.size.height,
      lessThanOrEqualTo(p.getMaxIntrinsicHeight(double.infinity) + 0.5),
    );
    expect(tester.takeException(), isNull);
  });
}
