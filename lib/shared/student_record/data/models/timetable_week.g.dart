// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timetable_week.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TimetableWeek _$TimetableWeekFromJson(Map<String, dynamic> json) =>
    _TimetableWeek(
      weekOf: json['week_of'] as String,
      classes:
          (json['classes'] as List<dynamic>?)
              ?.map((e) => TodayClass.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TodayClass>[],
    );

Map<String, dynamic> _$TimetableWeekToJson(_TimetableWeek instance) =>
    <String, dynamic>{
      'week_of': instance.weekOf,
      'classes': instance.classes.map((e) => e.toJson()).toList(),
    };
