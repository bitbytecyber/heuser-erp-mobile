import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'stub_adapter.dart';

/// Dio adapter that answers by `METHOD path` (or just `path`), for code
/// that fires several requests at once. Records every request.
class PathAdapter implements HttpClientAdapter {
  /// Replies keyed by `'GET api/v1/x/'` or `'api/v1/x/'`.
  PathAdapter(this.replies);

  /// Replies.
  final Map<String, StubReply> replies;

  /// Requests seen, in order.
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final reply =
        replies['${options.method} ${options.path}'] ??
        replies[options.path] ??
        (throw StateError('no reply for ${options.method} ${options.path}'));
    final error = reply.error;
    if (error != null) throw DioException(requestOptions: options, type: error);
    return ResponseBody.fromString(
      jsonEncode(reply.body ?? <String, Object?>{}),
      reply.status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
