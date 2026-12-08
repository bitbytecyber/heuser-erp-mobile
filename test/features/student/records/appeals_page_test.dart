import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_appeals.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/appeals_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/appeals_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';

import '../../../helpers/pump_page.dart';
import '../presentation/today_harness.dart' show iPhone;
import '../records_fixtures.dart';
import '../student_fixtures.dart';

class _Repo extends Fake implements AppealsRepository {
  _Repo(this.page, {this.fileResult});
  final res.Result<StudentAppeals>? page;
  final res.Result<AppealRow>? fileResult;
  final filed = <(String, int, String)>[];

  @override
  Future<StudentAppeals?> cached({required int userId}) async => null;

  @override
  Future<res.Result<StudentAppeals>> fetch({required int userId}) =>
      page == null
      ? Completer<res.Result<StudentAppeals>>().future
      : Future.value(page);

  @override
  Future<res.Result<AppealRow>> file({
    required String kind,
    required int id,
    required String grounds,
  }) async {
    filed.add((kind, id, grounds));
    return fileResult!;
  }
}

class _Student extends Fake implements StudentRepository {
  @override
  Future<res.Result<StudentHome>> fetchHome({required int userId}) async =>
      res.ok(homeFixture('home_restricted'));
}

void main() {
  var overview = 0;

  Future<_Repo> pump(
    WidgetTester tester,
    _Repo repo, {
    double textScale = 1,
    bool dark = false,
  }) async {
    overview = 0;
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            AppealsBloc(repo, _Student(), userId: 1)
              ..add(const AppealsEvent.started()),
        child: AppealsPage(onOverview: () => overview++),
      ),
      textScale: textScale,
      dark: dark,
    );
    return repo;
  }

  testWidgets('what can be appealed, by when; the appeals with outcomes', (
    tester,
  ) async {
    await pump(tester, _Repo(res.ok(appealsFixture())));
    expect(
      find.text('Formal flag in Media Studies: below 85%, raised 26 Nov 2026'),
      findsOneWidget,
    );
    expect(find.text('To the Dean by Tue 1 Dec'), findsOneWidget);
    expect(find.text('Being decided'), findsOneWidget);
    expect(
      find.text('Filed 26 Nov 2026, received by the academic office'),
      findsOneWidget,
    );
    expect(find.text('Decision by Thu 3 Dec'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Allowed'), 300);
    expect(
      find.text('The outcome has been emailed to you and your parents.'),
      findsOneWidget,
    );
  });

  testWidgets('appeal: grounds required, then filed and moved', (tester) async {
    final repo = await pump(
      tester,
      _Repo(res.ok(appealsFixture()), fileResult: res.ok(appealFixture())),
    );
    await tester.tap(find.text('Appeal this'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('File the appeal'));
    await tester.pumpAndSettle();
    expect(
      find.text('Write the appeal: what is appealed and why.'),
      findsOneWidget,
    );
    await tester.enterText(find.byType(EditableText), 'At the final.');
    await tester.tap(find.text('File the appeal'));
    await tester.pumpAndSettle();
    expect(repo.filed, [('flag', 827, 'At the final.')]);
    expect(find.text('Filed. The Dean decides by 7 Dec.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a refusal is toasted with the server text', (tester) async {
    await pump(
      tester,
      _Repo(
        res.ok(appealsFixture()),
        fileResult: res.fail(
          const Failure.validation(
            code: 'already_appealed',
            message: 'An appeal against this decision is already on file.',
          ),
        ),
      ),
    );
    await tester.tap(find.text('Appeal this'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText), 'Again.');
    await tester.tap(find.text('File the appeal'));
    await tester.pumpAndSettle();
    expect(
      find.text('An appeal against this decision is already on file.'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('suspended: the suspension itself is appealable', (tester) async {
    await pump(tester, _Repo(res.ok(appealsFixture('appeals_suspended'))));
    expect(find.textContaining('Suspension from 30 Nov 2026'), findsOneWidget);
  });

  testWidgets('another Restriction closes it, with the overview', (
    tester,
  ) async {
    await pump(tester, _Repo(res.fail(const Failure.forbidden())));
    expect(find.text("You've been called to an office"), findsOneWidget);
    await tester.tap(find.text('Your overview'));
    expect(overview, 1);
  });

  testWidgets('a failed first load: message and retry', (tester) async {
    await pump(tester, _Repo(res.fail(const Failure.noConnection())));
    expect(find.text("Couldn't load your appeals"), findsOneWidget);
  });

  testWidgets('no cache: the skeleton', (tester) async {
    await pump(tester, _Repo(null));
    expect(find.text('Probation in Subject from 1 Jan 2026'), findsOneWidget);
  });

  testWidgets('lays out at 200% text, dark', (tester) async {
    await pump(
      tester,
      _Repo(res.ok(appealsFixture('appeals_suspended'))),
      textScale: 2,
      dark: true,
    );
    expect(tester.takeException(), isNull);
  });
}
