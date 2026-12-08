import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_appeals.freezed.dart';
part 'student_appeals.g.dart';

/// `GET student-portal/appeals/` (§49.2): the decisions the student may
/// still appeal, and their appeals. Open while suspended.
@freezed
abstract class StudentAppeals with _$StudentAppeals {
  /// Creates the payload.
  const factory StudentAppeals({
    @Default(<Appealable>[]) List<Appealable> appealable,
    @Default(<AppealRow>[]) List<AppealRow> appeals,
  }) = _StudentAppeals;

  /// From JSON.
  factory StudentAppeals.fromJson(Map<String, dynamic> json) =>
      _$StudentAppealsFromJson(json);
}

/// A formal flag, probation or suspension the student may appeal.
@freezed
abstract class Appealable with _$Appealable {
  /// Creates the row.
  const factory Appealable({
    /// `flag`, `probation` or `suspension`.
    required String kind,
    required int id,
    @Default('') String label,
    @JsonKey(name: 'communicated_on') String? communicatedOn,
    @JsonKey(name: 'filing_deadline') String? filingDeadline,

    /// Still within the three working days; after them an appeal is
    /// recorded but not heard.
    @JsonKey(name: 'in_time') @Default(true) bool inTime,
    @JsonKey(name: 'authority_label') @Default('') String authorityLabel,
  }) = _Appealable;

  /// From JSON.
  factory Appealable.fromJson(Map<String, dynamic> json) =>
      _$AppealableFromJson(json);
}

/// Where an appeal stands.
enum AppealStatus {
  /// Before the appeal authority.
  @JsonValue('open')
  open,

  /// Filed after the deadline: recorded, not heard.
  @JsonValue('out_of_time')
  outOfTime,

  /// Allowed: the consequence is withdrawn.
  @JsonValue('allowed')
  allowed,

  /// Allowed in part: the office writes separately.
  @JsonValue('allowed_in_part')
  allowedInPart,

  /// Dismissed: the consequence stands.
  @JsonValue('dismissed')
  dismissed,

  /// A status this build does not know (its label is shown).
  unknown,
}

/// An appeal: what it is against, the grounds, and the outcome (never the
/// written decision, §49.3).
@freezed
abstract class AppealRow with _$AppealRow {
  /// Creates the row.
  const factory AppealRow({
    required int id,
    @Default('') String kind,
    @JsonKey(name: 'kind_label') @Default('') String kindLabel,
    @Default('') String consequence,
    @JsonKey(name: 'authority_label') @Default('') String authorityLabel,
    @JsonKey(name: 'filed_at') String? filedAt,

    /// `portal` or `office`.
    @JsonKey(name: 'filed_via') @Default('portal') String filedVia,
    @Default('') String grounds,
    @JsonKey(unknownEnumValue: AppealStatus.unknown)
    @Default(AppealStatus.unknown)
    AppealStatus status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @JsonKey(name: 'decision_due') String? decisionDue,
    @JsonKey(name: 'decided_at') String? decidedAt,
  }) = _AppealRow;

  /// From JSON.
  factory AppealRow.fromJson(Map<String, dynamic> json) =>
      _$AppealRowFromJson(json);
}
