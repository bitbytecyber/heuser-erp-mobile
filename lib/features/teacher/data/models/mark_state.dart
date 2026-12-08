import 'package:json_annotation/json_annotation.dart';

/// A register mark (`academic_ops.models.MarkState`). A marker enters
/// [present], [late], [bunk] and [absent]; [excused] and [suspended] come
/// from the ADM or from leave, an Exemption or a suspension; [held] from a
/// Hold (called to an office).
enum MarkState {
  /// In class.
  @JsonValue('present')
  present,

  /// Admitted after the door closed (no effect on the %).
  @JsonValue('late')
  late,

  /// On campus, not in class.
  @JsonValue('bunk')
  bunk,

  /// Not in college.
  @JsonValue('absent')
  absent,

  /// Approved leave or an Exemption (ADR 0002).
  @JsonValue('excused')
  excused,

  /// Suspension in force.
  @JsonValue('suspended')
  suspended,

  /// With staff: called to an office.
  @JsonValue('held')
  held,

  /// A state this build does not know.
  unknown;

  /// The wire value.
  String get wire => name;

  /// Parses [raw]; `null` for none, [unknown] for a new state.
  static MarkState? parse(Object? raw) => raw is String
      ? MarkState.values.firstWhere(
          (s) => s.name == raw && s != unknown,
          orElse: () => unknown,
        )
      : null;
}
