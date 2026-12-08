import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/changes_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/changes_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';

import '../../../helpers/pump_page.dart';
import '../presentation/today_harness.dart' show iPhone;
import '../records_fixtures.dart';

class _Repo extends Fake implements SubjectChangeRepository {
  _Repo(this.page);
  res.Result<SubjectChanges>? page;
  final withdrawn = <int>[];
  final appealed = <(int, String)>[];

  @override
  Future<SubjectChanges?> cached({required int userId}) async => null;

  @override
  Future<res.Result<SubjectChanges>> fetch({required int userId}) =>
      page == null
      ? Completer<res.Result<SubjectChanges>>().future
      : Future.value(page);

  @override
  Future<res.Result<ChangeRequestRow>> withdraw(int id) async {
    withdrawn.add(id);
    return res.ok(changeFixture('change_withdrawn'));
  }

  @override
  Future<res.Result<ChangeRequestRow>> appeal(int id, String text) async {
    appealed.add((id, text));
    return res.ok(changesFixture('changes_refused').requests.first);
  }
}

class _Student extends Fake implements StudentRepository {
  @override
  Future<res.Result<StudentHome>> fetchHome({required int userId}) async =>
      res.ok(
        StudentHome.fromJson(
          recordsJson('home_suspended')! as Map<String, dynamic>,
        ),
      );
}

void main() {
  final asked = <ChangeOptions>[];

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text(text).first);
    await tester.pumpAndSettle();
  }

  Future<_Repo> pump(
    WidgetTester tester,
    _Repo repo, {
    double textScale = 1,
    bool dark = false,
  }) async {
    asked.clear();
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            ChangesBloc(repo, _Student(), userId: 1)
              ..add(const ChangesEvent.started()),
        child: ChangesPage(
          onNew: (o) async {
            asked.add(o);
            return changeFixture('change_created');
          },
        ),
      ),
      textScale: textScale,
      dark: dark,
    );
    return repo;
  }

  testWidgets('the window, a request in progress, the requests', (
    tester,
  ) async {
    await pump(tester, _Repo(res.ok(changesFixture())));
    expect(find.textContaining('Decisions on Tue 8 Dec'), findsOneWidget);
    expect(find.text('Make a request'), findsNothing);
    expect(
      find.textContaining('You have a request in progress'),
      findsOneWidget,
    );
    expect(
      find.text('With Academics — decision on 08 December'),
      findsOneWidget,
    );
    expect(find.text('Add Psychology'), findsOneWidget);
    expect(find.text('Withdraw'), findsOneWidget);
  });

  testWidgets('withdraw asks first, then withdraws', (tester) async {
    final repo = await pump(tester, _Repo(res.ok(changesFixture())));
    await tapText(tester, 'Withdraw');
    expect(find.text('Withdraw this request?'), findsOneWidget);
    await tester.tap(find.text('Withdraw').last);
    await tester.pumpAndSettle();
    expect(repo.withdrawn, [31]);
    expect(find.text('Withdrawn.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('nothing in progress: Make a request opens the form', (
    tester,
  ) async {
    // As after withdrawing: the window open, nothing in progress.
    final after = changesFixture('changes_after');
    await pump(
      tester,
      _Repo(
        res.ok(
          after.copyWith(options: after.options.copyWith(openRequest: null)),
        ),
      ),
    );
    await tapText(tester, 'Make a request');
    expect(asked.single.held, hasLength(4));
    expect(find.text('Sent. Counselling will ask to see you.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('issued: the decision with its rule; appeal a refusal', (
    tester,
  ) async {
    final repo = await pump(
      tester,
      _Repo(res.ok(changesFixture('changes_refused'))),
    );
    expect(find.text('Decision issued: refused'), findsOneWidget);
    expect(
      find.text('Issued under §21.2. You stay on your current timetable.'),
      findsOneWidget,
    );
    expect(find.textContaining('The window has closed'), findsOneWidget);
    await tapText(tester, 'Appeal to the Dean');
    await tester.enterText(find.byType(EditableText), 'Reconsider.');
    await tester.tap(find.text('Appeal to the Dean').last);
    await tester.pumpAndSettle();
    expect(repo.appealed.single.$2, 'Reconsider.');
    expect(find.text('Appeal filed with the Dean.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('approved: from when, in which section, under which rule', (
    tester,
  ) async {
    await pump(tester, _Repo(res.ok(changesFixture('changes_approved'))));
    expect(find.textContaining('in A2 PHY – Hasnain Iftikhar'), findsOneWidget);
    expect(find.text('Approved'), findsOneWidget);
  });

  testWidgets('an appeal dismissed', (tester) async {
    await pump(tester, _Repo(res.ok(changesFixture('changes_appealed'))));
    expect(find.textContaining('Dismissed'), findsOneWidget);
    expect(find.text('Appeal to the Dean'), findsNothing);
  });

  testWidgets('restricted', (tester) async {
    await pump(tester, _Repo(res.fail(const Failure.forbidden())));
    expect(find.text('You are suspended'), findsOneWidget);
  });

  testWidgets('a failed first load', (tester) async {
    await pump(tester, _Repo(res.fail(const Failure.noConnection())));
    expect(find.text("Couldn't load your requests"), findsOneWidget);
  });

  testWidgets('no cache: the skeleton', (tester) async {
    await pump(tester, _Repo(null));
    expect(find.text('With Academics'), findsOneWidget);
  });

  testWidgets('200% text, dark', (tester) async {
    await pump(
      tester,
      _Repo(res.ok(changesFixture())),
      textScale: 2,
      dark: true,
    );
    expect(tester.takeException(), isNull);
  });
}
