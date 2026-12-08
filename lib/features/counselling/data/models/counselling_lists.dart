import 'package:freezed_annotation/freezed_annotation.dart';

part 'counselling_lists.freezed.dart';
part 'counselling_lists.g.dart';

/// A Portal freeze (`counselling/freezes/`). The reason is internal:
/// counselling, the Head of Academics and the Dean read it, never the
/// student.
@freezed
abstract class PortalFreeze with _$PortalFreeze {
  /// Creates the freeze.
  const factory PortalFreeze({
    required int id,
    @Default(0) int student,
    @JsonKey(name: 'student_name') @Default('') String studentName,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @Default('') String reason,
    @JsonKey(name: 'frozen_by') String? frozenBy,
    String? since,
    @JsonKey(name: 'review_on') String? reviewOn,
    @JsonKey(name: 'lifted_at') String? liftedAt,
    @JsonKey(name: 'lifted_by') String? liftedBy,
    @JsonKey(name: 'lift_note') @Default('') String liftNote,
  }) = _PortalFreeze;
  const PortalFreeze._();

  /// From JSON.
  factory PortalFreeze.fromJson(Map<String, dynamic> json) =>
      _$PortalFreezeFromJson(json);

  /// Still shutting the student out.
  bool get inForce => liftedAt == null;
}

/// `GET counselling/freezes/?status=in_force|lifted`.
@freezed
abstract class FreezeList with _$FreezeList {
  /// Creates the list.
  const factory FreezeList({
    @Default(<PortalFreeze>[]) List<PortalFreeze> freezes,
  }) = _FreezeList;

  /// From JSON.
  factory FreezeList.fromJson(Map<String, dynamic> json) =>
      _$FreezeListFromJson(json);
}

/// A Counsellor's recommendation of probation or suspension, with the
/// Head of Academics' decision (`recommendations.as_dict`).
@freezed
abstract class Recommendation with _$Recommendation {
  /// Creates the recommendation.
  const factory Recommendation({
    required int id,
    @Default(0) int student,
    @JsonKey(name: 'student_name') @Default('') String studentName,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @Default('probation') String wants,
    @JsonKey(name: 'wants_label') @Default('') String wantsLabel,
    @Default('') String reason,
    String? by,
    String? at,
    @Default('open') String outcome,
    @JsonKey(name: 'outcome_label') @Default('') String outcomeLabel,
    @JsonKey(name: 'decline_note') @Default('') String declineNote,
    @JsonKey(name: 'decided_by') String? decidedBy,
    @JsonKey(name: 'decided_at') String? decidedAt,
  }) = _Recommendation;
  const Recommendation._();

  /// From JSON.
  factory Recommendation.fromJson(Map<String, dynamic> json) =>
      _$RecommendationFromJson(json);

  /// Still with the Head of Academics.
  bool get isOpen => outcome == 'open';
}

/// `GET counselling/recommendations/?status=open|closed`.
@freezed
abstract class RecommendationList with _$RecommendationList {
  /// Creates the list.
  const factory RecommendationList({
    @JsonKey(name: 'can_decide') @Default(false) bool canDecide,
    @Default(<Recommendation>[]) List<Recommendation> recommendations,
  }) = _RecommendationList;

  /// From JSON.
  factory RecommendationList.fromJson(Map<String, dynamic> json) =>
      _$RecommendationListFromJson(json);
}

/// A private note another counsellor shared with this viewer.
@freezed
abstract class SharedNote with _$SharedNote {
  /// Creates the note.
  const factory SharedNote({
    required int id,
    @Default(0) int student,
    @JsonKey(name: 'student_name') @Default('') String studentName,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @JsonKey(name: 'kind_label') @Default('') String kindLabel,
    @Default('') String topic,
    @JsonKey(name: 'held_on') String? heldOn,
    String? counsellor,
    @JsonKey(name: 'private_note') @Default('') String privateNote,
    @JsonKey(name: 'student_note') @Default('') String studentNote,
  }) = _SharedNote;

  /// From JSON.
  factory SharedNote.fromJson(Map<String, dynamic> json) =>
      _$SharedNoteFromJson(json);
}

/// `GET counselling/shared/`.
@freezed
abstract class SharedNotes with _$SharedNotes {
  /// Creates the list.
  const factory SharedNotes({
    @Default(<SharedNote>[]) List<SharedNote> sessions,
  }) = _SharedNotes;

  /// From JSON.
  factory SharedNotes.fromJson(Map<String, dynamic> json) =>
      _$SharedNotesFromJson(json);
}

/// A department or member of staff a private note can go to.
@freezed
abstract class ShareTarget with _$ShareTarget {
  /// Creates the target.
  const factory ShareTarget({
    required int id,
    @Default('') String name,
    @Default(<String>[]) List<String> roles,
  }) = _ShareTarget;

  /// From JSON.
  factory ShareTarget.fromJson(Map<String, dynamic> json) =>
      _$ShareTargetFromJson(json);
}

/// `GET counselling/share-options/`.
@freezed
abstract class ShareOptions with _$ShareOptions {
  /// Creates the options.
  const factory ShareOptions({
    @Default(<ShareTarget>[]) List<ShareTarget> departments,
    @Default(<ShareTarget>[]) List<ShareTarget> staff,
  }) = _ShareOptions;

  /// From JSON.
  factory ShareOptions.fromJson(Map<String, dynamic> json) =>
      _$ShareOptionsFromJson(json);
}
