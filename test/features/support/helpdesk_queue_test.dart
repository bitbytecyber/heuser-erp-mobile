import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/support/data/datasources/support_api.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/data/repositories/support_repository_impl.dart';
import 'package:heuser_erp_mobile/features/support/domain/support_repository.dart';
import 'package:heuser_erp_mobile/features/support/presentation/helpdesk_queue_page.dart';
import 'package:heuser_erp_mobile/features/support/presentation/ticket_thread_bloc.dart';
import 'package:heuser_erp_mobile/features/support/presentation/ticket_thread_page.dart';

import '../../helpers/pump_page.dart';
import '../../helpers/stub_adapter.dart';
import '../teacher/presentation/teacher_harness.dart';
import 'support_fixtures.dart';

class _Repo extends Fake implements SupportRepository {
  _Repo(this.thread);
  final res.Result<TicketThread> thread;
  @override
  Future<TicketThread?> cachedThread(
    String name, {
    required int userId,
  }) async => null;
  @override
  Future<res.Result<TicketThread>> fetchThread(
    String name, {
    required int userId,
  }) async => thread;
}

void main() {
  final queue = MyTickets.fromJson(supportJson('queue_admin'));

  test('the queue: GET all-tickets/, requesters parsed, cached per user; Frappe down is unavailable', () async {
    final dir = await Directory.systemTemp.createTemp('queue');
    addTearDown(() => dir.delete(recursive: true));
    final adapter = StubAdapter([
      StubReply(200, supportJson('queue_admin')),
      StubReply(503, supportJson('queue_unavailable')),
    ]);
    final api = SupportApi(
      Dio(BaseOptions(baseUrl: 'https://api.test/'))
        ..httpClientAdapter = adapter,
    );
    expect(SupportApi.allTickets, 'api/v1/support/all-tickets/');
    final repo = SupportRepositoryImpl(
      api,
      JsonFileCache('student', root: () async => dir),
    );
    final first = (await repo.fetchQueue(userId: 1))
        .getOrElse((f) => throw StateError('$f'));
    expect(adapter.requests.single.path, SupportApi.allTickets);
    expect(first.results.first.requester!.name, 'Talha Naqvi');
    expect(first.results.first.requester!.admissionNo, '2026000002');
    expect((await repo.cachedQueue(userId: 1))!.results, hasLength(3));
    expect(await repo.cachedQueue(userId: 2), isNull);
    final down = await repo.fetchQueue(userId: 1);
    expect(down.isLeft(), isTrue);
    expect(down.getLeft().toNullable(), isA<Server>());
  });

  testWidgets(
    'the queue: open first, requesters named; search; All shows resolved',
    (t) async {
      final opened = <String>[];
      await pumpRead<MyTickets>(
        t,
        HelpdeskQueuePage(onOpen: (x) => opened.add(x.id)),
        value: queue,
      );
      expect(find.text('2 tickets'), findsOneWidget);
      expect(find.text('Talha Naqvi · 2026000002'), findsOneWidget);
      expect(find.text('Unknown requester'), findsOneWidget);
      expect(find.text('Gate card not working'), findsNothing);
      await t.tap(find.text('All'));
      await t.pumpAndSettle();
      expect(find.text('Gate card not working'), findsOneWidget);
      await t.enterText(find.byType(EditableText), 'fee');
      await t.pumpAndSettle();
      expect(find.text('1 ticket'), findsOneWidget);
      await t.tap(find.text('Fee challan shows last month'));
      expect(opened, ['0000127']);
    },
  );

  testWidgets('the queue: Helpdesk unavailable; empty; 200% text in dark', (
    t,
  ) async {
    await pumpRead<MyTickets>(
      t,
      HelpdeskQueuePage(onOpen: (_) {}),
      failure: const Failure.server(status: 503),
    );
    expect(find.text('Helpdesk is unavailable right now'), findsOneWidget);
    await pumpRead<MyTickets>(
      t,
      HelpdeskQueuePage(onOpen: (_) {}),
      value: const MyTickets(),
    );
    expect(find.text('No tickets'), findsOneWidget);
    await pumpRead<MyTickets>(
      t,
      HelpdeskQueuePage(onOpen: (_) {}),
      value: queue,
      textScale: 2,
      dark: true,
    );
    expectNoOverflow(t);
  });

  testWidgets(
    "someone else's thread names them and says where replies are made",
    (t) async {
      final thread = TicketThread.fromJson(supportJson('thread_admin'));
      await pumpPage(
        t,
        BlocProvider(
          create: (_) =>
              TicketThreadBloc(_Repo(res.ok(thread)), '0000131', userId: 1)
                ..add(const TicketThreadEvent.started()),
          child: TicketThreadPage(
            ticket: queue.results.first,
            requester: 'Talha Naqvi',
          ),
        ),
        textScale: 2,
        dark: true,
      );
      expect(find.textContaining('Talha Naqvi'), findsWidgets);
      expect(find.text('You'), findsNothing);
      await t.scrollUntilVisible(
        find.textContaining('made in the Helpdesk itself'),
        300,
      );
      expectNoOverflow(t);
    },
  );
}
