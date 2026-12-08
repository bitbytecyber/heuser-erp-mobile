import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/me/data/feature_flags_repository_impl.dart';
import 'package:heuser_erp_mobile/features/me/data/me_api.dart';
import 'package:heuser_erp_mobile/features/support/data/datasources/support_api.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/data/repositories/support_repository_impl.dart';

import '../../helpers/stub_adapter.dart';
import 'support_fixtures.dart';

void main() {
  (Dio, StubAdapter) dio(List<StubReply> replies) {
    final adapter = StubAdapter(replies);
    return (
      Dio(BaseOptions(baseUrl: 'https://api.test/'))
        ..httpClientAdapter = adapter,
      adapter,
    );
  }

  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));

  test('paths end with a slash; names are escaped', () {
    expect(SupportApi.myTickets, 'api/v1/support/my-tickets/');
    expect(
      SupportApi.thread('0000123'),
      'api/v1/support/my-tickets/0000123/thread/',
    );
    expect(
      SupportApi.thread('HD/1'),
      'api/v1/support/my-tickets/HD%2F1/thread/',
    );
  });

  test('tickets: the captured list', () async {
    final (d, a) = dio([StubReply(200, supportJson('tickets'))]);
    final t = value(await SupportApi(d).fetchTickets());
    expect(
      (a.requests.single.method, a.requests.single.path),
      ('GET', SupportApi.myTickets),
    );
    expect(t.results.map((x) => x.status), ['Open', 'Replied', 'Resolved']);
    expect(t.results.last.resolvedAt, '2026-11-04T07:00:00Z');
  });

  test('create: POST with only what was given', () async {
    final (d, a) = dio([StubReply(201, supportJson('ticket_created'))]);
    final c = value(
      await SupportApi(d).createTicket(
        const NewTicket(
          subject: 'Library card not working',
          description: 'The scanner rejects my card.',
          phone: '0300-1234567',
          email: '',
          admissionNo: '2026000010',
        ),
      ),
    );
    expect(a.requests.single.method, 'POST');
    expect(a.requests.single.data, {
      'subject': 'Library card not working',
      'description': 'The scanner rejects my card.',
      'phone': '0300-1234567',
      'admission_no': '2026000010',
    });
    expect(c.reference, '0000125');
  });

  test('create refused: DRF field errors', () async {
    final (d, _) = dio([StubReply(400, supportJson('ticket_create_invalid'))]);
    final f =
        (await SupportApi(d).createTicket(
              const NewTicket(subject: '', description: 'x', phone: ''),
            )).failureOrNull!
            as Validation;
    expect(f.fieldErrors['phone'], 'This field is required.');
    expect(f.fieldErrors['subject'], 'This field may not be blank.');
  });

  test('thread: description and messages', () async {
    final (d, a) = dio([StubReply(200, supportJson('thread'))]);
    final t = value(await SupportApi(d).fetchThread('0000123'));
    expect(a.requests.single.path, SupportApi.thread('0000123'));
    expect(t.ticket.subject, 'Cannot see my October results');
    expect(t.messages.map((m) => m.fromSupport), [true, false]);
  });

  test(
    'outage and switch off are failures the page calls unavailable',
    () async {
      final (d, _) = dio([
        StubReply(503, supportJson('unavailable')),
        StubReply(503, supportJson('switch_off')),
      ]);
      final api = SupportApi(d);
      expect(
        (await api.fetchTickets()).failureOrNull,
        const Failure.server(status: 503),
      );
      expect((await api.fetchTickets()).failureOrNull, isA<ModuleDisabled>());
    },
  );

  group('repositories', () {
    late Directory dir;
    setUp(() => dir = Directory.systemTemp.createTempSync('sup'));
    tearDown(() => dir.deleteSync(recursive: true));

    test('tickets and threads are cached per user', () async {
      final (d, _) = dio([
        StubReply(200, supportJson('tickets')),
        StubReply(200, supportJson('thread')),
      ]);
      final repo = SupportRepositoryImpl(
        SupportApi(d),
        JsonFileCache('t', root: () async => dir),
      );
      expect(await repo.cachedTickets(userId: 1), isNull);
      await repo.fetchTickets(userId: 1);
      expect((await repo.cachedTickets(userId: 1))!.results, hasLength(3));
      expect(await repo.cachedTickets(userId: 2), isNull);
      await repo.fetchThread('0000123', userId: 1);
      expect(
        (await repo.cachedThread('0000123', userId: 1))!.messages,
        hasLength(2),
      );
    });

    test('feature flags (live capture): support is off; cached', () async {
      final (d, a) = dio([StubReply(200, supportJson('feature_flags'))]);
      final repo = FeatureFlagsRepositoryImpl(
        MeApi(d),
        JsonFileCache('t', root: () async => dir),
      );
      final flags = value(await repo.fetch(userId: 1));
      expect(a.requests.single.path, MeApi.featureFlags);
      expect((flags['support'], flags['notifications']), (false, true));
      expect((await repo.cached(userId: 1))!['support'], isFalse);
    });
  });
}
