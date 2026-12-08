import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_week.freezed.dart';
part 'my_week.g.dart';

/// One class I take (`GET my-teaching/week/`, `assessment_ops/api_teaching.py`):
/// as the teacher, a co-teacher, a lab teacher or a substitute. [id] is the
/// class session, the same id the register uses. Times are campus
/// wall-clock `HH:MM:SS`.
@freezed
abstract class MyClass with _$MyClass {
  /// Creates a class.
  const factory MyClass({
    required int id,
    required String date,
    @JsonKey(name: 'starts_at') required String startsAt,
    @JsonKey(name: 'ends_at') required String endsAt,
    @Default('') String period,

    /// The section ("A2 PHY – Abdul Ghani Noor").
    @JsonKey(name: 'class') @Default('') String section,

    /// The group taught ("A2 PHY – Abdul Ghani Noor · G1").
    @Default('') String group,
    @Default('') String subject,
    @Default('') String kind,
    String? room,
    @Default(false) bool online,
    @Default(false) bool cancelled,
    @Default(0) int students,

    /// Taken for someone else.
    @Default(false) bool substitute,
  }) = _MyClass;

  /// From JSON.
  factory MyClass.fromJson(Map<String, dynamic> json) =>
      _$MyClassFromJson(json);
}

/// A week (Monday on) of [MyClass]es, in date and start order.
@freezed
abstract class MyWeek with _$MyWeek {
  /// Creates the week.
  const factory MyWeek({
    @JsonKey(name: 'week_of') required String weekOf,
    @Default(<MyClass>[]) List<MyClass> classes,
  }) = _MyWeek;

  /// From JSON.
  factory MyWeek.fromJson(Map<String, dynamic> json) => _$MyWeekFromJson(json);
}
