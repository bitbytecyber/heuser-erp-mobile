import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/headers.dart';
import 'package:heuser_erp_mobile/core/network/interceptors/etag_interceptor.dart';

/// A reply with headers: status, JSON body (none for a 304), optional ETag.
typedef _Reply = ({int status, Object? body, String? etag});

/// Answers from a queue and records the requests, like `StubAdapter`, with an
/// `ETag` header on the reply.
class _Adapter implements HttpClientAdapter {
  _Adapter(this.replies);

  final List<_Reply> replies;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final r = replies.removeAt(0);
    return ResponseBody.fromString(
      r.status == 304 ? '' : jsonEncode(r.body),
      r.status,
      headers: {
        if (r.status != 304)
          Headers.contentTypeHeader: [Headers.jsonContentType],
        if (r.etag != null) 'etag': [r.etag!],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Dio _dio(_Adapter adapter) => Dio(BaseOptions(baseUrl: 'https://api.test'))
  ..httpClientAdapter = adapter
  ..interceptors.add(EtagInterceptor(maxEntries: 2));

void main() {
  test(
    'sends If-None-Match and answers a 304 with the remembered body',
    () async {
      final adapter = _Adapter([
        (status: 200, body: {'n': 1}, etag: '"a"'),
        (status: 304, body: null, etag: '"a"'),
      ]);
      final dio = _dio(adapter);
      final first = await dio.get<dynamic>('/api/v1/me/abilities/');
      final second = await dio.get<dynamic>('/api/v1/me/abilities/');
      expect(adapter.requests.first.headers['If-None-Match'], isNull);
      expect(adapter.requests.last.headers['If-None-Match'], '"a"');
      expect((second.statusCode, second.data), (200, first.data));
    },
  );

  test(
    'a changed answer replaces the copy; an untagged one is not kept',
    () async {
      final adapter = _Adapter([
        (status: 200, body: {'n': 1}, etag: '"a"'),
        (status: 200, body: {'n': 2}, etag: '"b"'),
        (status: 304, body: null, etag: '"b"'),
        (status: 200, body: {'x': 1}, etag: null),
        (status: 200, body: {'x': 1}, etag: null),
      ]);
      final dio = _dio(adapter);
      await dio.get<dynamic>('/home/');
      expect((await dio.get<dynamic>('/home/')).data, {'n': 2});
      expect((await dio.get<dynamic>('/home/')).data, {'n': 2});
      expect(adapter.requests[2].headers['If-None-Match'], '"b"');
      await dio.get<dynamic>('/plain/');
      await dio.get<dynamic>('/plain/');
      expect(adapter.requests.last.headers['If-None-Match'], isNull);
    },
  );

  test('another session token never gets the copy', () async {
    final adapter = _Adapter([
      (status: 200, body: {'who': 'a'}, etag: '"a"'),
      (status: 200, body: {'who': 'b'}, etag: '"b"'),
    ]);
    final dio = _dio(adapter);
    await dio.get<dynamic>(
      '/home/',
      options: Options(headers: {HHeaders.sessionToken: 'tok-a'}),
    );
    final other = await dio.get<dynamic>(
      '/home/',
      options: Options(headers: {HHeaders.sessionToken: 'tok-b'}),
    );
    expect(adapter.requests.last.headers['If-None-Match'], isNull);
    expect(other.data, {'who': 'b'});
  });

  test('errors still throw and writes are left alone', () async {
    final adapter = _Adapter([
      (status: 200, body: {'n': 1}, etag: '"a"'),
      (status: 403, body: {'detail': 'no'}, etag: null),
      (status: 200, body: {'ok': true}, etag: '"w"'),
    ]);
    final dio = _dio(adapter);
    await dio.get<dynamic>('/home/');
    await expectLater(dio.get<dynamic>('/home/'), throwsA(isA<DioException>()));
    await dio.post<dynamic>('/home/');
    expect(adapter.requests.last.headers['If-None-Match'], isNull);
  });

  test(
    'keeps at most maxEntries URLs, dropping the least recently used',
    () async {
      final adapter = _Adapter([
        for (final p in ['a', 'b', 'c'])
          (status: 200, body: {'p': p}, etag: '"$p"'),
        (status: 200, body: {'p': 'a'}, etag: '"a"'),
        (status: 304, body: null, etag: '"c"'),
      ]);
      final dio = _dio(adapter);
      for (final p in ['a', 'b', 'c']) {
        await dio.get<dynamic>('/$p/');
      }
      await dio.get<dynamic>('/a/'); // evicted: asked in full
      expect(adapter.requests[3].headers['If-None-Match'], isNull);
      expect((await dio.get<dynamic>('/c/')).data, {'p': 'c'});
    },
  );
}
