import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/sync/unsent_line.dart';

void main() {
  final t = AppLocale.en.buildSync();

  test('the sign-out warning names what would be lost, in English', () {
    expect(unsentLine(t, registers: 0, sheets: 0), isNull);
    expect(
      unsentLine(t, registers: 1, sheets: 0),
      startsWith('1 register is still on this phone. Signing out deletes it.'),
    );
    expect(
      unsentLine(t, registers: 2, sheets: 0),
      startsWith(
        '2 registers are still on this phone. Signing out deletes them.',
      ),
    );
    expect(
      unsentLine(t, registers: 0, sheets: 1),
      startsWith('1 sheet of marks is still on this phone.'),
    );
    expect(
      unsentLine(t, registers: 1, sheets: 3),
      startsWith('1 register and 3 sheets of marks are still on this phone.'),
    );
  });
}
