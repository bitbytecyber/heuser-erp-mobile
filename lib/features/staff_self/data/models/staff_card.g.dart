// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StaffCard _$StaffCardFromJson(Map<String, dynamic> json) => _StaffCard(
  fullName: json['full_name'] as String? ?? '',
  photoUrl: json['photo_url'] as String?,
  employeeCode: json['employee_code'] as String? ?? '',
  designation: json['designation'] as String? ?? '',
  department: json['department'] as String? ?? '',
  barcode: json['barcode'] as String? ?? '',
  barcodeValue: json['barcode_value'] as String? ?? '',
);

Map<String, dynamic> _$StaffCardToJson(_StaffCard instance) =>
    <String, dynamic>{
      'full_name': instance.fullName,
      'photo_url': instance.photoUrl,
      'employee_code': instance.employeeCode,
      'designation': instance.designation,
      'department': instance.department,
      'barcode': instance.barcode,
      'barcode_value': instance.barcodeValue,
    };

_StaffCardBundle _$StaffCardBundleFromJson(Map<String, dynamic> json) =>
    _StaffCardBundle(
      card: StaffCard.fromJson(json['card'] as Map<String, dynamic>),
      barcodeSvg: json['barcodeSvg'] as String?,
    );

Map<String, dynamic> _$StaffCardBundleToJson(_StaffCardBundle instance) =>
    <String, dynamic>{
      'card': instance.card.toJson(),
      'barcodeSvg': instance.barcodeSvg,
    };
