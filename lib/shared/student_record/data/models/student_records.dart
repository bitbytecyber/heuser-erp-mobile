import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/issued_report.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_results.dart';

part 'student_records.freezed.dart';
part 'student_records.g.dart';

/// What the Results tab shows: results, issued reports and the download
/// lock, fetched and cached together.
@freezed
abstract class StudentRecords with _$StudentRecords {
  /// Creates the bundle.
  const factory StudentRecords({
    required StudentResults results,
    @Default(<IssuedReport>[]) List<IssuedReport> reports,
    @Default(DownloadsStatus()) DownloadsStatus downloads,
  }) = _StudentRecords;

  /// From JSON (the cache).
  factory StudentRecords.fromJson(Map<String, dynamic> json) =>
      _$StudentRecordsFromJson(json);
}
