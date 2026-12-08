/// Money from the backend's decimal strings, in minor units (paisa), so
/// sums never drift. An unparsable value reads as 0.
int parseMoney(String? value) {
  final s = (value ?? '').trim();
  final m = RegExp(r'^(-?)(\d+)(?:\.(\d{1,2}))?$').firstMatch(s);
  if (m == null) return 0;
  final whole = int.parse(m.group(2)!);
  final frac = int.parse((m.group(3) ?? '0').padRight(2, '0'));
  final v = whole * 100 + frac;
  return m.group(1) == '-' ? -v : v;
}

/// "Rs 6,000" (PKR), "Rs 6,000.50" when there are paisa, "-Rs 500" for a
/// negative amount; other currencies use their code ("USD 12.50").
String formatMoney(int minor, {String currency = 'PKR'}) {
  final sign = minor < 0 ? '-' : '';
  final abs = minor.abs();
  final whole = (abs ~/ 100).toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  final paisa = abs % 100;
  final symbol = currency == 'PKR' ? 'Rs' : currency;
  final tail = paisa == 0 ? '' : '.${paisa.toString().padLeft(2, '0')}';
  return '$sign$symbol $whole$tail';
}

/// [formatMoney] straight from a decimal string.
String formatMoneyString(String? value, {String currency = 'PKR'}) =>
    formatMoney(parseMoney(value), currency: currency);
