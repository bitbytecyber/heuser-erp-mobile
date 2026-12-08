import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/campus_life_api.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_discipline.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';
import 'package:heuser_erp_mobile/features/student/domain/campus_life_repositories.dart';

/// [DisciplineRepository] over [CampusLifeApi]: one cache file per user.
class DisciplineRepositoryImpl implements DisciplineRepository {
  /// Creates the repository.
  DisciplineRepositoryImpl(this._api, JsonFileCache cache)
    : _cached = CachedReads(cache);

  final CampusLifeApi _api;
  final CachedReads _cached;

  @override
  Future<StudentDiscipline?> cached({required int userId}) =>
      _cached.read('discipline_$userId', StudentDiscipline.fromJson);

  @override
  Future<Result<StudentDiscipline>> fetch({required int userId}) => _cached
      .fetch('discipline_$userId', _api.fetchDiscipline, (d) => d.toJson());
}

/// [LibraryRepository] over [CampusLifeApi].
class LibraryRepositoryImpl implements LibraryRepository {
  /// Creates the repository.
  LibraryRepositoryImpl(this._api, JsonFileCache cache)
    : _cached = CachedReads(cache);

  final CampusLifeApi _api;
  final CachedReads _cached;

  /// Catalogue page size.
  static const pageSize = 30;

  @override
  Future<LibraryLoans?> cachedLoans({required int userId}) =>
      _cached.read('library_loans_$userId', LibraryLoans.fromJson);

  @override
  Future<Result<LibraryLoans>> fetchLoans({required int userId}) => _cached
      .fetch('library_loans_$userId', _api.fetchLoans, (l) => l.toJson());

  @override
  Future<CatalogPage?> cachedCatalog({required int userId}) =>
      _cached.read('library_catalog_$userId', CatalogPage.fromJson);

  @override
  Future<Result<CatalogPage>> catalog({
    required int userId,
    String search = '',
    int offset = 0,
  }) {
    Future<Result<CatalogPage>> run() =>
        _api.fetchCatalog(search: search, limit: pageSize, offset: offset);
    if (search.trim().isNotEmpty || offset > 0) return run();
    return _cached.fetch('library_catalog_$userId', run, (p) => p.toJson());
  }
}
