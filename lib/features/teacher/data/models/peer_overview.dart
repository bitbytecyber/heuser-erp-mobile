import 'package:freezed_annotation/freezed_annotation.dart';

part 'peer_overview.freezed.dart';
part 'peer_overview.g.dart';

/// Why a student cannot tutor, and how they stand.
@freezed
abstract class PeerFacts with _$PeerFacts {
  /// Creates the facts.
  const factory PeerFacts({
    String? band,
    double? average,
    double? attendance,
    @Default(<String>[]) List<String> blocks,
  }) = _PeerFacts;

  /// From JSON.
  factory PeerFacts.fromJson(Map<String, dynamic> json) =>
      _$PeerFactsFromJson(json);
}

/// A tutor application or offer (`peer_learning/api.py` `approval_row`).
@freezed
abstract class PeerApproval with _$PeerApproval {
  /// Creates the row.
  const factory PeerApproval({
    required int id,
    required int student,
    @JsonKey(name: 'student_name') @Default('') String studentName,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @Default('') String subject,
    @Default('') String route,
    @JsonKey(name: 'route_label') @Default('') String routeLabel,
    @Default('') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @Default('') String note,
    @JsonKey(name: 'raised_by') String? raisedBy,
    @JsonKey(name: 'decided_by') String? decidedBy,
    @JsonKey(name: 'decision_note') @Default('') String decisionNote,
    @JsonKey(name: 'end_reason') @Default('') String endReason,
    @JsonKey(name: 'no_shows') @Default(0) int noShows,
    @JsonKey(name: 'sessions_this_week') int? sessionsThisWeek,
    @JsonKey(name: 'can_decide') @Default(false) bool canDecide,
    PeerFacts? facts,
  }) = _PeerApproval;

  /// From JSON.
  factory PeerApproval.fromJson(Map<String, dynamic> json) =>
      _$PeerApprovalFromJson(json);
}

/// One meeting of a peer class.
@freezed
abstract class PeerSession with _$PeerSession {
  /// Creates the session.
  const factory PeerSession({
    required int id,
    @Default('') String date,
    @JsonKey(name: 'starts_at') @Default('') String startsAt,
    @JsonKey(name: 'ends_at') @Default('') String endsAt,
    String? room,
    @Default(false) bool cancelled,
    @JsonKey(name: 'no_show') @Default(false) bool noShow,
  }) = _PeerSession;

  /// From JSON.
  factory PeerSession.fromJson(Map<String, dynamic> json) =>
      _$PeerSessionFromJson(json);
}

/// A peer class a tutor runs (`class_row`).
@freezed
abstract class PeerClass with _$PeerClass {
  /// Creates the class.
  const factory PeerClass({
    required int id,
    @Default('') String title,
    @Default('') String subject,
    @Default('') String tutor,
    String? room,
    @JsonKey(name: 'starts_at') @Default('') String startsAt,
    @JsonKey(name: 'ends_at') @Default('') String endsAt,
    @Default(0) int weekday,
    @Default(false) bool series,
    @Default(0) int capacity,
    @Default(0) int joined,
    PeerSession? next,
    @JsonKey(name: 'can_cancel') @Default(false) bool canCancel,
    @Default(<PeerSession>[]) List<PeerSession> today,
  }) = _PeerClass;

  /// From JSON.
  factory PeerClass.fromJson(Map<String, dynamic> json) =>
      _$PeerClassFromJson(json);
}

/// `GET peer-learning/overview/` scoped to the subjects a teacher teaches.
@freezed
abstract class PeerOverview with _$PeerOverview {
  /// Creates the overview.
  const factory PeerOverview({
    @Default(<PeerApproval>[]) List<PeerApproval> waiting,
    @Default(<PeerApproval>[]) List<PeerApproval> tutors,
    @Default(<PeerApproval>[]) List<PeerApproval> ended,
    @Default(<PeerClass>[]) List<PeerClass> classes,
  }) = _PeerOverview;

  /// From JSON.
  factory PeerOverview.fromJson(Map<String, dynamic> json) =>
      _$PeerOverviewFromJson(json);
}
