import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/issued_report.dart';

part 'ward_records.freezed.dart';
part 'ward_records.g.dart';

/// `GET parent-portal/child/{id}/reports/`: issued statements and cycle
/// reports, and whether their PDFs may be opened (finance cleared, with the
/// college's own text when not).
@freezed
abstract class WardReports with _$WardReports {
  /// Creates the payload.
  const factory WardReports({
    @Default(true) bool downloads,
    String? message,
    @Default(<IssuedReport>[]) List<IssuedReport> reports,
  }) = _WardReports;

  /// From JSON.
  factory WardReports.fromJson(Map<String, dynamic> json) =>
      _$WardReportsFromJson(json);
}

/// `GET parent-portal/child/{id}/appeals/`: appeals filed against a flag, a
/// probation or a suspension; status and outcome only (§49.3). Read-only.
@freezed
abstract class WardAppeals with _$WardAppeals {
  /// Creates the list.
  const factory WardAppeals({
    @Default(<WardAppeal>[]) List<WardAppeal> appeals,
  }) = _WardAppeals;

  /// From JSON.
  factory WardAppeals.fromJson(Map<String, dynamic> json) =>
      _$WardAppealsFromJson(json);
}

/// One appeal.
@freezed
abstract class WardAppeal with _$WardAppeal {
  /// Creates an appeal.
  const factory WardAppeal({
    required int id,
    @JsonKey(name: 'kind_label') @Default('') String kindLabel,
    @Default('') String consequence,
    @JsonKey(name: 'authority_label') @Default('') String authorityLabel,
    @JsonKey(name: 'filed_at') String? filedAt,

    /// `pending`, `upheld`, `dismissed`, `out_of_time`…
    @Default('') String status,
    @JsonKey(name: 'status_label') @Default('') String statusLabel,
    @JsonKey(name: 'decision_due') String? decisionDue,
    @JsonKey(name: 'decided_at') String? decidedAt,
  }) = _WardAppeal;

  /// From JSON.
  factory WardAppeal.fromJson(Map<String, dynamic> json) =>
      _$WardAppealFromJson(json);
}

/// `GET parent-portal/child/{id}/subject-changes/`: what was asked, where it
/// stands, the outcome with its rule (Part B). Never the internal reason or
/// who decided. Read-only.
@freezed
abstract class WardSubjectChanges with _$WardSubjectChanges {
  /// Creates the list.
  const factory WardSubjectChanges({
    @Default(<WardSubjectChange>[]) List<WardSubjectChange> requests,
  }) = _WardSubjectChanges;

  /// From JSON.
  factory WardSubjectChanges.fromJson(Map<String, dynamic> json) =>
      _$WardSubjectChangesFromJson(json);
}

/// One subject or teacher change request.
@freezed
abstract class WardSubjectChange with _$WardSubjectChange {
  /// Creates a request.
  const factory WardSubjectChange({
    required int id,
    @JsonKey(name: 'category_label') @Default('') String categoryLabel,
    @Default('') String what,
    @JsonKey(name: 'submitted_at') String? submittedAt,
    @JsonKey(name: 'stage_label') @Default('') String stageLabel,
    @JsonKey(name: 'student_status') @Default('') String studentStatus,

    /// `approved`, `refused` or `null` while undecided.
    String? outcome,
    @JsonKey(name: 'outcome_label') String? outcomeLabel,
    String? rule,
    @JsonKey(name: 'effective_on') String? effectiveOn,
    @JsonKey(name: 'issued_at') String? issuedAt,
    @JsonKey(name: 'withdrawn_at') String? withdrawnAt,
    @JsonKey(name: 'appeal_outcome') String? appealOutcome,
  }) = _WardSubjectChange;

  /// From JSON.
  factory WardSubjectChange.fromJson(Map<String, dynamic> json) =>
      _$WardSubjectChangeFromJson(json);
}
