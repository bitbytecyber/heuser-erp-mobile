import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';
import 'package:heuser_erp_mobile/features/student/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/change_form_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/change_form_page.dart';

import '../../../helpers/pump_page.dart';
import '../presentation/today_harness.dart' show iPhone;
import '../records_fixtures.dart';

class _Repo extends Fake implements SubjectChangeRepository {
  _Repo(this.page, {this.submitResult});
  res.Result<SubjectChanges>? page;
  final res.Result<ChangeRequestRow>? submitResult;
  final withdrawn = <int>[];
  final appealed = <(int, String)>[];
  final submitted = <ChangeDraft>[];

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

  @override
  Future<res.Result<ChangeRequestRow>> submit(ChangeDraft draft) async {
    submitted.add(draft);
    return submitResult!;
  }
}

void main() {
  group('form', () {
    Future<_Repo> form(
      WidgetTester tester,
      _Repo repo, {
      double textScale = 1,
    }) async {
      iPhone(tester);
      await pumpPage(
        tester,
        BlocProvider(
          create: (_) => ChangeFormCubit(repo),
          child: ChangeFormPage(
            options: changesFixture('changes_after').options,
          ),
        ),
        textScale: textScale,
      );
      return repo;
    }

    testWidgets('send without a subject: says so', (tester) async {
      final repo = await form(tester, _Repo(null));
      await tester.tap(find.text('Send the request'));
      await tester.pumpAndSettle();
      expect(find.text('Choose what the request needs first.'), findsOneWidget);
      expect(repo.submitted, isEmpty);
    });

    testWidgets('a teacher change: subject, then section, then sent', (
      tester,
    ) async {
      final repo = await form(
        tester,
        _Repo(null, submitResult: res.ok(changeFixture('change_created'))),
      );
      await tester.tap(find.text('Change teacher'));
      await tester.pumpAndSettle();
      expect(find.text('Move to section'), findsOneWidget);
      await tester.tap(find.text('Choose…').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Chemistry (now AS CHE – Dr. Parsa Asif)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Choose…').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('AS CHE – Saqib Alauddin'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText).last, 'Thursdays.');
      await tester.tap(find.text('Send the request'));
      await tester.pumpAndSettle();
      expect(repo.submitted.single.toGroup, 17);
      expect(repo.submitted.single.reason, 'Thursdays.');
    });

    testWidgets('a drop at three subjects shows the Dean note', (tester) async {
      iPhone(tester);
      await pumpPage(
        tester,
        BlocProvider(
          create: (_) => ChangeFormCubit(_Repo(null)),
          child: ChangeFormPage(
            options: changesFixture('changes_after').options.copyWith(count: 3),
          ),
        ),
      );
      await tester.tap(find.text('Drop a subject'));
      await tester.pumpAndSettle();
      expect(find.textContaining('fewer than three subjects'), findsOneWidget);
      expect(find.text('Subject to leave'), findsOneWidget);
    });

    testWidgets('a refusal shows the server text', (tester) async {
      await form(
        tester,
        _Repo(
          null,
          submitResult: res.fail(
            const Failure.validation(
              code: 'already_open',
              message: 'There is already a request in progress.',
            ),
          ),
        ),
      );
      await tester.tap(find.text('Choose…').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Psychology'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send the request'));
      await tester.pumpAndSettle();
      expect(
        find.text('There is already a request in progress.'),
        findsOneWidget,
      );
    });

    testWidgets('lays out at 200% text', (tester) async {
      await form(tester, _Repo(null), textScale: 2);
      await tester.tap(find.text('Change a subject'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
