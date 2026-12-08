import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/register_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teacher_homework_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teacher_students_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teaching_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/register_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teacher_homework_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teacher_students_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_homework_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_students_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teaching_repository.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question_api.dart';
import 'package:injectable/injectable.dart';

/// The Teacher portal. Reads are cached in the per-user student cache and the
/// register's outbox in the drafts folder; both are wiped on sign-out.
@module
abstract class TeacherModule {
  /// `campuses/`, `my-teaching/week/`, `my-teaching/home/`.
  @lazySingleton
  TeachingApi teachingApi(Dio dio) => TeachingApi(dio);

  /// `academic-ops/sessions/{id}/register|mark/`.
  @lazySingleton
  RegisterApi registerApi(Dio dio) => RegisterApi(dio);

  /// `homework/`.
  @lazySingleton
  TeacherHomeworkApi teacherHomeworkApi(Dio dio) => TeacherHomeworkApi(dio);

  /// `academic-ops/student-search/`, `students/{id}/360/`.
  @lazySingleton
  TeacherStudentsApi teacherStudentsApi(Dio dio) => TeacherStudentsApi(dio);

  /// The teacher's campus and year, read once per session.
  @lazySingleton
  TeachingContextStore teachingContext(
    TeachingApi api,
    @Named('student') JsonFileCache cache,
  ) => TeachingContextStore(api, CachedReads(cache));

  /// Today and the week.
  @LazySingleton(as: TeachingRepository)
  TeachingRepositoryImpl teachingRepository(
    TeachingApi api,
    TeachingContextStore context,
    @Named('student') JsonFileCache cache,
  ) => TeachingRepositoryImpl(api, context, CachedReads(cache));

  /// Registers and the outbox of unsent marks.
  @LazySingleton(as: RegisterRepository)
  RegisterRepositoryImpl registerRepository(
    RegisterApi api,
    @Named('student') JsonFileCache cache,
    @Named('drafts') JsonFileCache outbox,
  ) => RegisterRepositoryImpl(api, cache, outbox);

  /// Homework and the questions about it.
  @LazySingleton(as: TeacherHomeworkRepository)
  TeacherHomeworkRepositoryImpl teacherHomeworkRepository(
    TeacherHomeworkApi api,
    HomeworkQuestionApi questions,
    TeachingContextStore context,
    @Named('student') JsonFileCache cache,
  ) => TeacherHomeworkRepositoryImpl(
    api,
    questions,
    context,
    CachedReads(cache),
  );

  /// Student search and the teacher's view of a student.
  @LazySingleton(as: TeacherStudentsRepository)
  TeacherStudentsRepositoryImpl teacherStudentsRepository(
    TeacherStudentsApi api,
    TeachingContextStore context,
    @Named('student') JsonFileCache cache,
  ) => TeacherStudentsRepositoryImpl(api, context, CachedReads(cache));
}
