import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/me/domain/feature_flags_repository.dart';
import 'package:heuser_erp_mobile/features/me/presentation/cubit/feature_flags_cubit.dart';
import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';
import 'package:heuser_erp_mobile/features/support/domain/support_repository.dart';
import 'package:heuser_erp_mobile/features/support/domain/ticket_rules.dart';
import 'package:heuser_erp_mobile/features/support/presentation/helpdesk_bloc.dart';
import 'package:heuser_erp_mobile/features/support/presentation/new_ticket_cubit.dart';
import 'package:heuser_erp_mobile/features/support/presentation/ticket_thread_bloc.dart';
import 'package:mocktail/mocktail.dart';

import 'support_fixtures.dart';

class _Repo extends Mock implements SupportRepository;

class _Flags extends Mock implements FeatureFlagsRepository;

void main() {
  late _Repo repo;
  setUpAll(
    () => registerFallbackValue(
      const NewTicket(subject: '', description: '', phone: ''),
    ),
  );
  setUp(() => repo = _Repo());
  final tickets = ticketsFixture();
  final thread = threadFixture();
  const down = Failure.server(status: 503);

  group('HelpdeskBloc', () {
    blocTest<HelpdeskBloc, HelpdeskState>(
      'cache, then fresh',
      setUp: () {
        when(() => repo.cachedTickets(userId: 1))
            .thenAnswer((_) async => const MyTickets());
        when(() => repo.fetchTickets(userId: 1))
            .thenAnswer((_) async => res.ok(tickets));
      },
      build: () => HelpdeskBloc(repo, userId: 1),
      act: (b) => b.add(const HelpdeskEvent.started()),
      expect: () => [
        const HelpdeskState.ready(tickets: MyTickets(), refreshing: true),
        HelpdeskState.ready(tickets: tickets),
      ],
    );

    blocTest<HelpdeskBloc, HelpdeskState>(
      'no cache and Helpdesk down: failure; retry loads',
      setUp: () {
        when(() => repo.cachedTickets(userId: 1)).thenAnswer((_) async => null);
        when(() => repo.fetchTickets(userId: 1))
            .thenAnswer((_) async => res.fail(down));
      },
      build: () => HelpdeskBloc(repo, userId: 1),
      act: (b) async {
        b.add(const HelpdeskEvent.started());
        await b.stream.firstWhere((s) => s is HelpdeskFailed);
        when(() => repo.fetchTickets(userId: 1))
            .thenAnswer((_) async => res.ok(tickets));
        b.add(const HelpdeskEvent.refreshed());
      },
      expect: () => [
        const HelpdeskState.failure(down),
        const HelpdeskState.loading(),
        HelpdeskState.ready(tickets: tickets),
      ],
    );

    blocTest<HelpdeskBloc, HelpdeskState>(
      'a failed refresh keeps the list',
      setUp: () =>
          when(() => repo.fetchTickets(userId: 1))
              .thenAnswer((_) async => res.fail(down)),
      build: () => HelpdeskBloc(repo, userId: 1),
      seed: () => HelpdeskState.ready(tickets: tickets),
      act: (b) => b.add(const HelpdeskEvent.refreshed()),
      expect: () => [
        HelpdeskState.ready(tickets: tickets, refreshing: true),
        HelpdeskState.ready(tickets: tickets, failure: down),
      ],
    );
  });

  group('TicketThreadBloc', () {
    blocTest<TicketThreadBloc, TicketThreadState>(
      'cache, then fresh',
      setUp: () {
        when(() => repo.cachedThread('0000123', userId: 1))
            .thenAnswer((_) async => thread);
        when(() => repo.fetchThread('0000123', userId: 1))
            .thenAnswer((_) async => res.ok(thread));
      },
      build: () => TicketThreadBloc(repo, '0000123', userId: 1),
      act: (b) => b.add(const TicketThreadEvent.started()),
      expect: () => [
        TicketThreadState.ready(thread: thread, refreshing: true),
        TicketThreadState.ready(thread: thread),
      ],
    );

    blocTest<TicketThreadBloc, TicketThreadState>(
      'a missing ticket fails; a failed refresh keeps the thread',
      setUp: () {
        when(() => repo.cachedThread('x', userId: 1))
            .thenAnswer((_) async => null);
        when(() => repo.fetchThread('x', userId: 1))
            .thenAnswer((_) async => res.fail(const Failure.notFound()));
      },
      build: () => TicketThreadBloc(repo, 'x', userId: 1),
      act: (b) => b.add(const TicketThreadEvent.started()),
      expect: () => [const TicketThreadState.failure(Failure.notFound())],
    );

    blocTest<TicketThreadBloc, TicketThreadState>(
      'refresh failure over content',
      setUp: () =>
          when(() => repo.fetchThread('0000123', userId: 1))
              .thenAnswer((_) async => res.fail(down)),
      build: () => TicketThreadBloc(repo, '0000123', userId: 1),
      seed: () => TicketThreadState.ready(thread: thread),
      act: (b) async {
        b.add(const TicketThreadEvent.refreshed());
        await b.stream.firstWhere(
          (s) => s is TicketThreadReady && s.failure != null,
        );
        b.add(const TicketThreadEvent.refreshed());
      },
      skip: 2,
      expect: () => [
        TicketThreadState.ready(thread: thread, refreshing: true),
        TicketThreadState.ready(thread: thread, failure: down),
      ],
    );
  });

  group('NewTicketCubit', () {
    const draft = NewTicket(
      subject: '',
      description: '',
      phone: '0300 1234567',
      email: 'x@nomail.com',
    );
    final created = TicketCreated.fromJson(supportJson('ticket_created'));

    blocTest<NewTicketCubit, NewTicketState>(
      'refuses an empty draft without sending',
      build: () => NewTicketCubit(repo, draft),
      act: (c) => c.send(),
      expect: () => [
        const NewTicketState(
          draft: draft,
          problems: {
            'subject': TicketProblem.required,
            'description': TicketProblem.required,
          },
        ),
      ],
      verify: (_) => verifyNever(() => repo.create(any())),
    );

    blocTest<NewTicketCubit, NewTicketState>(
      'editing clears the field problem; send trims and drops the placeholder email',
      setUp: () {
        when(() => repo.create(any())).thenAnswer((_) async => res.ok(created));
      },
      build: () => NewTicketCubit(repo, draft),
      seed: () => const NewTicketState(
        draft: draft,
        problems: {'subject': TicketProblem.required},
      ),
      act: (c) async {
        c.changed((d) => d.copyWith(subject: ' Card ', description: 'Broken '));
        expect(c.state.problems, isEmpty);
        await c.send();
        await c.send();
      },
      verify: (c) {
        final sent =
            verify(() => repo.create(captureAny())).captured.single
                as NewTicket;
        expect(
          (sent.subject, sent.description, sent.email),
          ('Card', 'Broken', null),
        );
        expect(c.state.sent, created);
      },
    );

    blocTest<NewTicketCubit, NewTicketState>(
      'a refusal is kept for the page; the admission number fills in once',
      setUp: () {
        when(() => repo.create(any()))
            .thenAnswer((_) async => res.fail(const Failure.rateLimited()));
      },
      build: () =>
          NewTicketCubit(repo, draft.copyWith(subject: 'S', description: 'D')),
      act: (c) async {
        await c.admissionFrom(Future.value('2026000010'));
        await c.admissionFrom(Future.value('other'));
        await c.admissionFrom(Future.value());
        await c.send();
      },
      verify: (c) {
        expect(c.state.draft.admissionNo, '2026000010');
        expect(
          (c.state.sending, c.state.failure),
          (false, const Failure.rateLimited()),
        );
      },
    );
  });

  group('FeatureFlagsCubit', () {
    late _Flags flags;
    setUp(() => flags = _Flags());

    blocTest<FeatureFlagsCubit, Map<String, bool>>(
      'cached, then the server; a failure keeps what is known',
      setUp: () {
        when(() => flags.cached(userId: 1))
            .thenAnswer((_) async => {'support': true});
        when(() => flags.fetch(userId: 1))
            .thenAnswer((_) async => res.fail(down));
      },
      build: () => FeatureFlagsCubit(flags, userId: 1),
      act: (c) => c.start(),
      expect: () => [
        {'support': true},
      ],
      verify: (c) => expect((c.isOn('support'), c.isOn('nope')), (true, false)),
    );

    blocTest<FeatureFlagsCubit, Map<String, bool>>(
      'no cache: the server',
      setUp: () {
        when(() => flags.cached(userId: 1)).thenAnswer((_) async => null);
        when(() => flags.fetch(userId: 1))
            .thenAnswer((_) async => res.ok({'support': false}));
      },
      build: () => FeatureFlagsCubit(flags, userId: 1),
      act: (c) => c.start(),
      expect: () => [
        {'support': false},
      ],
    );
  });
}
