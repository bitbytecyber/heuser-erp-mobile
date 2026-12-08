import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ops_session.dart';

part 'session_register.freezed.dart';
part 'session_register.g.dart';

/// Called to an office: where to report, who called, since when.
@freezed
abstract class HoldNotice with _$HoldNotice {
  /// Creates the notice.
  const factory HoldNotice({
    @Default('') String office,
    @JsonKey(name: 'placed_by') String? placedBy,
    String? since,
  }) = _HoldNotice;

  /// From JSON.
  factory HoldNotice.fromJson(Map<String, dynamic> json) =>
      _$HoldNoticeFromJson(json);
}

/// Pulled out of class by a department (an Exemption): Excused, and a
/// marker may only put the student back to Present.
@freezed
abstract class ExemptionNotice with _$ExemptionNotice {
  /// Creates the notice.
  const factory ExemptionNotice({
    required int id,
    @Default('') String department,
    @Default('') String category,
    @Default('') String note,

    /// "Department — Category: note", as the server words it.
    @Default('') String label,
    @JsonKey(name: 'starts_at') String? startsAt,
    @JsonKey(name: 'ends_at') String? endsAt,
    @JsonKey(name: 'off_campus') @Default(false) bool offCampus,
    @JsonKey(name: 'issued_by') String? issuedBy,
  }) = _ExemptionNotice;

  /// From JSON.
  factory ExemptionNotice.fromJson(Map<String, dynamic> json) =>
      _$ExemptionNoticeFromJson(json);
}

/// A bunk sent to floor staff for an explanation.
@freezed
abstract class BunkFlagInfo with _$BunkFlagInfo {
  /// Creates the flag.
  const factory BunkFlagInfo({
    required int id,
    @Default(true) bool open,
    @Default('') String explanation,
  }) = _BunkFlagInfo;

  /// From JSON.
  factory BunkFlagInfo.fromJson(Map<String, dynamic> json) =>
      _$BunkFlagInfoFromJson(json);
}

/// One student on the register (`SessionRegisterView`). [state] is the mark
/// on record; [defaultState] where an unmarked row starts (gate first, then
/// class); [locked] when a marker can't change it (not in college, on
/// leave, suspended).
@freezed
abstract class RegisterStudent with _$RegisterStudent {
  /// Creates the row.
  const factory RegisterStudent({
    required int student,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @JsonKey(name: 'full_name') @Default('') String fullName,
    @JsonKey(fromJson: MarkState.parse, toJson: _wire) MarkState? state,
    @Default('') String note,
    String? source,
    @JsonKey(name: 'bunk_flag') BunkFlagInfo? bunkFlag,
    HoldNotice? hold,
    ExemptionNotice? exemption,
    @JsonKey(name: 'allowed_states', fromJson: _states, toJson: _wires)
    List<MarkState>? allowedStates,
    @JsonKey(name: 'default_state', fromJson: MarkState.parse, toJson: _wire)
    MarkState? defaultState,
    @JsonKey(name: 'default_reason') @Default('') String defaultReason,
    @JsonKey(name: 'gate_in') String? gateIn,
    @Default(false) bool locked,
  }) = _RegisterStudent;

  /// From JSON.
  factory RegisterStudent.fromJson(Map<String, dynamic> json) =>
      _$RegisterStudentFromJson(json);
}

/// `GET academic-ops/sessions/{id}/register/`: the class, the day's status
/// (`open` / `closed`), the caller's role (`adm`, `marker` or `null` to
/// read only), whether the gate rule applies, and the roster.
@freezed
abstract class SessionRegister with _$SessionRegister {
  /// Creates the register.
  const factory SessionRegister({
    required OpsSession session,
    required String date,
    @JsonKey(name: 'day_status') @Default('open') String dayStatus,
    @JsonKey(name: 'your_role') String? yourRole,
    @JsonKey(name: 'gate_first') @Default(true) bool gateFirst,
    @Default(<RegisterStudent>[]) List<RegisterStudent> students,
  }) = _SessionRegister;

  /// From JSON.
  factory SessionRegister.fromJson(Map<String, dynamic> json) =>
      _$SessionRegisterFromJson(json);
}

/// `POST academic-ops/sessions/{id}/mark/`: how many marks changed, the
/// class's state after, and bunk flags waiting for floor staff.
@freezed
abstract class MarkResult with _$MarkResult {
  /// Creates the result.
  const factory MarkResult({
    @Default(0) int changed,
    @Default('partial') String state,
    @JsonKey(name: 'open_bunk_flags') @Default(0) int openBunkFlags,
  }) = _MarkResult;

  /// From JSON.
  factory MarkResult.fromJson(Map<String, dynamic> json) =>
      _$MarkResultFromJson(json);
}

String? _wire(MarkState? s) => s?.wire;

List<MarkState>? _states(Object? raw) =>
    raw is List ? [for (final v in raw) ?MarkState.parse(v)] : null;

List<String>? _wires(List<MarkState>? s) => s?.map((e) => e.wire).toList();
