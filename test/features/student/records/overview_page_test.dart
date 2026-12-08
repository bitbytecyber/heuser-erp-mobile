import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/overview_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/overview_page.dart';

import '../../../helpers/pump_page.dart';
import '../presentation/today_harness.dart' show iPhone;
import '../records_fixtures.dart';

class _Repo extends Fake implements OverviewRepository {
  _Repo(this.result, {this.pending = false});
  final res.Result<OverviewBundle> result;
  final bool pending;

  @override
  Future<OverviewBundle?> cached({required int userId}) async => null;

  @override
  Future<res.Result<OverviewBundle>> fetch({required int userId}) => pending
      ? Completer<res.Result<OverviewBundle>>().future
      : Future.value(result);
}

void main() {
  final opened = <String>[];
  var changes = 0;
  var appeals = 0;

  Future<void> pump(
    WidgetTester tester,
    _Repo repo, {
    double textScale = 1,
    bool dark = false,
    bool settle = true,
  }) async {
    opened.clear();
    changes = 0;
    appeals = 0;
    iPhone(tester);
    final page = BlocProvider(
      create: (_) =>
          OverviewBloc(repo, userId: 1)..add(const OverviewEvent.started()),
      child: OverviewPage(
        onSubject: (s) => opened.add(s.name),
        onChanges: () => changes++,
        onAppeals: () => appeals++,
        onEditContact: (c) async =>
            c.copyWith(address: 'House 9, Street 2, G-6, Islamabad'),
      ),
    );
    await pumpPage(tester, page, textScale: textScale, dark: dark);
  }

  testWidgets('Edit your details: the saved details show at once', (
    tester,
  ) async {
    await pump(tester, _Repo(res.ok(bundleFixture())));
    await tester.scrollUntilVisible(find.text('Edit your details'), 300);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -300));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit your details'));
    await tester.pumpAndSettle();
    expect(find.text('House 9, Street 2, G-6, Islamabad'), findsOneWidget);
  });

  testWidgets('who, the year, subjects with teachers, contact', (tester) async {
    await pump(tester, _Repo(res.ok(bundleFixture())));
    expect(find.text('Zainab Bukhari'), findsOneWidget);
    expect(find.text('Student ID 2026000010'), findsOneWidget);
    expect(find.text('AS Level · 2026-27 · Heuser College'), findsOneWidget);
    expect(find.text('4 subjects'), findsOneWidget);
    expect(find.text('Teacher: Dr. Parsa Asif'), findsOneWidget);
    expect(find.text('You are suspended'), findsNothing);
    await tester.tap(find.text('Chemistry'));
    expect(opened, ['Chemistry']);
    await tester.scrollUntilVisible(find.text('Emergency contact'), 300);
    expect(find.text('0300 9876543 (Mother)'), findsOneWidget);
    expect(find.text('0321 4567890'), findsOneWidget);
    await tester.tap(find.text('Ask to change a subject or teacher'));
    expect(changes, 1);
  });

  testWidgets(
    'suspended: still readable, the reason first, Appeals; no links',
    (tester) async {
      await pump(tester, _Repo(res.ok(bundleFixture('overview_suspended'))));
      expect(find.text('You are suspended'), findsOneWidget);
      expect(find.textContaining('gate pass'), findsOneWidget);
      expect(find.text('Since 30 Nov 2026'), findsOneWidget);
      await tester.tap(find.text('Appeals'));
      expect(appeals, 1);
      await tester.tap(find.text('Chemistry'));
      expect(opened, isEmpty);
      expect(find.text('Ask to change a subject or teacher'), findsNothing);
      expect(find.text('Edit your details'), findsNothing);
      expect(find.text('Zainab Bukhari'), findsOneWidget);
    },
  );

  testWidgets('a failed first load: message and retry', (tester) async {
    await pump(tester, _Repo(res.fail(const Failure.noConnection())));
    expect(find.text("Couldn't load your overview"), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('no cache: the skeleton holds the layout', (tester) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) => OverviewBloc(
          _Repo(res.ok(bundleFixture()), pending: true),
          userId: 1,
        )..add(const OverviewEvent.started()),
        child: const OverviewPage(),
      ),
    );
    expect(find.text('Student Name'), findsOneWidget);
  });

  testWidgets('lays out at 200% text, dark, suspended', (tester) async {
    await pump(
      tester,
      _Repo(res.ok(bundleFixture('overview_suspended'))),
      textScale: 2,
      dark: true,
    );
    expect(tester.takeException(), isNull);
  });
}
