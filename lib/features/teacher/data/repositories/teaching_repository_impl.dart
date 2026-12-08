import 'package:heuser_erp_mobile/core/format/iso_day.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teaching_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_week.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_home.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/class_label.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teaching_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/timetable_week.dart';

/// [TeachingRepository]: Today from `my-teaching/home/` beside the cached
/// campus, the week for the shared timetable, both cached per user.
class TeachingRepositoryImpl implements TeachingRepository {
  /// Creates the repository.
  TeachingRepositoryImpl(this._api, this._context, this._cached);

  final TeachingApi _api;
  final TeachingContextStore _context;
  final CachedReads _cached;

  String _homeKey(int userId) => 'tp_${userId}_home';
  String _weekKey(int userId, DateTime monday) =>
      'tp_${userId}_week_${isoDay(monday)}';

  @override
  Future<TeacherHome?> cachedHome({required int userId}) =>
      _cached.read(_homeKey(userId), TeacherHome.fromJson);

  @override
  Future<Result<TeacherHome>> fetchHome({
    required int userId,
    required DateTime today,
  }) => _cached.fetch(_homeKey(userId), () async {
    final ctx = await _context.context(userId: userId);
    final context = ctx.valueOrNull;
    if (context == null) return fail(ctx.failureOrNull!);
    return await _api.fetchHome(today, context);
  }, (h) => h.toJson());

  @override
  Future<TimetableWeek?> cachedWeek({
    required int userId,
    required DateTime monday,
  }) async {
    final w = await _cached.read(_weekKey(userId, monday), MyWeek.fromJson);
    return w == null ? null : timetableWeekOf(w);
  }

  @override
  Future<Result<TimetableWeek>> fetchWeek({
    required int userId,
    required DateTime monday,
  }) async {
    final r = await _cached.fetch(
      _weekKey(userId, monday),
      () => _api.fetchWeek(monday),
      (w) => w.toJson(),
    );
    return r.map(timetableWeekOf);
  }
}
