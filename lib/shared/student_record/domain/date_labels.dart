import 'package:intl/intl.dart';

/// [iso] (a date or date-time) formatted with [pattern], device-local; the
/// raw text when it does not parse, `''` when null.
String isoDateLabel(String? iso, String pattern) {
  if (iso == null || iso.isEmpty) return '';
  final d = DateTime.tryParse(iso);
  if (d == null) return iso;
  return DateFormat(pattern).format(d.isUtc ? d.toLocal() : d);
}

/// "4 Dec", "8–9 Dec" or "30 Nov – 2 Dec".
String dateRangeLabel(String startIso, String endIso) {
  final a = DateTime.tryParse(startIso);
  final b = DateTime.tryParse(endIso);
  if (a == null || b == null) return '$startIso – $endIso';
  if (a == b) return DateFormat('d MMM').format(a);
  if (a.year == b.year && a.month == b.month) {
    return '${a.day}–${DateFormat('d MMM').format(b)}';
  }
  return '${DateFormat('d MMM').format(a)} – ${DateFormat('d MMM').format(b)}';
}
