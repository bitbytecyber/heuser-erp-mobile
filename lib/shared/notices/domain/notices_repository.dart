import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/notices/data/notice.dart';

/// The notice board, cache first (the first page per account).
abstract interface class NoticesRepository {
  /// The cached first page, or `null`.
  Future<NoticePage?> cachedNotices({required int userId});

  /// Fetches a page; the first page is cached.
  Future<Result<NoticePage>> fetchNotices({
    required int userId,
    int offset = 0,
  });
}
