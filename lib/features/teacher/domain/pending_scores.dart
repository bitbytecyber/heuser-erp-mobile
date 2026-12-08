import 'package:freezed_annotation/freezed_annotation.dart';

part 'pending_scores.freezed.dart';
part 'pending_scores.g.dart';

/// One student's result waiting to reach the server: `sat` with [marks],
/// `zero` (missed) or `excused`.
@freezed
abstract class PendingScore with _$PendingScore {
  /// Creates the score.
  const factory PendingScore({
    required int student,
    required String state,
    double? marks,
  }) = _PendingScore;

  /// From JSON.
  factory PendingScore.fromJson(Map<String, dynamic> json) =>
      _$PendingScoreFromJson(json);
}

/// A sitting's marks kept on the phone until the server takes them (the
/// register's outbox, for marks): only the rows that differ from the
/// server's, written before the first send and dropped once the server
/// answered. Sending the same rows twice is harmless: the server skips a
/// mark that has not changed.
@freezed
abstract class PendingScores with _$PendingScores {
  /// Creates the submission.
  const factory PendingScores({
    required int assessment,

    /// The sitting's title, for Today and the sign-out warning.
    @Default('') String label,
    @Default(<PendingScore>[]) List<PendingScore> rows,
    @JsonKey(name: 'queued_at') String? queuedAt,

    /// The server's reason when the shell's sync was refused; it waits for
    /// the sitting to open again.
    String? refused,
  }) = _PendingScores;
  const PendingScores._();

  /// From JSON.
  factory PendingScores.fromJson(Map<String, dynamic> json) =>
      _$PendingScoresFromJson(json);

  /// The `POST assessments/{id}/marks/` body.
  Map<String, Object?> body() => {
    'rows': [
      for (final r in rows)
        {'student': r.student, 'state': r.state, 'marks': r.marks},
    ],
  };
}
