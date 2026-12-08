import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/staff_application.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/application_actions_cubit.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/application_page.dart';
import 'package:mocktail/mocktail.dart';

import '../../teacher/presentation/teacher_harness.dart';
import '../admissions_fixtures.dart';

void main() {
  final app109 = StaffApplication.fromJson(admissionsMap('detail_109'));
  final app110 = StaffApplication.fromJson(admissionsMap('detail_110'));
  late MockAdmissionsRepository repo;
  setUp(() => repo = MockAdmissionsRepository());

  void tall(WidgetTester t) {
    t.view
      ..physicalSize = const Size(1206, 6000)
      ..devicePixelRatio = 3;
    addTearDown(t.view.reset);
  }

  group('one application', () {
    Future<void> pumpApp(
      WidgetTester t,
      StaffApplication? app, {
      bool canMove = true,
      bool canDecide = true,
      String? reason,
      double textScale = 1,
      bool dark = false,
    }) async {
      tall(t);
      await pumpRead<StaffApplication>(
        t,
        OfficeApplicationPage(
          name: app?.fullName ?? 'Someone',
          canMoveInterview: canMove,
          canDecide: canDecide,
          rejectionReason: reason,
        ),
        value: app,
        failure: app == null ? const Failure.notFound() : null,
        extra: [
          BlocProvider<ApplicationActionsCubit>(
            create: (_) => ApplicationActionsCubit(repo),
          ),
        ],
        textScale: textScale,
        dark: dark,
      );
    }

    testWidgets('the interview: asks first, then marks a no-show', (t) async {
      when(() => repo.setInterviewState(13, 'no_show'))
          .thenAnswer((_) async => ok(null));
      await pumpApp(t, app109);
      expect(find.text('Booked'), findsOneWidget);
      expect(find.text('Asma Abbas'), findsOneWidget);
      expect(find.text('Test Guardian · 03000000000'), findsOneWidget);
      expect(find.text('No documents uploaded yet.'), findsOneWidget);
      await t.tap(find.text('Mark as no-show'));
      await t.pumpAndSettle();
      expect(find.text("Test Interviewee didn't come?"), findsOneWidget);
      await t.tap(find.text('Mark as no-show').last);
      await t.pumpAndSettle();
      verify(() => repo.setInterviewState(13, 'no_show')).called(1);
      await t.pump(const Duration(seconds: 4));
    });

    testWidgets(
      'without booking rights there are no marks; a refused mark is shown',
      (t) async {
        await pumpApp(t, app109, canMove: false);
        expect(find.text('Mark as attended'), findsNothing);
        when(() => repo.setInterviewState(13, 'held')).thenAnswer(
          (_) async => fail(
            const Failure.validation(
              code: 'locked',
              message: 'This interview is completed.',
            ),
          ),
        );
        await pumpApp(t, app109);
        await t.tap(find.text('Mark as attended'));
        await t.pumpAndSettle();
        await t.tap(find.text('Mark as attended').last);
        await t.pumpAndSettle();
        expect(find.text('This interview is completed.'), findsOneWidget);
        await t.pump(const Duration(seconds: 4));
      },
    );

    testWidgets(
      'a proposed rejection: the reason and both answers; overturn with a note',
      (t) async {
        final pending = app110.copyWith(rejectionPending: true);
        when(
          () => repo.decideRejection(
            110,
            confirm: false,
            note: 'Grades are fine',
          ),
        ).thenAnswer((_) async => ok(app110.copyWith(rejectionPending: false)));
        await pumpApp(
          t,
          pending,
          reason: 'Grades below the entry requirement.',
        );
        expect(
          find.text(
            "The Admission Manager's reason: Grades below the entry requirement.",
          ),
          findsOneWidget,
        );
        expect(find.text('Confirm the rejection'), findsOneWidget);
        await t.tap(find.text('Overturn it'));
        await t.pumpAndSettle();
        expect(
          find.text('Overturn the rejection for Test Proposed?'),
          findsOneWidget,
        );
        await t.enterText(find.byType(EditableText), 'Grades are fine');
        await t.tap(find.text('Overturn it').last);
        await t.pumpAndSettle();
        verify(
          () => repo.decideRejection(
            110,
            confirm: false,
            note: 'Grades are fine',
          ),
        ).called(1);
        expect(find.text('Rejection proposed'), findsNothing);
        await t.pump(const Duration(seconds: 4));
        await pumpApp(t, pending, canDecide: false);
        expect(find.text('Confirm the rejection'), findsNothing);
        expect(
          find.text(
            'The Head of Admissions or the Head of Academics decides this.',
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'documents, offers and payments; a failure; 200% text in dark',
      (t) async {
        final full = app109.copyWith(
          documents: const [
            ApplicationDocumentRow(
              id: 1,
              name: 'O Level result',
              state: 'approved',
            ),
            ApplicationDocumentRow(
              id: 2,
              name: 'CNIC',
              state: 'rejected',
              reason: 'Blurred',
            ),
          ],
          offers: const [
            StaffOffer(
              id: 1,
              stateLabel: 'Sent to parents',
              deadline: '2026-12-20',
              instalments: [
                OfferInstalment(id: 1, amount: '50000.00', paid: true),
                OfferInstalment(
                  id: 2,
                  sequence: 2,
                  amount: '30000.00',
                  remaining: '30000.00',
                  dueDate: '2027-01-10',
                ),
              ],
            ),
          ],
        );
        await pumpApp(t, full, textScale: 2, dark: true);
        expect(
          find.text('1 approved · 1 missing or sent back'),
          findsOneWidget,
        );
        expect(find.text('Blurred'), findsOneWidget);
        expect(find.text('50000.00 paid'), findsOneWidget);
        expect(find.text('30000.00 due 10 Jan 2027'), findsOneWidget);
        expectNoOverflow(t);
        await pumpApp(t, null);
        expect(find.text("Couldn't load this application"), findsOneWidget);
      },
    );
  });
}
