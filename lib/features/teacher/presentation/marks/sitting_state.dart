part of 'sitting_bloc.dart';

/// Where the latest marks are on their way to the server.
enum MarksSend {
  /// Nothing sent this visit.
  idle,

  /// On the way.
  sending,

  /// Kept on the phone (no connection, or the server was down); sent again
  /// when the connection is back.
  queued,

  /// The server took them.
  sent,

  /// The server refused them ([SittingState.sendFailure]); they stay on
  /// screen to fix.
  failed,
}

/// State of [SittingBloc]: a form over the sitting (the server's marks, the
/// rows typed here, the row the pad types into, the list's filter and the
/// send status), so one class with `copyWith`.
@freezed
abstract class SittingState with _$SittingState {
  /// Creates the state.
  const factory SittingState({
    @Default(true) bool loading,
    @Default(false) bool refreshing,
    SittingDetail? sitting,
    Failure? loadFailure,
    Failure? refreshFailure,

    /// Rows typed here (each as it stands on the phone).
    @Default(<int, ScoreEntry>{}) Map<int, ScoreEntry> draft,

    /// The row the pad types into.
    int? cursor,

    /// The section shown (`null`: all of the caller's).
    int? section,
    @Default(false) bool onlyLeft,
    @Default(MarksSend.idle) MarksSend send,
    Failure? sendFailure,

    /// The row the server refused, when it said which.
    int? refusedStudent,
    ScoresSaved? saved,

    /// Bumped when the pad refuses a key (above the maximum, a third
    /// decimal), for the page's haptic and hint.
    @Default(0) int refusedKeys,

    /// The last key was refused (the pad says why until the next key).
    @Default(false) bool keyRefused,

    /// The section on its way to the Head of Academics.
    int? submitting,
    Failure? submitFailure,

    /// The section the Head of Academics now has.
    int? submitted,
  }) = _SittingState;
  const SittingState._();

  /// What Save would send.
  List<PendingScore> get changes =>
      sitting == null ? const [] : changedScores(sitting!, draft);

  /// Something to send.
  bool get dirty => changes.isNotEmpty;

  /// The entry on screen for [c]: typed here, else the server's.
  ScoreEntry? entryFor(Candidate c) => draft[c.student] ?? entryOf(c);

  static bool _isEmpty(ScoreEntry? e) =>
      e == null || (e.state == Score.sat && e.text.isEmpty);

  /// The rows the list shows, in name order.
  List<Candidate> get shown {
    final s = sitting;
    if (s == null) return const [];
    final mine = {
      for (final g in s.sections)
        if (g.mine) g.id,
    };
    return [
      for (final c in s.candidates)
        if ((section == null
                ? mine.isEmpty || mine.contains(c.groupId)
                : c.groupId == section) &&
            (!onlyLeft || c.student == cursor || _isEmpty(entryFor(c))))
          c,
    ];
  }
}
