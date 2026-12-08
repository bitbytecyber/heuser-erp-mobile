import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_appeals.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/appeal_reminder_card.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/appeals_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/profile_edit_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/profile_edit_page.dart';

import '../../../helpers/pump_page.dart';
import '../records_fixtures.dart';
import 'today_harness.dart' show iPhone;

class _Overview extends Fake implements OverviewRepository {
  _Overview(this.answer);
  final res.Result<ProfileContact> answer;
  Map<String, dynamic>? sent;
  @override
  Future<res.Result<ProfileContact>> updateProfile(
    Map<String, dynamic> body, {
    required int userId,
  }) async {
    sent = body;
    return answer;
  }
}

class _Appeals extends Fake implements AppealsRepository {
  _Appeals(this.page);
  final StudentAppeals page;
  @override
  Future<StudentAppeals?> cached({required int userId}) async => null;
  @override
  Future<res.Result<StudentAppeals>> fetch({required int userId}) async =>
      res.ok(page);
}

class _Student extends Fake implements StudentRepository;

void main() {
  group('Your details', () {
    Future<_Overview> pump(
      WidgetTester t,
      res.Result<ProfileContact> answer, {
      double scale = 1,
    }) async {
      iPhone(t);
      final repo = _Overview(answer);
      await pumpPage(
        t,
        BlocProvider(
          create: (_) =>
              ProfileEditCubit(repo, userId: 1, contact: contactFixture()),
          child: const ProfileEditPage(email: 'student.2026000010@heuser.test'),
        ),
        textScale: scale,
      );
      return repo;
    }

    Finder field(String text) => find.byWidgetPredicate(
      (w) => w is EditableText && w.controller.text == text,
    );

    testWidgets('prefilled the local way; a short mobile is refused', (
      t,
    ) async {
      final repo = await pump(t, res.ok(contactFixture()));
      expect(field('0321 4567890'), findsOneWidget);
      expect(field('Zainab Bukhari'), findsOneWidget);
      await t.enterText(field('0321 4567890'), '0321 45');
      await t.tap(find.text('Save changes'));
      await t.pumpAndSettle();
      expect(
        find.text('Enter the full mobile number (03XX XXXXXXX).'),
        findsOneWidget,
      );
      expect(repo.sent, isNull);
    });

    testWidgets("the server's refusal shows on its field", (t) async {
      final repo = await pump(
        t,
        res.fail(
          const Failure.validation(
            code: 'invalid',
            fieldErrors: {'person.full_name': 'Too long.'},
          ),
        ),
      );
      await t.tap(find.text('Save changes'));
      await t.pumpAndSettle();
      expect(repo.sent!['person'], containsPair('cell_no', '+923214567890'));
      expect(find.text('Too long.'), findsOneWidget);
    });

    testWidgets('2x text: nothing overflows', (t) async {
      await pump(t, res.ok(contactFixture()), scale: 2);
      expect(t.takeException(), isNull);
    });
  });

  group('Appeal reminder on Today', () {
    Future<void> pump(WidgetTester t, StudentAppeals page, VoidCallback on) {
      iPhone(t);
      return pumpPage(
        t,
        BlocProvider(
          create: (_) =>
              AppealsBloc(_Appeals(page), _Student(), userId: 1)
                ..add(const AppealsEvent.started()),
          child: AppealReminderCard(onAppeals: on),
        ),
      );
    }

    testWidgets('names the soonest decision and opens Appeals', (t) async {
      var opened = 0;
      await pump(t, appealsFixture('appeals_appealable'), () => opened++);
      expect(
        find.text('You can still appeal until Friday 4 December'),
        findsOneWidget,
      );
      expect(find.textContaining('Formal flag in Chemistry'), findsOneWidget);
      await t.tap(find.text('Open Appeals'));
      expect(opened, 1);
    });

    testWidgets('nothing in time: nothing shown', (t) async {
      await pump(t, const StudentAppeals(), () {});
      expect(find.text('Open Appeals'), findsNothing);
    });
  });
}
