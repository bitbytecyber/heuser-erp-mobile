import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/parent/data/datasources/parent_api.dart';
import 'package:heuser_erp_mobile/features/parent/data/datasources/ward_extras_api.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_extras.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_meeting.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_overview.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_records.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_step.dart';
import 'package:heuser_erp_mobile/features/parent/data/repositories/ward_home_reader.dart';
import 'package:heuser_erp_mobile/features/parent/domain/parent_home.dart';
import 'package:heuser_erp_mobile/features/parent/domain/ward_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/attendance_api.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_counters.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/issued_report.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_records.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/timetable_week.dart';

part 'ward_repository_records.dart';

/// The Ward's apis, cache and key scheme, shared by the reads below and
/// the read-only records in `ward_repository_records.dart`.
abstract class _WardBase implements WardRepository {
  _WardBase(this._api, this._extras, this._cached, this.wardId);

  final ParentApi _api;
  final WardExtrasApi _extras;
  final CachedReads _cached;

  @override
  final int wardId;

  String _key(int userId, String what) => 'pp_${userId}_${wardId}_$what';

  Future<T?> _read<T>(
    int userId,
    String what,
    T Function(Map<String, dynamic>) parse,
  ) => _cached.read(_key(userId, what), parse);

  Future<Result<T>> _fetch<T>(
    int userId,
    String what,
    Future<Result<T>> Function() run,
    Map<String, dynamic> Function(T) toJson,
  ) => _cached.fetch(_key(userId, what), run, toJson);
}

/// [WardRepository] over [ParentApi] and [WardExtrasApi]. Every read is one
/// JSON file per Guardian, Ward and key (`pp_<user>_<ward>_<key>`) in the
/// per-user cache; concurrent fetches of one key share a request.
class WardRepositoryImpl extends _WardBase with _RecordReads {
  /// Creates the repository for Ward [wardId].
  WardRepositoryImpl(super._api, super._extras, super._cached, super.wardId);

  // --- Today ------------------------------------------------------------

  @override
  Future<ParentHome?> cachedHome({required int userId}) =>
      _read(userId, 'home', ParentHome.fromJson);

  @override
  Future<Result<ParentHome>> fetchHome({required int userId}) => _fetch(
    userId,
    'home',
    () =>
        cachedHome(userId: userId)
            .then((previous) => readWardHome(_api, wardId, previous: previous)),
    (h) => h.toJson(),
  );

  // --- attendance (the student screens' source) -------------------------

  @override
  Future<AttendanceOverview?> cachedOverview({required int userId}) =>
      _read(userId, 'att_overview', AttendanceOverview.fromJson);

  /// The standing alone: lates and bunks are the student's own counters
  /// (a Guardian hears of them only at a parent-level step).
  @override
  Future<Result<AttendanceOverview>> fetchOverview({required int userId}) =>
      _fetch(
        userId,
        'att_overview',
        () async => (await _api.fetchStanding(wardId)).map(
          (s) => AttendanceOverview(
            standing: s,
            counters: const AttendanceCounters(),
          ),
        ),
        (o) => o.toJson(),
      );

  @override
  Future<AttendanceMonth?> cachedMonth({
    required int userId,
    required DateTime month,
  }) => _read(
    userId,
    'att_month_${AttendanceApi.monthKey(month)}',
    AttendanceMonth.fromJson,
  );

  @override
  Future<Result<AttendanceMonth>> fetchMonth({
    required int userId,
    required DateTime month,
  }) => _fetch(
    userId,
    'att_month_${AttendanceApi.monthKey(month)}',
    () => _api.fetchMonth(wardId, month),
    (m) => m.toJson(),
  );

  @override
  Future<SubjectHistory?> cachedSubject({
    required int userId,
    required int course,
  }) => _read(userId, 'att_subject_$course', SubjectHistory.fromJson);

  @override
  Future<Result<SubjectHistory>> fetchSubject({
    required int userId,
    required int course,
  }) => _fetch(
    userId,
    'att_subject_$course',
    () => _api.fetchSubject(wardId, course),
    (h) => h.toJson(),
  );

  // --- the week, results, PDFs -----------------------------------------

  @override
  Future<TimetableWeek?> cachedWeek({
    required int userId,
    required DateTime monday,
  }) =>
      _read(userId, 'week_${ParentApi.isoDay(monday)}', TimetableWeek.fromJson);

  @override
  Future<Result<TimetableWeek>> fetchWeek({
    required int userId,
    required DateTime monday,
  }) => _fetch(
    userId,
    'week_${ParentApi.isoDay(monday)}',
    () => _api.fetchWeek(wardId, monday),
    (w) => w.toJson(),
  );

  @override
  Future<StudentRecords?> cachedRecords({required int userId}) =>
      _read(userId, 'records', StudentRecords.fromJson);

  /// Results and reports together (reports carry the finance lock).
  @override
  Future<Result<StudentRecords>> fetchRecords({required int userId}) =>
      _fetch(userId, 'records', () async {
        final (results, reports) = await (
          _api.fetchResults(wardId),
          _api.fetchReports(wardId),
        ).wait;
        return results.flatMap(
          (r) => reports.map(
            (w) => StudentRecords(
              results: r,
              reports: w.reports,
              downloads: DownloadsStatus(
                downloads: w.downloads,
                message: w.message,
              ),
            ),
          ),
        );
      }, (r) => r.toJson());

  @override
  Future<Result<Uint8List>> reportPdf(int id) =>
      _api.fetchReportPdf(wardId, id);

  /// Not served to Guardians.
  @override
  Future<Result<Uint8List>> transcriptPdf() async =>
      fail(const Failure.notFound());

  /// Not served to Guardians.
  @override
  Future<Result<Uint8List>> probationLetterPdf(int id) async =>
      fail(const Failure.notFound());

  @override
  Future<Result<Uint8List>> challanPdf(int invoiceId) =>
      _extras.fetchFeeChallan(invoiceId);

  // --- leave ------------------------------------------------------------

  @override
  Future<StudentLeave?> cachedLeave({required int userId}) =>
      _read(userId, 'leave', StudentLeave.fromJson);

  @override
  Future<Result<StudentLeave>> fetchLeave({required int userId}) =>
      _fetch(userId, 'leave', () => _api.fetchLeave(wardId), (l) => l.toJson());

  @override
  Future<Result<LeaveRow>> submitLeave({
    required DateTime start,
    required DateTime end,
    required String reason,
    String? filePath,
    String? fileName,
  }) => _api.submitLeave(
    wardId,
    start: start,
    end: end,
    reason: reason,
    filePath: filePath,
    fileName: fileName,
  );

  @override
  Future<Result<LeaveRow>> withdrawLeave(int id) =>
      _api.withdrawLeave(wardId, id);

  @override
  Future<Result<AbsenceRow>> sendAbsenceDocument(
    int absence, {
    required String filePath,
    required String fileName,
  }) => _api.sendAbsenceDocument(
    wardId,
    absence,
    filePath: filePath,
    fileName: fileName,
  );
}
