import 'package:freezed_annotation/freezed_annotation.dart';

part 'today_class.freezed.dart';
part 'today_class.g.dart';

/// One class on today's timetable (`week_classes` in
/// `assessment_ops/api_student.py`). Times are campus wall-clock
/// `HH:MM:SS`.
@freezed
abstract class TodayClass with _$TodayClass {
  /// Creates a class.
  const factory TodayClass({
    required String date,
    @JsonKey(name: 'starts_at') required String startsAt,
    @JsonKey(name: 'ends_at') required String endsAt,
    @Default('') String subject,
    String? period,
    String? group,
    String? pool,
    String? room,
    String? teacher,
    String? kind,
    @Default(false) bool cancelled,
    @Default(false) bool online,
    @Default(false) bool extra,
    @Default(false) bool changed,

    /// Career Readiness Program label ("Medicine readiness · Group 1").
    Object? crp,
    @JsonKey(name: 'peer_learning') Object? peerLearning,
    @JsonKey(name: 'guided_study') @Default(false) bool guidedStudy,

    /// The class session, only in a teacher's week (it opens the register).
    @JsonKey(name: 'session_id') int? sessionId,
  }) = _TodayClass;
  const TodayClass._();

  /// From JSON.
  factory TodayClass.fromJson(Map<String, dynamic> json) =>
      _$TodayClassFromJson(json);

  /// Start as a local date-time, or `null` if unparsable.
  DateTime? get start => _at(startsAt);

  /// End as a local date-time, or `null` if unparsable.
  DateTime? get end => _at(endsAt);

  DateTime? _at(String hms) {
    final d = DateTime.tryParse(date);
    final p = hms.split(':');
    if (d == null || p.length < 2) return null;
    final h = int.tryParse(p[0]);
    final m = int.tryParse(p[1]);
    final s = p.length > 2 ? int.tryParse(p[2]) ?? 0 : 0;
    if (h == null || m == null) return null;
    return DateTime(d.year, d.month, d.day, h, m, s);
  }
}
