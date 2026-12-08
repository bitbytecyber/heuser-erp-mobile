// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_records.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentRecords _$StudentRecordsFromJson(Map<String, dynamic> json) =>
    _StudentRecords(
      results: StudentResults.fromJson(json['results'] as Map<String, dynamic>),
      reports:
          (json['reports'] as List<dynamic>?)
              ?.map((e) => IssuedReport.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <IssuedReport>[],
      downloads: json['downloads'] == null
          ? const DownloadsStatus()
          : DownloadsStatus.fromJson(json['downloads'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StudentRecordsToJson(_StudentRecords instance) =>
    <String, dynamic>{
      'results': instance.results.toJson(),
      'reports': instance.reports.map((e) => e.toJson()).toList(),
      'downloads': instance.downloads.toJson(),
    };
