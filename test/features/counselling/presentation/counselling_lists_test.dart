import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/lists/freezes_page.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/lists/my_sessions_page.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/lists/recommendations_page.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/lists/shared_notes_page.dart';

import '../../teacher/presentation/teacher_harness.dart';
import '../counselling_fixtures.dart';

void main() {
  group('MySessionsPage', () {
    testWidgets('proposed ones first, then the rest (captured)', (t) async {
      CounsellingSession? opened;
      await pumpRead<SessionList>(
        t,
        MySessionsPage(onOpen: (s) => opened = s),
        value: fixtureSessions('sessions_mine'),
      );
      expect(find.text('Coming up'), findsOneWidget);
      expect(find.text('Proposed'), findsNWidgets(2));
      await t.tap(find.text('Fahad Rizvi'));
      expect(opened!.isProposed, isTrue);
    });

    testWidgets('failure; 200% text', (t) async {
      await pumpRead<SessionList>(
        t,
        MySessionsPage(onOpen: (_) {}),
        failure: const Failure.noConnection(),
      );
      expect(find.text("Couldn't load the sessions"), findsOneWidget);
      await pumpRead<SessionList>(
        t,
        MySessionsPage(onOpen: (_) {}),
        value: fixtureSessions('sessions_mine'),
        textScale: 2,
      );
      expectNoOverflow(t);
    });
  });

  group('FreezesPage', () {
    FreezeBoard board() => (
      inForce: fixtureFreezes(),
      lifted: FreezeList.fromJson(counsellingMap('freezes_lifted')),
    );

    testWidgets('in force with the internal reason, then lifted', (t) async {
      PortalFreeze? opened;
      await pumpRead<FreezeBoard>(
        t,
        FreezesPage(onOpen: (f) => opened = f),
        value: board(),
      );
      expect(find.text('Dua Baig'), findsOneWidget);
      expect(find.textContaining('Ignored two calls'), findsOneWidget);
      expect(find.text('Lifted'), findsOneWidget);
      await t.tap(find.text('Dua Baig'));
      expect(opened!.student, 1498);
    });

    testWidgets('failure; 200% text', (t) async {
      await pumpRead<FreezeBoard>(
        t,
        FreezesPage(onOpen: (_) {}),
        failure: const Failure.forbidden(),
      );
      expect(find.text("Couldn't load the freezes"), findsOneWidget);
      await pumpRead<FreezeBoard>(
        t,
        FreezesPage(onOpen: (_) {}),
        value: board(),
        textScale: 2,
      );
      expectNoOverflow(t);
    });
  });

  group('RecommendationsPage', () {
    RecommendationBoard board({bool decide = false}) => (
      open: fixtureRecs().copyWith(canDecide: decide),
      decided: RecommendationList.fromJson(counsellingMap('recs_closed')),
    );

    testWidgets(
      'a counsellor reads; the Head of Academics declines with a reason',
      (t) async {
        await pumpRead<RecommendationBoard>(
          t,
          RecommendationsPage(onDecline: (_, _) async {}),
          value: board(),
        );
        expect(find.text('Anaya Kazmi'), findsOneWidget);
        expect(find.text('Open'), findsOneWidget);
        (Recommendation, String)? declined;
        await pumpRead<RecommendationBoard>(
          t,
          RecommendationsPage(onDecline: (r, n) async => declined = (r, n)),
          value: board(decide: true),
        );
        await t.tap(find.text('Anaya Kazmi'));
        await t.pumpAndSettle();
        await t.enterText(find.byType(EditableText).last, 'Not yet');
        await t.tap(find.text('Decline').last);
        await t.pumpAndSettle();
        expect(declined!.$2, 'Not yet');
      },
    );

    testWidgets('failure; 200% text', (t) async {
      await pumpRead<RecommendationBoard>(
        t,
        RecommendationsPage(onDecline: (_, _) async {}),
        failure: const Failure.noConnection(),
      );
      expect(find.text("Couldn't load the recommendations"), findsOneWidget);
      await pumpRead<RecommendationBoard>(
        t,
        RecommendationsPage(onDecline: (_, _) async {}),
        value: board(),
        textScale: 2,
      );
      expectNoOverflow(t);
    });
  });

  group('SharedNotesPage', () {
    testWidgets('nothing shared (captured); a shared note shows both notes', (
      t,
    ) async {
      await pumpRead<SharedNotes>(
        t,
        const SharedNotesPage(),
        value: SharedNotes.fromJson(counsellingMap('shared')),
      );
      expect(find.text('Nothing has been shared with you.'), findsOneWidget);
      await pumpRead<SharedNotes>(
        t,
        const SharedNotesPage(),
        value: const SharedNotes(
          sessions: [
            SharedNote(
              id: 58,
              studentName: 'Faris Lodhi',
              privateNote: 'Wants medicine',
              studentNote: 'List three',
            ),
          ],
        ),
      );
      expect(find.text('Wants medicine'), findsOneWidget);
      expect(find.text('List three'), findsOneWidget);
    });

    testWidgets('failure; 200% text', (t) async {
      await pumpRead<SharedNotes>(
        t,
        const SharedNotesPage(),
        failure: const Failure.noConnection(),
      );
      expect(find.text("Couldn't load the shared notes"), findsOneWidget);
      await pumpRead<SharedNotes>(
        t,
        const SharedNotesPage(),
        value: const SharedNotes(),
        textScale: 2,
      );
      expectNoOverflow(t);
    });
  });
}
