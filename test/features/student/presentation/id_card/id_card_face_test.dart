import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/id_card_face.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/id_card.dart';

import '../../../../helpers/pump_page.dart';

void main() {
  Future<void> pump(WidgetTester tester, IdCard card) => pumpPage(
    tester,
    IdCardFace(
      bundle: IdCardBundle(card: card),
      campus: 'Campus',
    ),
  );

  testWidgets('no barcode issued yet sends the student to the office', (
    tester,
  ) async {
    await pump(tester, const IdCard(fullName: 'Ali', stdId: 'A-1'));
    expect(
      find.text('No barcode yet. Ask the ID card office.'),
      findsOneWidget,
    );
    expect(
      find.text('The barcode will show once you are online.'),
      findsNothing,
    );
  });

  testWidgets('an issued barcode not fetched yet waits for signal', (
    tester,
  ) async {
    await pump(
      tester,
      const IdCard(fullName: 'Ali', stdId: 'A-1', barcode: 'HEU-1'),
    );
    expect(
      find.text('The barcode will show once you are online.'),
      findsOneWidget,
    );
  });
}
