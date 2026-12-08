import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/headers.dart';

/// Conditional GET for the reads the backend tags with an `ETag` (the portal
/// homes, `site-branding/`, `me/feature-flags/`, `me/abilities/`).
///
/// A GET whose answer carried an `ETag` is remembered (in memory, per session
/// token and URL); the next GET of that URL sends `If-None-Match`, and a
/// `304 Not Modified` is answered with the remembered body as a `200`, so
/// callers and `safeCall` never see a 304. Only for that request is `304`
/// accepted by `validateStatus`; every other status keeps Dio's default
/// (4xx/5xx still throw).
///
/// Sits after `SessionTokenInterceptor` (it keys on the token that request
/// carries, so one account never gets another's copy) and before
/// `TransientRetryInterceptor` / `NetworkErrorInterceptor`, which only see
/// errors and so never see a revalidated 304.
class EtagInterceptor extends Interceptor {
  /// Creates the interceptor; [maxEntries] bounds the memory it keeps.
  EtagInterceptor({this.maxEntries = 64});

  /// Most URLs remembered; the least recently used is dropped first.
  final int maxEntries;

  final _entries = <String, _Entry>{}; // insertion-ordered: oldest first

  static const _sent = 'h_etag_entry';

  static String _key(RequestOptions o) =>
      '${o.headers[HHeaders.sessionToken] ?? ''} ${o.uri}';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.method == 'GET') {
      final entry = _entries[_key(options)];
      if (entry != null) {
        options.headers['If-None-Match'] = entry.etag;
        options.extra[_sent] =
            entry; // the body a 304 stands for, even if evicted meanwhile
        final accept = options.validateStatus;
        options.validateStatus = (s) => s == 304 || accept(s);
      }
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final options = response.requestOptions;
    if (options.method != 'GET') {
      handler.next(response);
      return;
    }
    final key = _key(options);
    if (response.statusCode == 304) {
      final entry = options.extra[_sent] as _Entry?;
      if (entry != null) {
        _entries
          ..remove(key)
          ..[key] = entry; // most recently used
        handler.next(
          Response<dynamic>(
            requestOptions: options,
            data: entry.data,
            statusCode: 200,
            headers: response.headers,
            extra: response.extra,
          ),
        );
        return;
      }
    }
    final etag = response.headers.value('etag');
    if (response.statusCode == 200 && etag != null) {
      _entries
        ..remove(key)
        ..[key] = _Entry(etag, response.data);
      while (_entries.length > maxEntries) {
        _entries.remove(_entries.keys.first);
      }
    }
    handler.next(response);
  }

  /// Forgets every remembered body.
  void clear() => _entries.clear();
}

class _Entry {
  const _Entry(this.etag, this.data);

  final String etag;
  final Object? data;
}
