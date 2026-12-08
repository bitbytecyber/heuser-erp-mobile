// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_crp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentCrp _$StudentCrpFromJson(Map<String, dynamic> json) => _StudentCrp(
  open:
      (json['open'] as List<dynamic>?)
          ?.map((e) => CrpOffer.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CrpOffer>[],
  mine:
      (json['mine'] as List<dynamic>?)
          ?.map((e) => CrpPlace.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CrpPlace>[],
);

Map<String, dynamic> _$StudentCrpToJson(_StudentCrp instance) =>
    <String, dynamic>{
      'open': instance.open.map((e) => e.toJson()).toList(),
      'mine': instance.mine.map((e) => e.toJson()).toList(),
    };

_NamedRef _$NamedRefFromJson(Map<String, dynamic> json) => _NamedRef(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String? ?? '',
);

Map<String, dynamic> _$NamedRefToJson(_NamedRef instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_CrpOffer _$CrpOfferFromJson(Map<String, dynamic> json) => _CrpOffer(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String? ?? '',
  description: json['description'] as String? ?? '',
  startDate: json['start_date'] as String?,
  signupClosesOn: json['signup_closes_on'] as String?,
  fee: json['fee'] as String? ?? '0.00',
  refundLeavePct: (json['refund_leave_pct'] as num?)?.toInt() ?? 100,
  suitedCourses:
      (json['suited_courses'] as List<dynamic>?)
          ?.map((e) => NamedRef.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <NamedRef>[],
  groups:
      (json['groups'] as List<dynamic>?)
          ?.map((e) => CrpGroupRow.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CrpGroupRow>[],
  suitsYou: json['suits_you'] as bool? ?? false,
  openNow: json['open_now'] as bool? ?? false,
);

Map<String, dynamic> _$CrpOfferToJson(_CrpOffer instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'start_date': instance.startDate,
  'signup_closes_on': instance.signupClosesOn,
  'fee': instance.fee,
  'refund_leave_pct': instance.refundLeavePct,
  'suited_courses': instance.suitedCourses.map((e) => e.toJson()).toList(),
  'groups': instance.groups.map((e) => e.toJson()).toList(),
  'suits_you': instance.suitsYou,
  'open_now': instance.openNow,
};

_CrpGroupRow _$CrpGroupRowFromJson(Map<String, dynamic> json) => _CrpGroupRow(
  id: (json['id'] as num).toInt(),
  number: (json['number'] as num?)?.toInt() ?? 1,
  name: json['name'] as String? ?? '',
  seatCap: (json['seat_cap'] as num?)?.toInt() ?? 0,
  seatsLeft: (json['seats_left'] as num?)?.toInt() ?? 0,
  classCount: (json['class_count'] as num?)?.toInt() ?? 0,
  held: (json['held'] as num?)?.toInt() ?? 0,
  next: json['next'] as String?,
  slots:
      (json['slots'] as List<dynamic>?)
          ?.map((e) => CrpSlot.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CrpSlot>[],
);

Map<String, dynamic> _$CrpGroupRowToJson(_CrpGroupRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number': instance.number,
      'name': instance.name,
      'seat_cap': instance.seatCap,
      'seats_left': instance.seatsLeft,
      'class_count': instance.classCount,
      'held': instance.held,
      'next': instance.next,
      'slots': instance.slots.map((e) => e.toJson()).toList(),
    };

_CrpSlot _$CrpSlotFromJson(Map<String, dynamic> json) => _CrpSlot(
  weekday: (json['weekday'] as num?)?.toInt() ?? 0,
  startsAt: json['starts_at'] as String? ?? '',
  endsAt: json['ends_at'] as String? ?? '',
  roomName: json['room_name'] as String?,
);

Map<String, dynamic> _$CrpSlotToJson(_CrpSlot instance) => <String, dynamic>{
  'weekday': instance.weekday,
  'starts_at': instance.startsAt,
  'ends_at': instance.endsAt,
  'room_name': instance.roomName,
};

_CrpPlace _$CrpPlaceFromJson(Map<String, dynamic> json) => _CrpPlace(
  id: (json['id'] as num).toInt(),
  crpName: json['crp_name'] as String? ?? '',
  groupName: json['group_name'] as String? ?? '',
  status: json['status'] as String? ?? '',
  statusLabel: json['status_label'] as String? ?? '',
  joinedOn: json['joined_on'] as String?,
  feeDue: json['fee_due'] as String? ?? '0.00',
  holdExpiresOn: json['hold_expires_on'] as String?,
  invoice: json['invoice'] as String?,
  figure: json['figure'] == null
      ? null
      : CrpFigure.fromJson(json['figure'] as Map<String, dynamic>),
  withdrawal: json['withdrawal'] == null
      ? null
      : CrpWithdrawalRow.fromJson(json['withdrawal'] as Map<String, dynamic>),
  canLeave: json['can_leave'] as bool? ?? false,
);

Map<String, dynamic> _$CrpPlaceToJson(_CrpPlace instance) => <String, dynamic>{
  'id': instance.id,
  'crp_name': instance.crpName,
  'group_name': instance.groupName,
  'status': instance.status,
  'status_label': instance.statusLabel,
  'joined_on': instance.joinedOn,
  'fee_due': instance.feeDue,
  'hold_expires_on': instance.holdExpiresOn,
  'invoice': instance.invoice,
  'figure': instance.figure?.toJson(),
  'withdrawal': instance.withdrawal?.toJson(),
  'can_leave': instance.canLeave,
};

_CrpFigure _$CrpFigureFromJson(Map<String, dynamic> json) => _CrpFigure(
  delivered: (json['delivered'] as num?)?.toInt() ?? 0,
  attended: (json['attended'] as num?)?.toInt() ?? 0,
  percent: (json['percent'] as num?)?.toDouble(),
  active: json['active'] as bool? ?? false,
  activatesIn: (json['activates_in'] as num?)?.toInt() ?? 0,
  remaining: (json['remaining'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$CrpFigureToJson(_CrpFigure instance) =>
    <String, dynamic>{
      'delivered': instance.delivered,
      'attended': instance.attended,
      'percent': instance.percent,
      'active': instance.active,
      'activates_in': instance.activatesIn,
      'remaining': instance.remaining,
    };

_CrpWithdrawalRow _$CrpWithdrawalRowFromJson(Map<String, dynamic> json) =>
    _CrpWithdrawalRow(
      id: (json['id'] as num).toInt(),
      reason: json['reason'] as String? ?? '',
      decidedOn: json['decided_on'] as String?,
      appealBy: json['appeal_by'] as String?,
      reinstatedOn: json['reinstated_on'] as String?,
      appeal: json['appeal'] == null
          ? null
          : CrpAppealRow.fromJson(json['appeal'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CrpWithdrawalRowToJson(_CrpWithdrawalRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reason': instance.reason,
      'decided_on': instance.decidedOn,
      'appeal_by': instance.appealBy,
      'reinstated_on': instance.reinstatedOn,
      'appeal': instance.appeal?.toJson(),
    };

_CrpAppealRow _$CrpAppealRowFromJson(Map<String, dynamic> json) =>
    _CrpAppealRow(
      id: (json['id'] as num).toInt(),
      status: json['status'] as String? ?? '',
      grounds: json['grounds'] as String? ?? '',
      decision: json['decision'] as String? ?? '',
    );

Map<String, dynamic> _$CrpAppealRowToJson(_CrpAppealRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'grounds': instance.grounds,
      'decision': instance.decision,
    };

_CrpCheck _$CrpCheckFromJson(Map<String, dynamic> json) => _CrpCheck(
  allowed: json['allowed'] as bool? ?? false,
  code: json['code'] as String?,
  detail: json['detail'] as String? ?? '',
  fee: json['fee'] as String?,
);

Map<String, dynamic> _$CrpCheckToJson(_CrpCheck instance) => <String, dynamic>{
  'allowed': instance.allowed,
  'code': instance.code,
  'detail': instance.detail,
  'fee': instance.fee,
};
