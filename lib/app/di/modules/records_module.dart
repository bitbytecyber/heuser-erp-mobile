import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/appeals_api.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/overview_api.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/subject_change_api.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/records_repositories_impl.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';
import 'package:injectable/injectable.dart';

/// The student's records: overview, appeals and subject changes. The cache
/// is the per-user student cache, wiped on sign-out.
@module
abstract class RecordsModule {
  /// Overview and profile contact endpoints.
  @lazySingleton
  OverviewApi overviewApi(Dio dio) => OverviewApi(dio);

  /// The overview, cache first.
  @LazySingleton(as: OverviewRepository)
  OverviewRepositoryImpl overviewRepository(
    OverviewApi api,
    @Named('student') JsonFileCache cache,
  ) => OverviewRepositoryImpl(api, cache);

  /// Appeals endpoints.
  @lazySingleton
  AppealsApi appealsApi(Dio dio) => AppealsApi(dio);

  /// Appeals, cache first.
  @LazySingleton(as: AppealsRepository)
  AppealsRepositoryImpl appealsRepository(
    AppealsApi api,
    @Named('student') JsonFileCache cache,
  ) => AppealsRepositoryImpl(api, cache);

  /// Subject change endpoints.
  @lazySingleton
  SubjectChangeApi subjectChangeApi(Dio dio) => SubjectChangeApi(dio);

  /// Subject changes, cache first.
  @LazySingleton(as: SubjectChangeRepository)
  SubjectChangeRepositoryImpl subjectChangeRepository(
    SubjectChangeApi api,
    @Named('student') JsonFileCache cache,
  ) => SubjectChangeRepositoryImpl(api, cache);
}
