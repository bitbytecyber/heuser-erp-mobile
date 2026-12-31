import 'package:freezed_annotation/freezed_annotation.dart';

part 'counselling_session.freezed.dart';
part 'counselling_session.g.dart';

/// What the viewer may do on a session (the server decides).
@freezed
abstract class SessionCan with _$SessionCan {
  /// Creates the flags.
  const factory SessionCan({
    @Default(false) bool act,
    @JsonKey(name: 'edit_notes') @Default(false) bool editNotes,
    @Default(false) bool repeat,
    @Default(false) bool share,
    @Default(false) bool commit,
  }) = _SessionCan;

  /// From JSON.
  factory SessionCan.fromJson(Map<String, dynamic> json) =>
      _$SessionCanFromJson(json);
}

/// One line of a session's history.
@freezed
abstract class SessionLogEntry with _$SessionLogEntry {
  /// Creates the line.
  const factory SessionLogEntry({
    @Default('') String action,
    String? by,
    String? at,
  }) = _SessionLogEntry;

  /// From JSON.
  factory SessionLogEntry.fromJson(Map<String, dynamic> json) =>
      _$SessionLogEntryFromJson(json);
}

/// A Commitment agreed in a session (`commitments.as_dict`).
@freezed
abstract class Commitment with _$Commitment {
  /// Creates the commitment.
  const factory Commitment({
    required int id,
    @Default('') String what,
    @JsonKey(name: 'due_on') String? dueOn,
    @Default('') String consequence,
    @Default('awaiting') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @JsonKey(name: 'answer_by') String? answerBy,
    @JsonKey(name: 'reject_reason') @Default('') String rejectReason,
    @JsonKey(name: 'close_note') @Default('') String closeNote,
  }) = _Commitment;
  const Commitment._();

  /// From JSON.
  factory Commitment.fromJson(Map<String, dynamic> json) =>
      _$CommitmentFromJson(json);

  /// Still open (not kept, broken or dropped).
  bool get isOpen => !const {'kept', 'broken', 'dropped'}.contains(status);
}

/// Who a private note is shared with (`note_shares.as_dict`).
@freezed
abstract class NoteShareRow with _$NoteShareRow {
  /// Creates the row.
  const factory NoteShareRow({
    required int id,
    @Default('person') String kind,
    @Default('') String target,
    @Default(true) bool active,
  }) = _NoteShareRow;

  /// From JSON.
  factory NoteShareRow.fromJson(Map<String, dynamic> json) =>
      _$NoteShareRowFromJson(json);
}

/// A Counselling session (`subject_change/api.py` `_session`): proposed for
/// a time, or held, missed or cancelled. Two notes, kept apart: the
/// [studentNote] the student reads once held, and the [privateNote] only
/// its counsellor (and whoever it is shared with) reads; `null` with
/// [privateHidden] when this viewer may not read one that exists.
@freezed
abstract class CounsellingSession with _$CounsellingSession {
  /// Creates the session.
  const factory CounsellingSession({
    required int id,
    @Default(0) int student,
    @JsonKey(name: 'student_name') @Default('') String studentName,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @Default('academic') String kind,
    @JsonKey(name: 'kind_label') @Default('') String kindLabel,
    @Default('proposed') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @Default('') String topic,
    @JsonKey(name: 'scheduled_at') String? scheduledAt,
    @Default('') String place,
    @JsonKey(name: 'held_on') String? heldOn,
    String? counsellor,
    @JsonKey(name: 'student_note') @Default('') String studentNote,
    @JsonKey(name: 'private_note') String? privateNote,
    @JsonKey(name: 'private_hidden') @Default(false) bool privateHidden,
    @JsonKey(name: 'follow_up_on') String? followUpOn,
    @JsonKey(name: 'cancel_reason') @Default('') String cancelReason,
    @JsonKey(name: 'duration_minutes') @Default(30) int durationMinutes,
    @JsonKey(name: 'excuse_problem') String? excuseProblem,
    @Default(SessionCan()) SessionCan can,
    @JsonKey(name: 'editable_until') String? editableUntil,
    @JsonKey(name: 'excused_classes')
    @Default(<String>[])
    List<String> excusedClasses,
    @Default(<SessionLogEntry>[]) List<SessionLogEntry> log,
    @Default(<NoteShareRow>[]) List<NoteShareRow> shares,
    @Default(<Commitment>[]) List<Commitment> commitments,
  }) = _CounsellingSession;
  const CounsellingSession._();

  /// From JSON.
  factory CounsellingSession.fromJson(Map<String, dynamic> json) =>
      _$CounsellingSessionFromJson(json);

  /// This session, keeping [old]'s student when an action's response does
  /// not name them.
  CounsellingSession keepingStudentOf(CounsellingSession old) =>
      studentName.isNotEmpty
      ? this
      : copyWith(studentName: old.studentName, stdId: old.stdId);

  /// Whether [now] has reached the planned day (a session can be marked held
  /// from then on).
  bool isDueBy(DateTime now) {
    final at = DateTime.tryParse(scheduledAt ?? '')?.toLocal();
    return at == null || !DateTime(at.year, at.month, at.day).isAfter(now);
  }

  /// A Wellness session records only that it happened.
  bool get isWellness => kind == 'wellness';

  /// Proposed and not yet held, missed or cancelled.
  bool get isProposed => status == 'proposed';

  /// The day it happened or is planned for (an ISO date or date-time).
  String? get when => heldOn ?? scheduledAt;
}

/// `GET counselling/?campus=&student=|mine=1`: sessions, newest first.
@freezed
abstract class SessionList with _$SessionList {
  /// Creates the list.
  const factory SessionList({
    @Default(<CounsellingSession>[]) List<CounsellingSession> sessions,
    @JsonKey(name: 'can_log') @Default(false) bool canLog,
  }) = _SessionList;

  /// From JSON.
  factory SessionList.fromJson(Map<String, dynamic> json) =>
      _$SessionListFromJson(json);
}
