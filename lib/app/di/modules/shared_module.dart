import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question_api.dart';
import 'package:heuser_erp_mobile/shared/notices/data/notices_api.dart';
import 'package:heuser_erp_mobile/shared/notices/data/notices_repository_impl.dart';
import 'package:heuser_erp_mobile/shared/notices/domain/notices_repository.dart';
import 'package:injectable/injectable.dart';

/// What several portals read the same way: the notice board (Guardians and
/// teachers) and questions about homework (students and teachers).
@module
abstract class SharedModule {
  /// `announcements/`.
  @lazySingleton
  NoticesApi noticesApi(Dio dio) => NoticesApi(dio);

  /// The notice board, cache first.
  @LazySingleton(as: NoticesRepository)
  NoticesRepositoryImpl noticesRepository(
    NoticesApi api,
    @Named('student') JsonFileCache cache,
  ) => NoticesRepositoryImpl(api, cache);

  /// `homework-help/assignment-queries/`.
  @lazySingleton
  HomeworkQuestionApi homeworkQuestionApi(Dio dio) => HomeworkQuestionApi(dio);
}
