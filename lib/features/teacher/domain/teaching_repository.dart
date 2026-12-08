import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/student_sources.dart';

/// A teacher's day and week, cache first. As a [WeekSource] it feeds the
/// shared timetable with their classes.
abstract interface class TeachingRepository implements WeekSource {
  /// Today as last read on this phone, or `null`.
  Future<TeacherHome?> cachedHome({required int userId});

  /// Reads Today: the campus (cached for the session), then `home/` in one
  /// call. A success is cached.
  Future<Result<TeacherHome>> fetchHome({
    required int userId,
    required DateTime today,
  });
}
