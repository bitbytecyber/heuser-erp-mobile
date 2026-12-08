import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/crp_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/crp/crp_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/crp/crp_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';

import '../../../helpers/pump_page.dart';
import '../student_fixtures.dart';
import 'today_harness.dart' show iPhone;

class _Repo extends Fake implements CrpRepository {
  _Repo(this.page);
  final res.Result<StudentCrp> page;
  final left = <int>[];
  final appeals = <(int, String)>[];
  final joined = <int>[];

  @override
  Future<StudentCrp?> cached({required int userId}) async => null;

  @override
  Future<res.Result<StudentCrp>> fetch({required int userId}) async => page;

  @override
  Future<res.Result<CrpCheck>> check(int group) async =>
      res.ok(crpCheckFixture(group == 56 ? 'crp_check_clash' : 'crp_check_ok'));

  @override
  Future<res.Result<CrpPlace>> join(int group) async {
    joined.add(group);
    return res.ok(
      CrpPlace.fromJson(fixtureJson('crp_joined')! as Map<String, dynamic>),
    );
  }

  @override
  Future<res.Result<CrpPlace>> leave(int membership) async {
    left.add(membership);
    return res.fail(
      const Failure.validation(
        code: 'too_late',
        message: "The group's second class has been held.",
      ),
    );
  }

  @override
  Future<res.Result<int>> appeal(int withdrawal, String grounds) async {
    appeals.add((withdrawal, grounds));
    return res.ok(2);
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
    double textScale = 1,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            CrpBloc(repo, _Student(), userId: 1)..add(const CrpEvent.started()),
        child: CrpPage(repo: repo, clock: () => DateTime(2026, 11, 29)),
      ),
      textScale: textScale,
    );
    return repo;
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text));
    await tester.pumpAndSettle();
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  testWidgets('places first, kept apart from attendance; then open CRPs', (
    tester,
  ) async {
    await pump(tester, _Repo(res.ok(crpFixture('crp'))));
    expect(find.text('My places'), findsOneWidget);
    expect(
      find.text('CRP attendance is kept apart from your class attendance.'),
      findsOneWidget,
    );
    expect(find.text('Media & journalism'), findsOneWidget);
    expect(find.text('Withdrawn by the CRP Head'), findsOneWidget);
    expect(find.text('Appeal by Wed 2 Dec'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Engineering pathways'), 300);
    expect(find.text('Suits your subjects'), findsWidgets);
  });

  testWidgets('past the second class: no Leave, a line saying why', (
    tester,
  ) async {
    await pump(tester, _Repo(res.ok(crpFixture('crp'))));
    expect(find.text('Debating & public speaking'), findsOneWidget);
    expect(
      find.text(
        'Only a CRP Head can take you off now: two classes have been held.',
      ),
      findsOneWidget,
    );
    // Only Media & journalism (can_leave) offers Leave.
    expect(find.text('Leave'), findsOneWidget);
  });

  testWidgets('a clash names the class and offers another group', (
    tester,
  ) async {
    final repo = await pump(tester, _Repo(res.ok(crpFixture('crp'))));
    await tapText(tester, 'Engineering pathways · Group 2');
    expect(find.textContaining('AS MED'), findsOneWidget);
    expect(find.text('Try another group'), findsOneWidget);
    expect(find.text('Join Engineering pathways · Group 2'), findsNothing);
    expect(repo.joined, isEmpty);
  });

  testWidgets('no clash: confirm, then join', (tester) async {
    final repo = await pump(tester, _Repo(res.ok(crpFixture('crp'))));
    await tapText(tester, 'Engineering pathways · Group 1');
    expect(find.text('No clash with your classes.'), findsOneWidget);
    await tester.tap(find.text('Join Engineering pathways · Group 1'));
    await tester.pumpAndSettle();
    expect(repo.joined, [55]);
    expect(find.textContaining('You joined'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('leave asks first; too late shows the server text', (
    tester,
  ) async {
    final repo = await pump(tester, _Repo(res.ok(crpFixture('crp'))));
    await tester.tap(find.text('Leave').first);
    await tester.pumpAndSettle();
    expect(find.text('Leave Media & journalism?'), findsOneWidget);
    await tester.tap(find.text('Leave').last);
    await tester.pumpAndSettle();
    expect(repo.left, [42]);
    expect(
      find.text("The group's second class has been held."),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('appeal: grounds required, then sent', (tester) async {
    final repo = await pump(tester, _Repo(res.ok(crpFixture('crp'))));
    await tapText(tester, 'Appeal');
    await tester.tap(find.text('Send appeal'));
    await tester.pumpAndSettle();
    expect(find.text('Write the grounds for the appeal.'), findsOneWidget);
    await tester.enterText(find.byType(EditableText), 'I was in hospital.');
    await tester.tap(find.text('Send appeal'));
    await tester.pumpAndSettle();
    expect(repo.appeals, [(12, 'I was in hospital.')]);
    expect(find.text('Appeal sent.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('no places yet', (tester) async {
    await pump(tester, _Repo(res.ok(crpFixture('crp_none_mine'))));
    expect(find.text("You haven't joined a CRP yet."), findsOneWidget);
  });

  testWidgets('a failed first load: message and retry', (tester) async {
    await pump(tester, _Repo(res.fail(const Failure.noConnection())));
    expect(find.text("Couldn't load Career Readiness"), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('a Restriction replaces the page', (tester) async {
    await pump(tester, _Repo(res.fail(const Failure.forbidden())));
    expect(find.text("You've been called to an office"), findsOneWidget);
  });

  testWidgets('lays out at 200% text', (tester) async {
    await pump(tester, _Repo(res.ok(crpFixture('crp'))), textScale: 2);
    expect(tester.takeException(), isNull);
  });
}
