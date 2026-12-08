import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_discipline.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';

/// The student's own discipline file and library (`portal/urls.py`). Both
/// sit behind the `portal` module switch (`503 module_disabled` while it is
/// off); neither answers a Restriction, which the blocs check on `home/`.
class CampusLifeApi {
  /// Creates the api.
  CampusLifeApi(this._dio);

  final Dio _dio;

  /// `me/discipline/`
  static const discipline = 'api/v1/me/discipline/';

  /// `library/my-loans/`
  static const loans = 'api/v1/library/my-loans/';

  /// `library/catalog/`
  static const catalog = 'api/v1/library/catalog/';

  /// `GET me/discipline/`
  Future<Result<StudentDiscipline>> fetchDiscipline() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(discipline);
    return StudentDiscipline.fromJson(r.data!);
  });

  /// `GET library/my-loans/`
  Future<Result<LibraryLoans>> fetchLoans() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(loans);
    return LibraryLoans.fromJson(r.data!);
  });

  /// `GET library/catalog/?search=&limit=&offset=`
  Future<Result<CatalogPage>> fetchCatalog({
    required int limit,
    String search = '',
    int offset = 0,
  }) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      catalog,
      queryParameters: {
        if (search.trim().isNotEmpty) 'search': search.trim(),
        'limit': limit,
        'offset': offset,
      },
    );
    return CatalogPage.fromJson(r.data!);
  });
}
