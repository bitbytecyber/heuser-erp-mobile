import 'package:freezed_annotation/freezed_annotation.dart';

part 'teaching_context.freezed.dart';
part 'teaching_context.g.dart';

/// The campus and academic year a teacher works in: the first active campus
/// of `GET campuses/` and its `active_year_id` (the web reads the same pair
/// from its campus/year switcher). Homework lists need the year; the
/// register's day list needs the campus.
@freezed
abstract class TeachingContext with _$TeachingContext {
  /// Creates the context.
  const factory TeachingContext({
    @JsonKey(name: 'campus_id') required int campusId,
    @JsonKey(name: 'campus_name') @Default('') String campusName,
    @JsonKey(name: 'year_id') int? yearId,
  }) = _TeachingContext;

  /// From the cached JSON.
  factory TeachingContext.fromJson(Map<String, dynamic> json) =>
      _$TeachingContextFromJson(json);

  /// From a `campuses/` page (`results`): the first active campus, else the
  /// first; `null` when the account sees none.
  static TeachingContext? fromCampuses(Map<String, dynamic> page) {
    final rows = [
      for (final r in (page['results'] as List<dynamic>? ?? const []))
        if (r is Map<String, dynamic>) r,
    ];
    final pick =
        rows.where((r) => r['is_active'] != false).firstOrNull ??
        rows.firstOrNull;
    if (pick == null || pick['id'] is! num) return null;
    return TeachingContext(
      campusId: (pick['id'] as num).toInt(),
      campusName: pick['name'] as String? ?? '',
      yearId: (pick['active_year_id'] as num?)?.toInt(),
    );
  }
}
