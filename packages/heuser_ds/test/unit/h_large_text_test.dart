import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

/// The accessibility text sizes: labels grow their container rather than
/// being cut.
void main() {
  Future<void> pump(WidgetTester tester, Widget child, double scale) async {
    final data = HThemeData.fromPreset(
      kHeuserClassic,
      dark: false,
      reduceMotion: true,
    );
    await tester.pumpWidget(
      CupertinoApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(scale)),
          child: HThemeScope(
            animate: false,
            data: data,
            child: Center(child: SizedBox(width: 360, child: child)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a button grows with its label at the largest size', (
    tester,
  ) async {
    final button = HButton.filled(
      label: 'Set homework',
      size: HButtonSize.sm,
      onPressed: () {},
    );
    await pump(tester, button, 1);
    expect(tester.getSize(find.byType(HButton)).height, HButtonSize.sm.height);
    await pump(tester, button, 3);
    final label = tester.getRect(find.text('Set homework'));
    final box = tester.getRect(find.byType(HButton));
    expect(box.height, greaterThan(HButtonSize.sm.height));
    expect(box.top, lessThanOrEqualTo(label.top));
    expect(box.bottom, greaterThanOrEqualTo(label.bottom));
  });

  testWidgets('a list tile title wraps freely only at accessibility sizes', (
    tester,
  ) async {
    int? lines() =>
        tester.widget<Text>(find.text('Staff leave and HR meetings')).maxLines;
    const tile = HListTile(title: 'Staff leave and HR meetings');
    await pump(tester, tile, 1);
    expect(lines(), 2);
    await pump(tester, tile, 3);
    expect(lines(), greaterThan(2));
    final line = tester.getSize(find.text('Staff leave and HR meetings'));
    expect(line.height, greaterThan(3 * 17 * 2));
  });

  testWidgets('a row value moves under the title at accessibility sizes', (
    tester,
  ) async {
    const tile = HListTile(title: 'Appearance', additionalInfo: 'Classic');
    await pump(tester, tile, 1);
    final t1 = tester.getRect(find.text('Appearance'));
    final v1 = tester.getRect(find.text('Classic'));
    expect(v1.left, greaterThan(t1.right));
    await pump(tester, tile, 3);
    final t3 = tester.getRect(find.text('Appearance'));
    final v3 = tester.getRect(find.text('Classic'));
    expect(v3.top, greaterThanOrEqualTo(t3.bottom - 1));
  });

  testWidgets('avatar initials stay inside the circle at any text size', (
    tester,
  ) async {
    const avatar = HAvatar(name: 'Talha Naqvi', size: HAvatarSize.lg);
    await pump(tester, const Center(child: avatar), 3);
    final circle = tester.getRect(find.byType(HAvatar));
    final initials = tester.getRect(find.text('TN'));
    expect(circle.contains(initials.topLeft), isTrue);
    expect(circle.contains(initials.bottomRight), isTrue);
  });
}
