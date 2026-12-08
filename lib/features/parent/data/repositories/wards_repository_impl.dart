import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/parent/data/datasources/parent_api.dart';
import 'package:heuser_erp_mobile/features/parent/data/datasources/ward_extras_api.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/data/repositories/ward_repository_impl.dart';
import 'package:heuser_erp_mobile/features/parent/domain/ward_repository.dart';
import 'package:heuser_erp_mobile/features/parent/domain/wards_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';

/// [WardsRepository] over the parent apis, in the per-user cache (wiped on
/// sign-out). One [WardRepository] per Ward is kept, so their in-flight
/// reads are shared between screens.
class WardsRepositoryImpl implements WardsRepository {
  /// Creates the repository.
  WardsRepositoryImpl(this._api, this._extras, JsonFileCache cache)
    : _cache = cache,
      _cached = CachedReads(cache);

  final ParentApi _api;
  final WardExtrasApi _extras;
  final JsonFileCache _cache;
  final CachedReads _cached;
  final _wards = <int, WardRepository>{};

  @override
  Future<WardList?> cachedWards({required int userId}) =>
      _cached.read('pp_${userId}_wards', WardList.fromJson);

  @override
  Future<Result<WardList>> fetchWards({required int userId}) =>
      _cached.fetch('pp_${userId}_wards', _api.fetchWards, (w) => w.toJson());

  @override
  Future<int?> rememberedWard({required int userId}) async {
    final json = await _cache.read('pp_${userId}_selected');
    return switch (json?['ward']) {
      final int id => id,
      _ => null,
    };
  }

  @override
  Future<void> rememberWard({required int userId, required int ward}) =>
      _cache.write('pp_${userId}_selected', {'ward': ward});

  @override
  WardRepository ward(int id) =>
      _wards[id] ??= WardRepositoryImpl(_api, _extras, _cached, id);

  @override
  Future<StudentFees?> cachedFees({required int userId}) =>
      _cached.read('pp_${userId}_fees', StudentFees.fromJson);

  /// The household ledger: every Ward's bills in one payload.
  @override
  Future<Result<StudentFees>> fetchFees({required int userId}) =>
      _cached.fetch('pp_${userId}_fees', _extras.fetchFees, (f) => f.toJson());

  @override
  Future<Result<Uint8List>> challanPdf(int invoiceId) =>
      _extras.fetchFeeChallan(invoiceId);

  /// Reports belong to a Ward ([WardRepository.reportPdf]).
  @override
  Future<Result<Uint8List>> reportPdf(int id) async =>
      fail(const Failure.notFound());

  /// Not served to Guardians.
  @override
  Future<Result<Uint8List>> transcriptPdf() async =>
      fail(const Failure.notFound());

  /// Not served to Guardians.
  @override
  Future<Result<Uint8List>> probationLetterPdf(int id) async =>
      fail(const Failure.notFound());
}
