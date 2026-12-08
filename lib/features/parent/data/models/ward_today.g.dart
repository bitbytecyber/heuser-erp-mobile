// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_today.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardToday _$WardTodayFromJson(Map<String, dynamic> json) => _WardToday(
  date: json['date'] as String,
  gate: json['gate'] == null
      ? const GateTimes()
      : GateTimes.fromJson(json['gate'] as Map<String, dynamic>),
  classes:
      (json['classes'] as List<dynamic>?)
          ?.map((e) => TodayClass.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TodayClass>[],
  trips:
      (json['trips'] as List<dynamic>?)
          ?.map((e) => CollegeTrip.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CollegeTrip>[],
);

Map<String, dynamic> _$WardTodayToJson(_WardToday instance) =>
    <String, dynamic>{
      'date': instance.date,
      'gate': instance.gate.toJson(),
      'classes': instance.classes.map((e) => e.toJson()).toList(),
      'trips': instance.trips.map((e) => e.toJson()).toList(),
    };

_CollegeTrip _$CollegeTripFromJson(Map<String, dynamic> json) => _CollegeTrip(
  date: json['date'] as String,
  startsAt: json['starts_at'] as String?,
  endsAt: json['ends_at'] as String?,
  department: json['department'] as String? ?? '',
  category: json['category'] as String? ?? '',
  releasedAt: json['released_at'] as String?,
);

Map<String, dynamic> _$CollegeTripToJson(_CollegeTrip instance) =>
    <String, dynamic>{
      'date': instance.date,
      'starts_at': instance.startsAt,
      'ends_at': instance.endsAt,
      'department': instance.department,
      'category': instance.category,
      'released_at': instance.releasedAt,
    };
