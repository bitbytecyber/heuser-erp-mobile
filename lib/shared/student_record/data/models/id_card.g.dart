// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'id_card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IdCard _$IdCardFromJson(Map<String, dynamic> json) => _IdCard(
  fullName: json['full_name'] as String? ?? '',
  stdId: json['std_id'] as String? ?? '',
  photoUrl: json['photo_url'] as String?,
  photoMissing: json['photo_missing'] as bool? ?? true,
  classLabel: json['class_label'] as String? ?? '',
  section: json['section'] as String? ?? '',
  grade: json['grade'] as String? ?? '',
  grNo: json['gr_no'] as String? ?? '',
  barcode: json['barcode'] as String? ?? '',
  barcodeValue: json['barcode_value'] as String? ?? '',
);

Map<String, dynamic> _$IdCardToJson(_IdCard instance) => <String, dynamic>{
  'full_name': instance.fullName,
  'std_id': instance.stdId,
  'photo_url': instance.photoUrl,
  'photo_missing': instance.photoMissing,
  'class_label': instance.classLabel,
  'section': instance.section,
  'grade': instance.grade,
  'gr_no': instance.grNo,
  'barcode': instance.barcode,
  'barcode_value': instance.barcodeValue,
};

_IdCardBundle _$IdCardBundleFromJson(Map<String, dynamic> json) =>
    _IdCardBundle(
      card: IdCard.fromJson(json['card'] as Map<String, dynamic>),
      barcodeSvg: json['barcodeSvg'] as String?,
    );

Map<String, dynamic> _$IdCardBundleToJson(_IdCardBundle instance) =>
    <String, dynamic>{
      'card': instance.card.toJson(),
      'barcodeSvg': instance.barcodeSvg,
    };
