import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';

/// The Ward to show: the remembered one while it is still in [wards], else
/// the first (the server lists them by name). `null` with no Wards.
Ward? pickWard(List<Ward> wards, int? remembered) {
  if (wards.isEmpty) return null;
  return wards.where((w) => w.id == remembered).firstOrNull ?? wards.first;
}

/// Initials for a Ward's avatar ("Minahil Rizvi" → "MR").
String wardInitials(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
  final letters = [for (final p in parts.take(2)) p[0].toUpperCase()];
  return letters.isEmpty ? '?' : letters.join();
}
