import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';

part 'pending_marks.freezed.dart';
part 'pending_marks.g.dart';

/// One mark waiting to reach the server.
@freezed
abstract class PendingMark with _$PendingMark {
  /// Creates the mark.
  const factory PendingMark({required int student, required MarkState state}) =
      _PendingMark;

  /// From JSON.
  factory PendingMark.fromJson(Map<String, dynamic> json) =>
      _$PendingMarkFromJson(json);
}

/// A register submission kept on the phone until the server takes it: the
/// marks that differ from where each row stood, and the door-closed /
/// class-ended times. Written to disk before the first send, removed only
/// once the server answered (yes, or a rule it refuses), so a dropped
/// connection or a closed app never loses marks.
@freezed
abstract class PendingMarks with _$PendingMarks {
  /// Creates the submission.
  const factory PendingMarks({
    required int session,

    /// The class's name and date, for Today's "not sent yet" line.
    @Default('') String label,
    @Default('') String date,
    @Default(<PendingMark>[]) List<PendingMark> marks,

    /// `HH:MM`, or `null` to leave as is.
    @JsonKey(name: 'actual_start') String? actualStart,
    @JsonKey(name: 'actual_end') String? actualEnd,
    @JsonKey(name: 'queued_at') String? queuedAt,

    /// The server's reason when the shell's sync was refused: the
    /// submission waits for the register to open (and fix it) rather than
    /// being sent again in the background.
    String? refused,
  }) = _PendingMarks;
  const PendingMarks._();

  /// From JSON.
  factory PendingMarks.fromJson(Map<String, dynamic> json) =>
      _$PendingMarksFromJson(json);

  /// The `POST …/mark/` body.
  Map<String, Object?> body() => {
    'marks': [
      for (final m in marks) {'student': m.student, 'state': m.state.wire},
    ],
    'actual_start': ?actualStart,
    'actual_end': ?actualEnd,
  };
}
