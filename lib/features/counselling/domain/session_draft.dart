import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';

part 'session_draft.freezed.dart';

/// The session types a counsellor picks (`CounsellingKind`, without the
/// change-request hearing).
const sessionKinds = ['wellness', 'academic', 'career'];

/// What a session form does: record one that happened, propose one for a
/// future time, or mark a proposed one held.
enum SessionMode {
  /// `POST counselling/ {status: held}`.
  log,

  /// `POST counselling/ {status: proposed}`.
  propose,

  /// `POST counselling/{id}/held/`.
  hold,
}

/// What stops a session from being sent (mirrors
/// `subject_change/services/counselling.py`).
enum SessionProblem {
  /// No student (log / propose).
  student,

  /// No held-on day, a day still to come, or more than 30 days back.
  heldOn,

  /// No time, or a time that has passed.
  scheduledAt,

  /// Not 5 minutes to 4 hours.
  duration,
}

/// How far back a held session may be recorded.
const backdateDays = 30;

/// A session form as filled in. The two notes are kept apart: [studentNote]
/// is read by the student once held, [privateNote] by the counsellor alone
/// (and whoever it is later shared with). A Wellness session keeps neither,
/// so [body] sends them empty.
@freezed
abstract class SessionDraft with _$SessionDraft {
  /// Creates the draft.
  const factory SessionDraft({
    required SessionMode mode,
    int? student,
    @Default('') String studentLabel,
    @Default('academic') String kind,
    @Default('') String topic,
    DateTime? heldOn,
    @Default('') String studentNote,
    @Default('') String privateNote,
    DateTime? followUpOn,
    DateTime? day,
    int? hour,
    int? minute,
    @Default('30') String duration,
    @Default('') String place,
    @Default(false) bool acknowledgeClash,
  }) = _SessionDraft;
  const SessionDraft._();

  /// A Wellness session records only that it happened.
  bool get isWellness => kind == 'wellness';

  /// The proposed time, device-local, once a day and a time are picked.
  DateTime? get scheduledAt => day == null || hour == null || minute == null
      ? null
      : DateTime(day!.year, day!.month, day!.day, hour!, minute!);

  /// The length in minutes, or `null` when not a whole number.
  int? get minutes => int.tryParse(duration.trim());

  /// What is missing or wrong at [now].
  Set<SessionProblem> problems(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    return {
      if (mode != SessionMode.hold && student == null) SessionProblem.student,
      if (mode != SessionMode.propose && !_heldOnOk(today))
        SessionProblem.heldOn,
      if (mode == SessionMode.propose &&
          (scheduledAt == null || !scheduledAt!.isAfter(now)))
        SessionProblem.scheduledAt,
      if (mode == SessionMode.propose &&
          (minutes == null || minutes! < 5 || minutes! > 240))
        SessionProblem.duration,
    };
  }

  bool _heldOnOk(DateTime today) {
    final d = heldOn;
    if (d == null) return mode == SessionMode.hold;
    final day = DateTime(d.year, d.month, d.day);
    return !day.isAfter(today) &&
        !day.isBefore(today.subtract(const Duration(days: backdateDays)));
  }

  String _note(String v) => isWellness ? '' : v.trim();

  /// The body for [mode] on [campus].
  Map<String, Object?> body(int campus) => switch (mode) {
    SessionMode.log => {
      'campus': campus,
      'student': student,
      'session_type': kind,
      'status': 'held',
      'held_on': heldOn == null ? null : isoDay(heldOn!),
      'topic': topic.trim(),
      'student_note': _note(studentNote),
      'private_note': _note(privateNote),
      'follow_up_on': followUpOn == null ? null : isoDay(followUpOn!),
    },
    SessionMode.propose => {
      'campus': campus,
      'student': student,
      'session_type': kind,
      'status': 'proposed',
      'scheduled_at': scheduledAt?.toUtc().toIso8601String(),
      'duration_minutes': minutes,
      'place': place.trim(),
      'topic': topic.trim(),
      'acknowledge_clash': acknowledgeClash,
    },
    SessionMode.hold => {
      if (heldOn != null) 'held_on': isoDay(heldOn!),
      'student_note': _note(studentNote),
      'private_note': _note(privateNote),
      'follow_up_on': followUpOn == null ? null : isoDay(followUpOn!),
    },
  };
}
