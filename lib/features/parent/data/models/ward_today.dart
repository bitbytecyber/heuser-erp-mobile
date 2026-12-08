import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';

part 'ward_today.freezed.dart';
part 'ward_today.g.dart';

/// `GET parent-portal/child/{id}/today/`: the campus date, the Ward's first
/// gate entry and last exit, today's classes and off-campus Exemptions
/// (college trips) today and coming up.
@freezed
abstract class WardToday with _$WardToday {
  /// Creates the payload.
  const factory WardToday({
    required String date,
    @Default(GateTimes()) GateTimes gate,
    @Default(<TodayClass>[]) List<TodayClass> classes,
    @Default(<CollegeTrip>[]) List<CollegeTrip> trips,
  }) = _WardToday;
  const WardToday._();

  /// From JSON.
  factory WardToday.fromJson(Map<String, dynamic> json) =>
      _$WardTodayFromJson(json);

  /// The server's "today".
  DateTime? get day => DateTime.tryParse(date);
}

/// An off-campus Exemption: "On college trip" with the issuing department.
/// The issuer's note is internal and never served.
@freezed
abstract class CollegeTrip with _$CollegeTrip {
  /// Creates a trip.
  const factory CollegeTrip({
    required String date,
    @JsonKey(name: 'starts_at') String? startsAt,
    @JsonKey(name: 'ends_at') String? endsAt,
    @Default('') String department,
    @Default('') String category,

    /// When the Ward was released back (ISO date-time), or `null`.
    @JsonKey(name: 'released_at') String? releasedAt,
  }) = _CollegeTrip;

  /// From JSON.
  factory CollegeTrip.fromJson(Map<String, dynamic> json) =>
      _$CollegeTripFromJson(json);
}
