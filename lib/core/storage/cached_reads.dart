import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';

/// Cache-first reads shared by the student repositories: one JSON file per
/// key in the student cache (wiped on sign-out), and concurrent fetches of
/// the same key sharing one request.
class CachedReads {
  /// Creates the helper over [_cache].
  CachedReads(this._cache);

  final JsonFileCache _cache;
  final _inFlight = <String, Future<Object>>{};

  /// The cached value under [key], or `null` (an unparsable copy from an
  /// older build is dropped).
  Future<T?> read<T>(String key, T Function(Map<String, dynamic>) parse) async {
    final json = await _cache.read(key);
    if (json == null) return null;
    try {
      return parse(json);
    } on Object catch (_) {
      await _cache.remove(key);
      return null;
    }
  }

  /// Runs [run] (sharing an in-flight call for [key]); a success replaces
  /// the cached copy.
  Future<Result<T>> fetch<T>(
    String key,
    Future<Result<T>> Function() run,
    Map<String, dynamic> Function(T) toJson,
  ) async {
    final shared = _inFlight[key];
    if (shared != null) return await shared as Result<T>;
    final future = run().then((r) async {
      final value = r.valueOrNull;
      if (value != null) await _cache.write(key, toJson(value));
      return r;
    });
    _inFlight[key] = future;
    try {
      return await future;
    } finally {
      _inFlight.removeWhere((k, _) => k == key);
    }
  }
}
