import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_discipline.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';

/// The student's discipline file, cache first.
abstract class DisciplineRepository {
  /// The cached file, or `null`.
  Future<StudentDiscipline?> cached({required int userId});

  /// Fetches the file; a success is cached.
  Future<Result<StudentDiscipline>> fetch({required int userId});
}

/// The student's loans (cache first) and the campus catalogue.
abstract class LibraryRepository {
  /// The cached loans, or `null`.
  Future<LibraryLoans?> cachedLoans({required int userId});

  /// Fetches the loans; a success is cached.
  Future<Result<LibraryLoans>> fetchLoans({required int userId});

  /// The cached first page of the whole catalogue, or `null`.
  Future<CatalogPage?> cachedCatalog({required int userId});

  /// A page of the catalogue matching [search]; the first page of an
  /// unfiltered catalogue is cached.
  Future<Result<CatalogPage>> catalog({
    required int userId,
    String search = '',
    int offset = 0,
  });
}
