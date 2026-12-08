// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_register.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HoldNotice _$HoldNoticeFromJson(Map<String, dynamic> json) => _HoldNotice(
  office: json['office'] as String? ?? '',
  placedBy: json['placed_by'] as String?,
  since: json['since'] as String?,
);

Map<String, dynamic> _$HoldNoticeToJson(_HoldNotice instance) =>
    <String, dynamic>{
      'office': instance.office,
      'placed_by': instance.placedBy,
      'since': instance.since,
    };

_ExemptionNotice _$ExemptionNoticeFromJson(Map<String, dynamic> json) =>
    _ExemptionNotice(
      id: (json['id'] as num).toInt(),
      department: json['department'] as String? ?? '',
      category: json['category'] as String? ?? '',
      note: json['note'] as String? ?? '',
      label: json['label'] as String? ?? '',
      startsAt: json['starts_at'] as String?,
      endsAt: json['ends_at'] as String?,
      offCampus: json['off_campus'] as bool? ?? false,
      issuedBy: json['issued_by'] as String?,
    );

Map<String, dynamic> _$ExemptionNoticeToJson(_ExemptionNotice instance) =>
    <String, dynamic>{
      'id': instance.id,
      'department': instance.department,
      'category': instance.category,
      'note': instance.note,
      'label': instance.label,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'off_campus': instance.offCampus,
      'issued_by': instance.issuedBy,
    };

_BunkFlagInfo _$BunkFlagInfoFromJson(Map<String, dynamic> json) =>
    _BunkFlagInfo(
      id: (json['id'] as num).toInt(),
      open: json['open'] as bool? ?? true,
      explanation: json['explanation'] as String? ?? '',
    );

Map<String, dynamic> _$BunkFlagInfoToJson(_BunkFlagInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'open': instance.open,
      'explanation': instance.explanation,
    };

_RegisterStudent _$RegisterStudentFromJson(Map<String, dynamic> json) =>
    _RegisterStudent(
      student: (json['student'] as num).toInt(),
      stdId: json['std_id'] as String? ?? '',
      fullName: json['full_name'] as String? ?? '',
      state: MarkState.parse(json['state']),
      note: json['note'] as String? ?? '',
      source: json['source'] as String?,
      bunkFlag: json['bunk_flag'] == null
          ? null
          : BunkFlagInfo.fromJson(json['bunk_flag'] as Map<String, dynamic>),
      hold: json['hold'] == null
          ? null
          : HoldNotice.fromJson(json['hold'] as Map<String, dynamic>),
      exemption: json['exemption'] == null
          ? null
          : ExemptionNotice.fromJson(json['exemption'] as Map<String, dynamic>),
      allowedStates: _states(json['allowed_states']),
      defaultState: MarkState.parse(json['default_state']),
      defaultReason: json['default_reason'] as String? ?? '',
      gateIn: json['gate_in'] as String?,
      locked: json['locked'] as bool? ?? false,
    );

Map<String, dynamic> _$RegisterStudentToJson(_RegisterStudent instance) =>
    <String, dynamic>{
      'student': instance.student,
      'std_id': instance.stdId,
      'full_name': instance.fullName,
      'state': _wire(instance.state),
      'note': instance.note,
      'source': instance.source,
      'bunk_flag': instance.bunkFlag?.toJson(),
      'hold': instance.hold?.toJson(),
      'exemption': instance.exemption?.toJson(),
      'allowed_states': _wires(instance.allowedStates),
      'default_state': _wire(instance.defaultState),
      'default_reason': instance.defaultReason,
      'gate_in': instance.gateIn,
      'locked': instance.locked,
    };

_SessionRegister _$SessionRegisterFromJson(Map<String, dynamic> json) =>
    _SessionRegister(
      session: OpsSession.fromJson(json['session'] as Map<String, dynamic>),
      date: json['date'] as String,
      dayStatus: json['day_status'] as String? ?? 'open',
      yourRole: json['your_role'] as String?,
      gateFirst: json['gate_first'] as bool? ?? true,
      students:
          (json['students'] as List<dynamic>?)
              ?.map((e) => RegisterStudent.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <RegisterStudent>[],
    );

Map<String, dynamic> _$SessionRegisterToJson(_SessionRegister instance) =>
    <String, dynamic>{
      'session': instance.session.toJson(),
      'date': instance.date,
      'day_status': instance.dayStatus,
      'your_role': instance.yourRole,
      'gate_first': instance.gateFirst,
      'students': instance.students.map((e) => e.toJson()).toList(),
    };

_MarkResult _$MarkResultFromJson(Map<String, dynamic> json) => _MarkResult(
  changed: (json['changed'] as num?)?.toInt() ?? 0,
  state: json['state'] as String? ?? 'partial',
  openBunkFlags: (json['open_bunk_flags'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$MarkResultToJson(_MarkResult instance) =>
    <String, dynamic>{
      'changed': instance.changed,
      'state': instance.state,
      'open_bunk_flags': instance.openBunkFlags,
    };
