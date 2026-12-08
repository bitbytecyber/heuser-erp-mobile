import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/auth/data/file_portal_choice_store.dart';
import 'package:heuser_erp_mobile/features/auth/domain/portal_choice_store.dart';
import 'package:heuser_erp_mobile/features/parent/data/datasources/parent_api.dart';
import 'package:heuser_erp_mobile/features/parent/data/datasources/ward_extras_api.dart';
import 'package:heuser_erp_mobile/features/parent/data/repositories/wards_repository_impl.dart';
import 'package:heuser_erp_mobile/features/parent/domain/wards_repository.dart';
import 'package:injectable/injectable.dart';

/// The Parent portal and the role switcher. Both keep their files in the
/// per-user cache, wiped on sign-out.
@module
abstract class ParentModule {
  /// `parent-portal/` endpoints.
  @lazySingleton
  ParentApi parentApi(Dio dio) => ParentApi(dio);

  /// Fees, challans, homework, exams, CRP and the notice board.
  @lazySingleton
  WardExtrasApi wardExtrasApi(Dio dio) => WardExtrasApi(dio);

  /// The Guardian's Wards and each Ward's data, cache first.
  @LazySingleton(as: WardsRepository)
  WardsRepositoryImpl wardsRepository(
    ParentApi api,
    WardExtrasApi extras,
    @Named('student') JsonFileCache cache,
  ) => WardsRepositoryImpl(api, extras, cache);

  /// The portal a multi-role person last chose.
  @LazySingleton(as: PortalChoiceStore)
  FilePortalChoiceStore portalChoices(@Named('student') JsonFileCache cache) =>
      FilePortalChoiceStore(cache);
}
