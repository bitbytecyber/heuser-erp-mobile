import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';

part 'timetable_week.freezed.dart';
part 'timetable_week.g.dart';

/// `GET student-portal/timetable/?week=…`: one week (Monday–Sunday) of the
/// student's classes, in date and start order.
@freezed
abstract class TimetableWeek with _$TimetableWeek {
  /// Creates a week.
  const factory TimetableWeek({
    @JsonKey(name: 'week_of') required String weekOf,
    @Default(<TodayClass>[]) List<TodayClass> classes,
  }) = _TimetableWeek;

  /// From JSON.
  factory TimetableWeek.fromJson(Map<String, dynamic> json) =>
      _$TimetableWeekFromJson(json);
}
