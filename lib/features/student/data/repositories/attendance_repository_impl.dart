import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/attendance_api.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_counters.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_repository.dart';

/// [AttendanceRepository] over [AttendanceApi]: one JSON file per user and
/// key in the student cache (wiped on sign-out); concurrent fetches of the
/// same key share one request.
class AttendanceRepositoryImpl implements AttendanceRepository {
  /// Creates the repository.
  AttendanceRepositoryImpl(this._api, JsonFileCache cache)
    : _cached = CachedReads(cache);

  final AttendanceApi _api;
  final CachedReads _cached;

  static String _month(int userId, DateTime m) =>
      'att_month_${userId}_${AttendanceApi.monthKey(m)}';

  @override
  Future<AttendanceOverview?> cachedOverview({required int userId}) =>
      _cached.read('att_overview_$userId', AttendanceOverview.fromJson);

  @override
  Future<Result<AttendanceOverview>> fetchOverview({required int userId}) =>
      _cached.fetch('att_overview_$userId', () async {
        final (standing, counters) = await (
          _api.fetchStanding(),
          _api.fetchCounters(),
        ).wait;
        // Both or neither: a half-fresh page would mix two moments.
        return standing.flatMap(
          (s) =>
              counters.map((c) => AttendanceOverview(standing: s, counters: c)),
        );
      }, (o) => o.toJson());

  @override
  Future<AttendanceMonth?> cachedMonth({
    required int userId,
    required DateTime month,
  }) => _cached.read(_month(userId, month), AttendanceMonth.fromJson);

  @override
  Future<Result<AttendanceMonth>> fetchMonth({
    required int userId,
    required DateTime month,
  }) => _cached.fetch(
    _month(userId, month),
    () => _api.fetchMonth(month),
    (m) => m.toJson(),
  );

  @override
  Future<SubjectHistory?> cachedSubject({
    required int userId,
    required int course,
  }) => _cached.read('att_subject_${userId}_$course', SubjectHistory.fromJson);

  @override
  Future<Result<SubjectHistory>> fetchSubject({
    required int userId,
    required int course,
  }) => _cached.fetch(
    'att_subject_${userId}_$course',
    () => _api.fetchSubject(course),
    (h) => h.toJson(),
  );
}
