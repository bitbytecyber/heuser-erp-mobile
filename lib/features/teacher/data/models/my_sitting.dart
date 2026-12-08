import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_sitting.freezed.dart';
part 'my_sitting.g.dart';

/// One section of a sitting the teacher teaches, and where its marks sheet
/// stands (`submitted`, `approved`, `returned`, or `null`: not sent).
@freezed
abstract class MySittingSection with _$MySittingSection {
  /// Creates the section.
  const factory MySittingSection({
    required int id,
    @Default('') String name,
    String? sheet,
  }) = _MySittingSection;

  /// From JSON.
  factory MySittingSection.fromJson(Map<String, dynamic> json) =>
      _$MySittingSectionFromJson(json);
}

/// A row of `GET my-teaching/assessments/?campus=`: a sitting (a test or a
/// quiz) with a section whose students the teacher teaches, and how far its
/// marks are.
@freezed
abstract class MySitting with _$MySitting {
  /// Creates the row.
  const factory MySitting({
    required int id,
    @Default('') String title,
    @Default('') String date,
    @Default('') String subject,
    @Default('') String kind,
    @JsonKey(name: 'max_marks') @Default(0) double maxMarks,
    @JsonKey(name: 'marks_due_on') String? marksDueOn,
    @Default(0) int students,
    @Default(0) int entered,
    @Default(<MySittingSection>[]) List<MySittingSection> sections,
  }) = _MySitting;
  const MySitting._();

  /// From JSON.
  factory MySitting.fromJson(Map<String, dynamic> json) =>
      _$MySittingFromJson(json);

  /// Marks still to enter.
  int get left => students - entered < 0 ? 0 : students - entered;

  /// A section sent back by the Head of Academics.
  bool get returned => sections.any((s) => s.sheet == 'returned');
}

/// The list as cached (the server sends a bare array).
@freezed
abstract class MySittings with _$MySittings {
  /// Creates the list.
  const factory MySittings({@Default(<MySitting>[]) List<MySitting> rows}) =
      _MySittings;

  /// From the cached JSON.
  factory MySittings.fromJson(Map<String, dynamic> json) =>
      _$MySittingsFromJson(json);

  /// From the server's array.
  factory MySittings.fromServer(List<dynamic> rows) => MySittings(
    rows: [
      for (final r in rows)
        if (r is Map<String, dynamic>) MySitting.fromJson(r),
    ],
  );
}
