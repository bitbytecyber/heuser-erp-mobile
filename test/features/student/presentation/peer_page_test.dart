import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';

import '../../../helpers/pump_page.dart';
import '../student_fixtures.dart';
import 'today_harness.dart' show iPhone;

class _Repo extends Fake implements PeerRepository {
  _Repo(this.page);
  final res.Result<StudentPeer> page;
  final calls = <String>[];

  @override
  Future<StudentPeer?> cached({required int userId}) async => null;

  @override
  Future<res.Result<StudentPeer>> fetch({required int userId}) async => page;

  @override
  Future<res.Result<PeerCheck>> check(int id) async => res.ok(
    PeerCheck.fromJson(
      fixtureJson(id == 33 ? 'peer_check_blocked' : 'peer_check_ok')!
          as Map<String, dynamic>,
    ),
  );

  @override
  Future<res.Result<PeerClassRow>> actOnClass(
    int id,
    ClassAction action, {
    String? reason,
  }) async {
    calls.add('${action.name}:$id');
    return res.ok(peerClassFixture('peer_class_joined'));
  }

  @override
  Future<res.Result<TutorApprovalRow>> actOnApproval(
    int id,
    ApprovalAction action,
  ) async {
    calls.add('${action.name}:$id');
    return res.ok(
      TutorApprovalRow.fromJson(
        fixtureJson('peer_offer_accepted')! as Map<String, dynamic>,
      ),
    );
  }

  @override
  Future<res.Result<PeerSessionRow>> cancelSession(
    int id,
    String reason,
  ) async {
    calls.add('session:$id:$reason');
    return res.fail(
      const Failure.validation(
        code: 'started',
        message: 'This session has already started.',
      ),
    );
  }
}

class _Student extends Fake implements StudentRepository {
  @override
  Future<res.Result<StudentHome>> fetchHome({required int userId}) async =>
      res.ok(homeFixture('home_restricted'));
}

void main() {
  Future<_Repo> pump(
    WidgetTester tester,
    _Repo repo, {
    PeerSide side = PeerSide.learn,
    double textScale = 1,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            PeerBloc(repo, _Student(), userId: 1)
              ..add(const PeerEvent.started()),
        child: PeerPage(
          repo: repo,
          initialSide: side,
          onNewClass: (_) async => null,
        ),
      ),
      textScale: textScale,
    );
    return repo;
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text(text).first);
    await tester.pumpAndSettle();
  }

  final page = peerFixture('peer_learning');

  testWidgets('learn: classes to join; check, then join', (tester) async {
    final repo = await pump(tester, _Repo(res.ok(page)));
    expect(find.text('Organic mechanisms practice'), findsOneWidget);
    expect(find.text('Equilibria drop-in'), findsOneWidget);
    await tapText(tester, 'Organic mechanisms practice');
    await tapText(tester, 'Join Organic mechanisms practice');
    expect(repo.calls, ['join:32']);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('learn: a clash is explained and there is no Join', (
    tester,
  ) async {
    final repo = await pump(tester, _Repo(res.ok(page)));
    await tapText(tester, 'Equilibria drop-in');
    expect(find.text('Join Equilibria drop-in'), findsNothing);
    expect(repo.calls, isEmpty);
  });

  testWidgets('tutor: accept the offer; my class shows who joined', (
    tester,
  ) async {
    final repo = await pump(tester, _Repo(res.ok(page)), side: PeerSide.tutor);
    expect(find.text('Your tutor posts'), findsOneWidget);
    expect(find.text('Offered to you'), findsOneWidget);
    await tapText(tester, 'Accept');
    expect(repo.calls, ['accept:49']);
    expect(
      find.text("You're a tutor now. Set up your first class."),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 4));
    await tester.ensureVisible(find.text('Python loops clinic'));
    expect(find.text('Anaya Farooqui'), findsOneWidget);
    expect(find.text('Bilal Qureshi'), findsOneWidget);
  });

  testWidgets('tutor: cancelled sessions sit in date order with a reason', (
    tester,
  ) async {
    await pump(tester, _Repo(res.ok(page)), side: PeerSide.tutor);
    final reason = find.text('Cancelled: Mock exams that week.');
    await tester.ensureVisible(reason);
    await tester.pumpAndSettle();
    expect(reason, findsOneWidget);
    double y(String s) => tester.getTopLeft(find.text(s)).dy;
    final (first, gone, last) = (
      'Thu 3 Dec, 14:00–15:00',
      'Thu 10 Dec, 14:00–15:00',
      'Thu 17 Dec, 14:00–15:00',
    );
    expect(y(first) < y(gone) && y(gone) < y(last), isTrue);
    // Only the two going ahead can be cancelled.
    expect(find.text('Cancel'), findsNWidgets(2));
  });

  testWidgets("tutor: an approval shows the server's own label", (
    tester,
  ) async {
    final relabelled = page.copyWith(
      approvals: [
        for (final a in page.approvals)
          a.copyWith(
            statusLabel: a.status == ApprovalStatus.offered
                ? 'Waiting for you'
                : a.statusLabel,
          ),
      ],
    );
    await pump(tester, _Repo(res.ok(relabelled)), side: PeerSide.tutor);
    expect(find.text('Waiting for you'), findsOneWidget);
    expect(find.text('Offered to you'), findsNothing);
  });

  testWidgets('tutor: cancelling a session asks why; a refusal is shown', (
    tester,
  ) async {
    final repo = await pump(tester, _Repo(res.ok(page)), side: PeerSide.tutor);
    await tapText(tester, 'Cancel');
    await tester.enterText(find.byType(EditableText), 'Mock exams.');
    await tester.tap(find.text('Cancel it'));
    await tester.pumpAndSettle();
    expect(repo.calls, ['session:19088:Mock exams.']);
    expect(find.text('This session has already started.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a failed first load: message and retry', (tester) async {
    await pump(tester, _Repo(res.fail(const Failure.noConnection())));
    expect(find.text("Couldn't load Peer Learning"), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('a Restriction replaces the page', (tester) async {
    await pump(tester, _Repo(res.fail(const Failure.forbidden())));
    expect(find.text("You've been called to an office"), findsOneWidget);
  });

  for (final side in PeerSide.values) {
    testWidgets('lays out at 200% text (${side.name})', (tester) async {
      await pump(tester, _Repo(res.ok(page)), side: side, textScale: 2);
      expect(tester.takeException(), isNull);
    });
  }
}
