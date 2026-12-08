import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/domain/ward_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/student_sources.dart';

/// The Guardian's account-level reads: their Wards, which one they last
/// looked at and the household fee ledger. Per-Ward data
/// comes from [ward]. Reads are cache first (the per-user cache, wiped on
/// sign-out).
abstract class WardsRepository implements FeesSource, PdfSource {
  /// The cached Wards, or `null`.
  Future<WardList?> cachedWards({required int userId});

  /// Fetches the Wards; a success is cached.
  Future<Result<WardList>> fetchWards({required int userId});

  /// The Ward [userId] last chose, or `null`.
  Future<int?> rememberedWard({required int userId});

  /// Remembers [ward] as the one on screen (across launches).
  Future<void> rememberWard({required int userId, required int ward});

  /// The data of Ward [id] (the server checks custody on every call).
  WardRepository ward(int id);
}
