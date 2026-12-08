import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// A local file to send in a multipart part.
typedef UploadFile = ({String path, String name});

/// Options for an upload: 60 s to send the body (networking rules).
Options uploadOptions() => Options(sendTimeout: const Duration(seconds: 60));

/// [files] as multipart parts, in order; the server reads them with
/// `getlist(<key>)`, so they go under one repeated key.
Future<List<MultipartFile>> multipartFiles(Iterable<UploadFile> files) =>
    Future.wait([
      for (final f in files) MultipartFile.fromFile(f.path, filename: f.name),
    ]);

/// `GET` [path] as bytes (60 s to receive). A refused download's JSON body
/// arrives as bytes too: it is decoded so the server's `detail` reaches the
/// failure mapper.
Future<Uint8List> getBytes(Dio dio, String path) async {
  try {
    final r = await dio.get<List<int>>(
      path,
      options: Options(
        responseType: ResponseType.bytes,
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    return Uint8List.fromList(r.data ?? const []);
  } on DioException catch (e) {
    throw withJsonBody(e);
  }
}

/// [e] with a bytes body decoded as JSON, when it is JSON.
DioException withJsonBody(DioException e) {
  final res = e.response;
  final data = res?.data;
  if (res == null || data is! List<int>) return e;
  try {
    final decoded = jsonDecode(utf8.decode(data));
    return e.copyWith(
      response: Response<dynamic>(
        requestOptions: res.requestOptions,
        statusCode: res.statusCode,
        headers: res.headers,
        data: decoded,
      ),
    );
  } on Object {
    return e;
  }
}
