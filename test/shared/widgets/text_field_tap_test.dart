import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

import '../../helpers/pump_page.dart';

void main() {
  testWidgets('the whole box of a text field takes the tap', (t) async {
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await pumpPage(
      t,
      Center(
        child: HTextField(label: 'Email', focusNode: focus),
      ),
    );
    final box = t.getRect(find.byType(HTextField));
    // The bottom corner: inside the frame, below and left of the text line.
    await t.tapAt(box.bottomLeft + const Offset(4, -4));
    await t.pump();
    expect(focus.hasFocus, isTrue);
  });
}
