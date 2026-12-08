import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/class_form_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/class_form_page.dart';

import '../../../helpers/pump_page.dart';
import '../student_fixtures.dart';
import 'today_harness.dart' show iPhone;

class _Repo extends Fake implements PeerRepository {
  _Repo(this.reply);
  final res.Result<PeerClassRow> reply;
  final sent = <NewPeerClass>[];

  @override
  Future<res.Result<PeerClassRow>> createClass(NewPeerClass c) async {
    sent.add(c);
    return reply;
  }
}

void main() {
  final now = DateTime(2026, 11, 29, 15);
  final peer = peerFixture('peer_learning');
  final created = peerClassFixture('peer_class_created');

  ClassFormCubit cubitFor(_Repo repo) =>
      ClassFormCubit(repo, approval: 19, clock: () => now);

  void fill(ClassFormCubit c) => c
    ..titleChanged('Recursion warm-up')
    ..periodChanged(2)
    ..roomChanged(peer.rooms.firstWhere((r) => r.name == 'Lab-Computing'))
    ..startsOnChanged(DateTime(2026, 12, 4))
    ..capacityChanged('6');

  Future<ClassFormCubit> pump(
    WidgetTester tester,
    _Repo repo, {
    double textScale = 1,
  }) async {
    iPhone(tester);
    final cubit = cubitFor(repo);
    addTearDown(cubit.close);
    await pumpPage(
      tester,
      BlocProvider.value(
        value: cubit,
        child: ClassFormPage(peer: peer, now: now),
      ),
      textScale: textScale,
    );
    return cubit;
  }

  testWidgets('says what is missing before sending', (tester) async {
    final repo = _Repo(res.ok(created));
    await pump(tester, repo);
    expect(find.text('New Peer Learning class'), findsOneWidget);
    await tester.tap(find.text('Create class'));
    await tester.pumpAndSettle();
    expect(find.text('Give the class a title.'), findsOneWidget);
    expect(find.text('Choose a period.'), findsOneWidget);
    expect(find.text('Choose a room.'), findsOneWidget);
    expect(repo.sent, isEmpty);
  });

  testWidgets("the server's refusal is shown and the form kept", (
    tester,
  ) async {
    final cubit = await pump(
      tester,
      _Repo(
        res.fail(
          const Failure.validation(
            code: 'room_taken',
            message: 'Lab-Computing is booked at that time.',
          ),
        ),
      ),
    );
    fill(cubit);
    await tester.tap(find.text('Create class'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Lab-Computing is booked at that time.'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Lab-Computing is booked at that time.'), findsOneWidget);
    expect(cubit.state.title, 'Recursion warm-up');
  });

  testWidgets('a created class closes the form with the row', (tester) async {
    iPhone(tester);
    final repo = _Repo(res.ok(created));
    final cubit = cubitFor(repo);
    addTearDown(cubit.close);
    PeerClassRow? result;
    await pumpPage(
      tester,
      Builder(
        builder: (context) => GestureDetector(
          onTap: () async {
            result = await Navigator.of(context).push<PeerClassRow>(
              PageRouteBuilder(
                pageBuilder: (_, _, _) => BlocProvider.value(
                  value: cubit,
                  child: ClassFormPage(peer: peer, now: now),
                ),
              ),
            );
          },
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    fill(cubit);
    await tester.tap(find.text('Create class'));
    await tester.pumpAndSettle();
    expect(repo.sent.single.approval, 19);
    expect(repo.sent.single.until, isNull);
    expect(result, created);
  });

  testWidgets('lays out at 200% text', (tester) async {
    await pump(tester, _Repo(res.ok(created)), textScale: 2);
    expect(tester.takeException(), isNull);
  });
}
