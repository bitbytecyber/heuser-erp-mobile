import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/id_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_counselling.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_records.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/timetable_week.dart';

/// [StudentRepository] over [StudentApi]. Every read is cached as one JSON
/// file per user (keyed by user id, so another account on the same phone
/// never sees it) and the folder is wiped on sign-out. Concurrent fetches of
/// the same thing share one request.
class StudentRepositoryImpl implements StudentRepository {
  /// Creates the repository.
  StudentRepositoryImpl(this._api, JsonFileCache cache)
    : _cached = CachedReads(cache);

  final StudentApi _api;
  final CachedReads _cached;

  Future<T?> _read<T>(String key, T Function(Map<String, dynamic>) parse) =>
      _cached.read(key, parse);

  Future<Result<T>> _fetch<T>(
    String key,
    Future<Result<T>> Function() run,
    Map<String, dynamic> Function(T) toJson,
  ) => _cached.fetch(key, run, toJson);

  static String _day(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  @override
  Future<StudentHome?> cachedHome({required int userId}) =>
      _read('home_$userId', StudentHome.fromJson);

  @override
  Future<Result<StudentHome>> fetchHome({required int userId}) =>
      _fetch('home_$userId', _api.fetchHome, (h) => h.toJson());

  @override
  Future<TimetableWeek?> cachedWeek({
    required int userId,
    required DateTime monday,
  }) => _read('week_${userId}_${_day(monday)}', TimetableWeek.fromJson);

  @override
  Future<Result<TimetableWeek>> fetchWeek({
    required int userId,
    required DateTime monday,
  }) => _fetch(
    'week_${userId}_${_day(monday)}',
    () => _api.fetchWeek(monday),
    (w) => w.toJson(),
  );

  @override
  Future<StudentRecords?> cachedRecords({required int userId}) =>
      _read('records_$userId', StudentRecords.fromJson);

  @override
  Future<Result<StudentRecords>> fetchRecords({required int userId}) =>
      _fetch('records_$userId', () async {
        final (results, reports, downloads) = await (
          _api.fetchResults(),
          _api.fetchReports(),
          _api.fetchDownloads(),
        ).wait;
        // Results are the tab; reports and the lock come with them or the
        // whole refresh counts as failed (the cache keeps the last good set).
        return results.flatMap(
          (r) => reports.flatMap(
            (list) => downloads.map(
              (d) => StudentRecords(results: r, reports: list, downloads: d),
            ),
          ),
        );
      }, (r) => r.toJson());

  @override
  Future<Result<Uint8List>> reportPdf(int id) => _api.fetchReportPdf(id);

  @override
  Future<Result<Uint8List>> transcriptPdf() => _api.fetchTranscriptPdf();

  @override
  Future<Result<Uint8List>> probationLetterPdf(int id) =>
      _api.fetchProbationLetter(id);

  @override
  Future<StudentFees?> cachedFees({required int userId}) =>
      _read('fees_$userId', StudentFees.fromJson);

  @override
  Future<Result<StudentFees>> fetchFees({required int userId}) =>
      _fetch('fees_$userId', _api.fetchFees, (f) => f.toJson());

  @override
  Future<Result<Uint8List>> challanPdf(int invoiceId) =>
      _api.fetchChallanPdf(invoiceId);

  @override
  Future<IdCardBundle?> cachedIdCard({required int userId}) =>
      _read('id_card_$userId', IdCardBundle.fromJson);

  @override
  Future<Result<IdCardBundle>> fetchIdCard({
    required int userId,
  }) => _fetch('id_card_$userId', () async {
    final (card, svg) = await (_api.fetchIdCard(), _api.fetchBarcodeSvg()).wait;
    final previous = await cachedIdCard(userId: userId);
    return card.map((c) {
      final fresh = svg.valueOrNull;
      final kept = previous?.card.code == c.code ? previous?.barcodeSvg : null;
      return IdCardBundle(
        card: c,
        barcodeSvg: fresh != null && fresh.isNotEmpty ? fresh : kept,
      );
    });
  }, (b) => b.toJson());

  @override
  Future<StudentLeave?> cachedLeave({required int userId}) =>
      _read('leave_$userId', StudentLeave.fromJson);

  @override
  Future<Result<StudentLeave>> fetchLeave({required int userId}) =>
      _fetch('leave_$userId', _api.fetchLeave, (l) => l.toJson());

  @override
  Future<Result<LeaveRow>> submitLeave({
    required DateTime start,
    required DateTime end,
    required String reason,
    String? filePath,
    String? fileName,
  }) => _api.submitLeave(
    start: start,
    end: end,
    reason: reason,
    filePath: filePath,
    fileName: fileName,
  );

  @override
  Future<Result<LeaveRow>> withdrawLeave(int id) => _api.withdraw(id);

  @override
  Future<StudentCounselling?> cachedCounselling({required int userId}) =>
      _read('counselling_$userId', StudentCounselling.fromJson);

  @override
  Future<Result<StudentCounselling>> fetchCounselling({required int userId}) =>
      _fetch('counselling_$userId', _api.fetchCounselling, (c) => c.toJson());

  @override
  Future<Result<Commitment>> answerCommitment(
    int id, {
    required bool accept,
    String reason = '',
  }) => _api.answer(id, accept: accept, reason: reason);
}
