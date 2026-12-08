import 'package:freezed_annotation/freezed_annotation.dart';

part 'issued_report.freezed.dart';
part 'issued_report.g.dart';

/// One issued report (`GET student-portal/reports/`). Its `data` block is
/// what the PDF renders; the app opens the PDF instead.
@freezed
abstract class IssuedReport with _$IssuedReport {
  /// Creates a report.
  const factory IssuedReport({
    required int id,
    @Default('') String kind,
    String? title,
    String? period,
    String? cycle,
    @JsonKey(name: 'issued_on') @Default('') String issuedOn,
  }) = _IssuedReport;

  /// From JSON.
  factory IssuedReport.fromJson(Map<String, dynamic> json) =>
      _$IssuedReportFromJson(json);
}

/// `GET student-portal/downloads/`: whether report and transcript PDFs may
/// be downloaded (finance cleared), with the official text when not.
@freezed
abstract class DownloadsStatus with _$DownloadsStatus {
  /// Creates the status.
  const factory DownloadsStatus({
    @Default(true) bool downloads,
    String? message,
  }) = _DownloadsStatus;

  /// From JSON.
  factory DownloadsStatus.fromJson(Map<String, dynamic> json) =>
      _$DownloadsStatusFromJson(json);
}
