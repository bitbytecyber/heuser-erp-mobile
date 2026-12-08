part of 'register_bloc.dart';

/// Where the latest marks are on their way to the server.
enum SendStatus {
  /// Nothing sent this visit.
  idle,

  /// On the way.
  sending,

  /// Kept on the phone: no connection (or the server was down). Sent again
  /// when the connection is back.
  queued,

  /// The server took them.
  sent,

  /// The server refused them ([RegisterState.sendFailure] says why); the
  /// marks stay on screen to fix.
  failed,
}

/// State of [RegisterBloc]: a form with orthogonal parts (the register, the
/// draft marks, the two times and the send status), so one class with
/// `copyWith`, as the application form does.
@freezed
abstract class RegisterState with _$RegisterState {
  /// Creates the state.
  const factory RegisterState({
    /// Nothing to show yet (no cached copy).
    @Default(true) bool loading,

    /// A read behind what is on screen.
    @Default(false) bool refreshing,
    SessionRegister? register,

    /// The first read failed with nothing cached.
    Failure? loadFailure,

    /// A refresh failed behind the cached register.
    Failure? refreshFailure,

    /// Each row's mark as entered here (open rows), or where it stands.
    @Default(<int, MarkState>{}) Map<int, MarkState> draft,

    /// Door closed (actual start), minutes after midnight.
    int? doorClosed,

    /// Class ended, minutes after midnight.
    int? classEnded,
    @Default(SendStatus.idle) SendStatus send,
    Failure? sendFailure,
    MarkResult? result,

    /// When the server last took marks.
    DateTime? sentAt,
  }) = _RegisterState;
  const RegisterState._();

  /// Marks differing from the server's: what Save would send.
  List<PendingMark> get changes =>
      register == null ? const [] : changedMarks(register!, draft);

  /// A time entered that is not on record yet.
  bool get timesChanged {
    final s = register?.session;
    if (s == null) return false;
    return doorClosed != minutesOf(s.actualStart) ||
        classEnded != minutesOf(s.actualEnd);
  }

  /// Something to send.
  bool get dirty => changes.isNotEmpty || timesChanged;
}
