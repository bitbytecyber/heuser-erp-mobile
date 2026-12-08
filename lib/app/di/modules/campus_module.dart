import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/gallery/data/gallery_api.dart';
import 'package:heuser_erp_mobile/features/gallery/data/gallery_repository_impl.dart';
import 'package:heuser_erp_mobile/features/gallery/domain/gallery_repository.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/campus_life_api.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/campus_life_repositories_impl.dart';
import 'package:heuser_erp_mobile/features/student/domain/campus_life_repositories.dart';
import 'package:injectable/injectable.dart';

/// Around college: discipline, library and gallery. The cache is the
/// per-user student cache, wiped on sign-out.
@module
abstract class CampusModule {
  /// Discipline and library endpoints.
  @lazySingleton
  CampusLifeApi campusLifeApi(Dio dio) => CampusLifeApi(dio);

  /// The discipline file, cache first.
  @LazySingleton(as: DisciplineRepository)
  DisciplineRepositoryImpl disciplineRepository(
    CampusLifeApi api,
    @Named('student') JsonFileCache cache,
  ) => DisciplineRepositoryImpl(api, cache);

  /// Loans and catalogue.
  @LazySingleton(as: LibraryRepository)
  LibraryRepositoryImpl libraryRepository(
    CampusLifeApi api,
    @Named('student') JsonFileCache cache,
  ) => LibraryRepositoryImpl(api, cache);

  /// Portal gallery endpoints.
  @lazySingleton
  GalleryApi galleryApi(Dio dio) => GalleryApi(dio);

  /// Albums, cache first.
  @LazySingleton(as: GalleryRepository)
  GalleryRepositoryImpl galleryRepository(
    GalleryApi api,
    @Named('student') JsonFileCache cache,
  ) => GalleryRepositoryImpl(api, cache);
}
