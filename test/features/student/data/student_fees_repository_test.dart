import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/student_repository_impl.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart';

import '../student_fixtures.dart';

/// Answers per path: JSON for the card, raw text for the barcode, or a
/// transport failure for everything when [offline].
class _Server implements HttpClientAdapter {
  bool offline = false;
  bool barcodeFails = false;
  Map<String, dynamic>? card;

  @override
  Future<ResponseBody> fetch(
    RequestOptions o,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (offline) {
      throw DioException(
        requestOptions: o,
        type: DioExceptionType.connectionError,
      );
    }
    if (o.path == StudentApi.idCardBarcode) {
      if (barcodeFails) return ResponseBody.fromString('', 500);
      return ResponseBody.fromString(barcodeSvgFixture(), 200);
    }
    final body = o.path == StudentApi.idCard
        ? (card ?? fixtureJson('id_card')! as Map<String, dynamic>)
        : fixtureJson('fees');
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late Directory dir;
  late JsonFileCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('student_fees');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  StudentRepositoryImpl repo(_Server server) => StudentRepositoryImpl(
    StudentApi(
      Dio(BaseOptions(baseUrl: 'https://api.test/'))
        ..httpClientAdapter = server,
    ),
    cache,
  );

  test('fees are cached per user; a failure keeps them', () async {
    final server = _Server();
    final r = repo(server);
    expect(await r.cachedFees(userId: 1), isNull);
    final fees = (await r.fetchFees(userId: 1)).valueOrNull;
    expect(await r.cachedFees(userId: 1), fees);
    expect(await r.cachedFees(userId: 2), isNull);
    server.offline = true;
    expect((await r.fetchFees(userId: 1)).failureOrNull, isA<Unreachable>());
    expect(await r.cachedFees(userId: 1), fees);
  });

  test('the ID card and its barcode survive going offline', () async {
    final server = _Server();
    final r = repo(server);
    final online = (await r.fetchIdCard(userId: 1)).valueOrNull!;
    expect(online.barcodeSvg, contains('<svg'));
    server.offline = true;
    expect((await r.fetchIdCard(userId: 1)).isOk, isFalse);
    // A fresh repository (an app restart at the gate) still has it.
    final cold = repo(server);
    expect(await cold.cachedIdCard(userId: 1), online);
  });

  test('a failed barcode keeps the cached one for the same code', () async {
    final server = _Server();
    final r = repo(server);
    final first = (await r.fetchIdCard(userId: 1)).valueOrNull!;
    server.barcodeFails = true;
    final again = (await r.fetchIdCard(userId: 1)).valueOrNull!;
    expect(again.barcodeSvg, first.barcodeSvg);
  });

  test(
    'a new code drops the old barcode rather than show a wrong one',
    () async {
      final server = _Server();
      final r = repo(server);
      await r.fetchIdCard(userId: 1);
      server
        ..barcodeFails = true
        ..card = {
          ...fixtureJson('id_card')! as Map<String, dynamic>,
          'barcode_value': 'HEU-NEWCODE',
        };
      final again = (await r.fetchIdCard(userId: 1)).valueOrNull!;
      expect(again.card.code, 'HEU-NEWCODE');
      expect(again.barcodeSvg, isNull);
    },
  );

  test('the challan passes through', () async {
    final r = repo(_Server());
    expect((await r.challanPdf(1)).isOk, isTrue);
  });
}
