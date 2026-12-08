import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_pick.freezed.dart';
part 'student_pick.g.dart';

/// A student picked for a form: a row of `GET students/summary/` (a
/// teacher sees the students of their sections).
@freezed
abstract class StudentPick with _$StudentPick {
  /// Creates the pick.
  const factory StudentPick({
    required int id,
    @JsonKey(name: 'full_name') @Default('') String fullName,
    @JsonKey(name: 'std_id') @Default('') String stdId,
  }) = _StudentPick;

  /// From JSON.
  factory StudentPick.fromJson(Map<String, dynamic> json) =>
      _$StudentPickFromJson(json);
}
