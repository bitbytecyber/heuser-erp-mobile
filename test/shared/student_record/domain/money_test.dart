import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';

void main() {
  test('parses decimal strings into paisa', () {
    expect(parseMoney('6000.00'), 600000);
    expect(parseMoney('6000'), 600000);
    expect(parseMoney('12.5'), 1250);
    expect(parseMoney('-500.25'), -50025);
    expect(parseMoney(null), 0);
    expect(parseMoney('abc'), 0);
  });

  test('formats as Rs with grouping, no decimals when .00', () {
    expect(formatMoney(600000), 'Rs 6,000');
    expect(formatMoney(0), 'Rs 0');
    expect(formatMoney(123456789), 'Rs 1,234,567.89');
    expect(formatMoney(100000050), 'Rs 1,000,000.50');
    expect(formatMoney(-50000), '-Rs 500');
    expect(formatMoney(1250, currency: 'USD'), 'USD 12.50');
    expect(formatMoneyString('6000.00'), 'Rs 6,000');
  });
}
