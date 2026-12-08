import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/homework_api.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/homework_repository_impl.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question_api.dart';
import 'package:injectable/injectable.dart';

/// Studies: homework, questions about it (the api is shared, `SharedModule`)
/// and Guided Study. The cache is the
/// per-user student cache, wiped on sign-out.
@module
abstract class StudyModule {
  /// Homework and Guided Study endpoints.
  @lazySingleton
  HomeworkApi homeworkApi(Dio dio) => HomeworkApi(dio);

  /// Homework, cache first.
  @LazySingleton(as: HomeworkRepository)
  HomeworkRepositoryImpl homeworkRepository(
    HomeworkApi api,
    HomeworkQuestionApi questions,
    @Named('student') JsonFileCache cache,
  ) => HomeworkRepositoryImpl(api, questions, cache);
}
