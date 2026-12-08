/// What a pushed application page is opened with: the applicant's name for
/// the title while it loads, and why a rejection was proposed when it was
/// opened from the decisions waiting.
class ApplicationArgs {
  /// Creates the arguments.
  const ApplicationArgs({required this.name, this.rejectionReason});

  /// The applicant's name.
  final String name;

  /// The proposed rejection's reason, if opened for it.
  final String? rejectionReason;
}
