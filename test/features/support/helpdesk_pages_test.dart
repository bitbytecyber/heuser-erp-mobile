import 'dart:async';

import 'package:flutter/widgets.dart' show EditableText;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/domain/support_repository.dart';
import 'package:heuser_erp_mobile/features/support/presentation/helpdesk_bloc.dart';
import 'package:heuser_erp_mobile/features/support/presentation/helpdesk_page.dart';
import 'package:heuser_erp_mobile/features/support/presentation/new_ticket_cubit.dart';
import 'package:heuser_erp_mobile/features/support/presentation/new_ticket_page.dart';
import 'package:heuser_erp_mobile/features/support/presentation/ticket_thread_bloc.dart';
import 'package:heuser_erp_mobile/features/support/presentation/ticket_thread_page.dart';

import '../../helpers/pump_page.dart';
import '../student/presentation/today_harness.dart' show iPhone;
import 'support_fixtures.dart';

// The Helpdesk cannot reach a live Frappe on the test server, so these
// screens are verified here against the backend-view fixtures only.
class _Repo extends Fake implements SupportRepository {
  _Repo({this.list, this.thread, this.created});
  final res.Result<MyTickets>? list;
  final res.Result<TicketThread>? thread;
  final res.Result<TicketCreated>? created;
  final sent = <NewTicket>[];

  @override
  Future<MyTickets?> cachedTickets({required int userId}) async => null;
  @override
  Future<res.Result<MyTickets>> fetchTickets({required int userId}) async =>
      list!;
  @override
  Future<TicketThread?> cachedThread(
    String name, {
    required int userId,
  }) async => null;
  @override
  Future<res.Result<TicketThread>> fetchThread(
    String name, {
    required int userId,
  }) async => thread!;
  @override
  Future<res.Result<TicketCreated>> create(NewTicket ticket) async {
    sent.add(ticket);
    return created!;
  }
}

void main() {
  Future<void> pumpList(
    WidgetTester tester,
    _Repo repo, {
    Future<TicketCreated?> Function()? onAsk,
    double textScale = 1,
    bool dark = false,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            HelpdeskBloc(repo, userId: 1)..add(const HelpdeskEvent.started()),
        child: HelpdeskPage(onAsk: onAsk ?? () async => null, onOpen: (_) {}),
      ),
      textScale: textScale,
      dark: dark,
    );
  }

  testWidgets('tickets: open first, then resolved', (tester) async {
    await pumpList(tester, _Repo(list: res.ok(ticketsFixture())));
    expect(find.text('Ask for help'), findsOneWidget);
    expect(find.text('Fee challan shows the wrong amount'), findsOneWidget);
    expect(find.text('Replied'), findsOneWidget);
    expect(find.text('Ticket 0000124 · 28 Nov 2026'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('ID card photo is blurred'), 300);
    expect(find.text('Resolved'), findsWidgets);
  });

  testWidgets('a ticket raised says so', (tester) async {
    await pumpList(
      tester,
      _Repo(list: res.ok(const MyTickets())),
      onAsk: () async => const TicketCreated(reference: '0000125'),
    );
    expect(
      find.text('Nothing open. Ask whenever you need to.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Ask for help'));
    await tester.pump();
    expect(find.textContaining('Your ticket is 0000125'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('Helpdesk down: unavailable right now', (tester) async {
    await pumpList(
      tester,
      _Repo(list: res.fail(const Failure.server(status: 503))),
    );
    expect(find.text('Helpdesk is unavailable right now'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('list at 200% text, dark', (tester) async {
    await pumpList(
      tester,
      _Repo(list: res.ok(ticketsFixture())),
      textScale: 2,
      dark: true,
    );
    expect(tester.takeException(), isNull);
  });

  Future<void> pumpThread(
    WidgetTester tester,
    _Repo repo, {
    double textScale = 1,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            TicketThreadBloc(repo, '0000123', userId: 1)
              ..add(const TicketThreadEvent.started()),
        child: const TicketThreadPage(ticket: Ticket(id: '0000123')),
      ),
      textScale: textScale,
    );
  }

  testWidgets('thread: the question, the replies as text, read only', (
    tester,
  ) async {
    await pumpThread(tester, _Repo(thread: res.ok(threadFixture())));
    expect(find.text('Ticket 0000123'), findsWidgets);
    expect(find.text('Cannot see my October results'), findsOneWidget);
    expect(find.textContaining('My friends can see theirs.'), findsOneWidget);
    expect(find.textContaining('College office'), findsOneWidget);
    expect(find.textContaining('Physics', findRichText: true), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('raise a new ticket'),
      300,
    );
    expect(find.text('the results page'), findsOneWidget);
  });

  testWidgets('thread not found: unavailable copy', (tester) async {
    await pumpThread(tester, _Repo(thread: res.fail(const Failure.notFound())));
    expect(find.text('Helpdesk is unavailable right now'), findsOneWidget);
  });

  testWidgets('thread at 200% text', (tester) async {
    await pumpThread(
      tester,
      _Repo(thread: res.ok(threadFixture())),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
  });

  Future<_Repo> pumpForm(
    WidgetTester tester,
    _Repo repo, {
    double textScale = 1,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) => NewTicketCubit(
          repo,
          const NewTicket(subject: '', description: '', phone: '0300 1234567'),
        )..admissionFrom(Future.value('2026000010')).ignore(),
        child: const NewTicketPage(),
      ),
      textScale: textScale,
    );
    return repo;
  }

  testWidgets('form: prefilled phone, checks, then sends', (tester) async {
    final repo = await pumpForm(
      tester,
      _Repo(created: res.ok(const TicketCreated(reference: '0000125'))),
    );
    expect(find.text('0300 1234567'), findsOneWidget);
    expect(
      find.text('Sent with your admission number 2026000010'),
      findsOneWidget,
    );
    await tester.ensureVisible(find.text('Send'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(find.text('Fill this in.'), findsNWidgets(2));
    await tester.enterText(find.byType(EditableText).at(0), 'Card');
    await tester.enterText(
      find.byType(EditableText).at(1),
      'It does not scan.',
    );
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(repo.sent.single.admissionNo, '2026000010');
  });

  testWidgets('form: a refusal shows under the fields or as unavailable', (
    tester,
  ) async {
    await pumpForm(
      tester,
      _Repo(created: res.fail(const Failure.server(status: 503))),
    );
    await tester.enterText(find.byType(EditableText).at(0), 'Card');
    await tester.enterText(
      find.byType(EditableText).at(1),
      'It does not scan.',
    );
    await tester.ensureVisible(find.text('Send'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(find.text('Helpdesk is unavailable right now'), findsOneWidget);
  });

  testWidgets('form at 200% text', (tester) async {
    await pumpForm(tester, _Repo(), textScale: 2);
    expect(tester.takeException(), isNull);
  });

  testWidgets('nothing cached: the skeleton', (tester) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            HelpdeskBloc(_Pending(), userId: 1)
              ..add(const HelpdeskEvent.started()),
        child: HelpdeskPage(onAsk: () async => null, onOpen: (_) {}),
      ),
    );
    expect(find.text('Ask for help'), findsOneWidget);
  });
}

class _Pending extends _Repo {
  @override
  Future<res.Result<MyTickets>> fetchTickets({required int userId}) =>
      Completer<res.Result<MyTickets>>().future;
}
