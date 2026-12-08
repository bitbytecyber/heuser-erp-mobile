import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/peer_overview.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meeting_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/meetings/meeting_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/meetings/meeting_detail_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/meetings/meeting_form_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/meetings/meetings_list_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/peer/peer_actions.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/peer/peer_page.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../teacher_fixtures.dart';
import 'teacher_harness.dart';
import 'work_fakes.dart';

void main() {
  setUpAll(() => registerFallbackValue((comment: '', status: '')));
  PtmPage ptm() => PtmPage.fromJson(teacherMap('ptm_list'));
  PtmRequest one() => PtmRequest.fromJson(teacherMap('ptm_request'));

  group('Parent meetings', () {
    testWidgets('waiting first; opens one (captured)', (t) async {
      PtmRequest? opened;
      await pumpRead<PtmPage>(
        t,
        MeetingsListPage(onOpen: (r) => opened = r, onInvite: () {}),
        value: ptm(),
      );
      expect(find.text('Physics progress'), findsOneWidget);
      expect(find.text('Invite parents'), findsOneWidget);
      await t.tap(find.text('Physics progress'));
      expect(opened!.status, 'pending');
    });

    testWidgets('a failure, and 200% text', (t) async {
      await pumpRead<PtmPage>(
        t,
        MeetingsListPage(onOpen: (_) {}),
        failure: const Failure.moduleDisabled(code: 'module_disabled'),
      );
      expect(find.text("Couldn't load meeting requests"), findsOneWidget);
      await pumpRead<PtmPage>(
        t,
        MeetingsListPage(onOpen: (_) {}, onInvite: () {}),
        value: ptm(),
        textScale: 2,
      );
      expectNoOverflow(t);
    });

    testWidgets('answer a request and close it', (t) async {
      final repo = MockMeetingsRepository();
      when(() => repo.respond(any(), any())).thenAnswer(
        (_) async =>
            res.ok(one().copyWith(status: 'closed', comment: 'Thursday 10am')),
      );
      await pumpRead<PtmRequest>(
        t,
        MeetingDetailPage(summary: one(), canRespond: true),
        value: one(),
        extra: [
          BlocProvider<MeetingActions>(create: (_) => MeetingActions(repo)),
        ],
      );
      expect(find.textContaining('Faris Abbasi'), findsOneWidget);
      await t.tap(find.text('Answer'));
      await t.pumpAndSettle();
      await t.enterText(find.byType(EditableText), 'Thursday 10am');
      await t.tap(find.text('Close it'));
      await t.pumpAndSettle();
      await t.tap(find.text('Answer').last);
      await t.pumpAndSettle();
      verify(
        () => repo.respond(one().id, (
          comment: 'Thursday 10am',
          status: 'closed',
        )),
      ).called(1);
      expect(find.text('Answer'), findsNothing); // closed now
      await t.pump(const Duration(seconds: 4));
    });

    testWidgets('a request at 200% text, and a failure', (t) async {
      await pumpRead<PtmRequest>(
        t,
        MeetingDetailPage(summary: one(), canRespond: true),
        value: one(),
        textScale: 2,
        extra: [
          BlocProvider<MeetingActions>(
            create: (_) => MeetingActions(MockMeetingsRepository()),
          ),
        ],
      );
      expectNoOverflow(t);
      await pumpRead<PtmRequest>(
        t,
        MeetingDetailPage(summary: one()),
        failure: const Failure.notFound(),
        extra: [
          BlocProvider<MeetingActions>(
            create: (_) => MeetingActions(MockMeetingsRepository()),
          ),
        ],
      );
      expect(find.text("Couldn't load meeting requests"), findsOneWidget);
    });

    testWidgets('the invitation ticks every guardian (captured)', (t) async {
      final repo = MockMeetingsRepository();
      final form = MeetingFormCubit(repo, userId: 1);
      final guardians = LookupCubit<int, List<GuardianContact>>(
        (_) async => res.ok([
          for (final g in teacherJson('ptm_guardians')! as List)
            GuardianContact.fromJson((g as Map).cast<String, dynamic>()),
        ]),
      );
      await pumpPage(
        t,
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: form),
            BlocProvider.value(value: guardians),
          ],
          child: const MeetingFormPage(),
        ),
      );
      form.edit((d) => d.copyWith(student: 2266, studentLabel: 'Ahmed Abbasi'));
      await guardians.load(2266);
      await t.pumpAndSettle();
      expect(find.text('Faris Abbasi'), findsOneWidget);
      expect(form.state.draft.guardians, {2265});
      await t.tap(find.text('Send invitation'));
      await t.pumpAndSettle();
      expect(form.state.draft.problems, {
        MeetingProblem.subject,
        MeetingProblem.message,
      });
    });

    testWidgets('a student with no guardian; 200% text', (t) async {
      final form = MeetingFormCubit(MockMeetingsRepository(), userId: 1);
      final guardians = LookupCubit<int, List<GuardianContact>>(
        (_) async => res.ok(const []),
      );
      await pumpPage(
        t,
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: form),
            BlocProvider.value(value: guardians),
          ],
          child: const MeetingFormPage(),
        ),
        textScale: 2,
      );
      await guardians.load(1);
      await t.pumpAndSettle();
      expect(find.textContaining('No guardian is linked'), findsOneWidget);
      expectNoOverflow(t);
    });
  });

  testWidgets('a student the teacher does not teach: says who to ask', (
    t,
  ) async {
    final guardians = LookupCubit<int, List<GuardianContact>>(
      (_) async =>
          res.fail(const Failure.notFound(message: 'Student not found.')),
    );
    await pumpPage(
      t,
      MultiBlocProvider(
        providers: [
          BlocProvider.value(
            value: MeetingFormCubit(MockMeetingsRepository(), userId: 1),
          ),
          BlocProvider.value(value: guardians),
        ],
        child: const MeetingFormPage(),
      ),
    );
    await guardians.load(1);
    await t.pumpAndSettle();
    expect(
      find.text(
        'You can invite the parents of students you teach. '
        'For anyone else, ask the college office.',
      ),
      findsOneWidget,
    );
  });

  group('Peer learning', () {
    testWidgets('waiting, tutors and classes (captured); approve', (t) async {
      final repo = MockPeerRepository();
      final o = PeerOverview.fromJson(teacherMap('peer_overview'));
      final mine = o.copyWith(
        waiting: [
          o.waiting.last.copyWith(
            canDecide: true,
            status: 'applied',
            facts: const PeerFacts(),
          ),
        ],
      );
      when(() => repo.decide(any(), approve: true))
          .thenAnswer((_) async => res.ok(null));
      await pumpRead<PeerOverview>(
        t,
        const PeerDecisionsPage(),
        value: mine,
        extra: [BlocProvider<PeerActions>(create: (_) => PeerActions(repo))],
      );
      expect(find.text('Waiting for a decision'), findsOneWidget);
      expect(find.text('Mechanics past papers'), findsOneWidget);
      await t.tap(find.text('Approve'));
      await t.pumpAndSettle();
      verify(() => repo.decide(mine.waiting.single.id, approve: true))
          .called(1);
      await t.pump(const Duration(seconds: 4));
    });

    testWidgets('a failure, and 200% text', (t) async {
      await pumpRead<PeerOverview>(
        t,
        const PeerDecisionsPage(),
        failure: const Failure.forbidden(),
        extra: [
          BlocProvider<PeerActions>(
            create: (_) => PeerActions(MockPeerRepository()),
          ),
        ],
      );
      expect(find.text("Couldn't load peer learning"), findsOneWidget);
      await pumpRead<PeerOverview>(
        t,
        const PeerDecisionsPage(),
        value: PeerOverview.fromJson(teacherMap('peer_overview')),
        textScale: 2,
        extra: [
          BlocProvider<PeerActions>(
            create: (_) => PeerActions(MockPeerRepository()),
          ),
        ],
      );
      expectNoOverflow(t);
    });
  });
}
