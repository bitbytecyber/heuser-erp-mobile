// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issued_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IssuedReport _$IssuedReportFromJson(Map<String, dynamic> json) =>
    _IssuedReport(
      id: (json['id'] as num).toInt(),
      kind: json['kind'] as String? ?? '',
      title: json['title'] as String?,
      period: json['period'] as String?,
      cycle: json['cycle'] as String?,
      issuedOn: json['issued_on'] as String? ?? '',
    );

Map<String, dynamic> _$IssuedReportToJson(_IssuedReport instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'title': instance.title,
      'period': instance.period,
      'cycle': instance.cycle,
      'issued_on': instance.issuedOn,
    };

_DownloadsStatus _$DownloadsStatusFromJson(Map<String, dynamic> json) =>
    _DownloadsStatus(
      downloads: json['downloads'] as bool? ?? true,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$DownloadsStatusToJson(_DownloadsStatus instance) =>
    <String, dynamic>{
      'downloads': instance.downloads,
      'message': instance.message,
    };
