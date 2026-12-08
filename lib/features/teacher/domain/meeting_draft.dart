import 'package:freezed_annotation/freezed_annotation.dart';

part 'meeting_draft.freezed.dart';

/// The reasons a meeting is asked for (`PTMAction`).
const meetingActions = [
  'general_update',
  'academic_concern',
  'attendance',
  'behavioral',
  'discipline',
];

/// What stops a meeting request from being sent.
enum MeetingProblem {
  /// No student.
  student,

  /// No guardian to invite.
  guardians,

  /// No subject.
  subject,

  /// No message.
  message,
}

/// "Invite to a meeting": the teacher asks a student's guardians to meet
/// (the web teacher's PTM request form in teacher mode: the teacher is both
/// the sender and the one met).
@freezed
abstract class MeetingDraft with _$MeetingDraft {
  /// Creates the draft.
  const factory MeetingDraft({
    int? student,
    @Default('') String studentLabel,

    /// Guardians to invite (all of the student's when the form opens).
    @Default(<int>{}) Set<int> guardians,
    @Default('general_update') String action,
    @Default('') String subject,
    @Default('') String message,

    /// A proposed time, or none.
    DateTime? at,
  }) = _MeetingDraft;
  const MeetingDraft._();

  /// What is missing.
  Set<MeetingProblem> get problems => {
    if (student == null) MeetingProblem.student,
    if (guardians.isEmpty) MeetingProblem.guardians,
    if (subject.trim().isEmpty) MeetingProblem.subject,
    if (message.trim().isEmpty) MeetingProblem.message,
  };

  /// The `POST ptm-requests/` body, from the teacher [teacher] on [campus]
  /// in [year].
  Map<String, Object?> body({
    required int campus,
    required int? year,
    required int teacher,
    required String name,
    required String email,
  }) => {
    'campus': campus,
    'academic_year': year,
    'student': student,
    'teacher': teacher,
    'requester_name': name,
    'given_email': email,
    'guardians': guardians.toList()..sort(),
    'action': action,
    'subject': subject.trim(),
    'message': message.trim(),
    'ptm_time': at?.toUtc().toIso8601String(),
  };
}

/// A teacher's answer to a meeting request: a comment, and `responded` or
/// `closed`.
typedef MeetingReply = ({String comment, String status});
