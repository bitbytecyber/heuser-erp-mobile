// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offer_lines.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OfferGrant _$OfferGrantFromJson(Map<String, dynamic> json) => _OfferGrant(
  name: json['name'] as String? ?? '',
  percent: json['percent'] as String? ?? '0',
  reason: json['reason'] as String? ?? '',
);

Map<String, dynamic> _$OfferGrantToJson(_OfferGrant instance) =>
    <String, dynamic>{
      'name': instance.name,
      'percent': instance.percent,
      'reason': instance.reason,
    };

_OfferFeeLine _$OfferFeeLineFromJson(Map<String, dynamic> json) =>
    _OfferFeeLine(
      label: json['label'] as String? ?? '',
      amount: json['amount'] as String?,
      net: json['net'] as String?,
      recurrence: json['recurrence'] as String? ?? '',
    );

Map<String, dynamic> _$OfferFeeLineToJson(_OfferFeeLine instance) =>
    <String, dynamic>{
      'label': instance.label,
      'amount': instance.amount,
      'net': instance.net,
      'recurrence': instance.recurrence,
    };
