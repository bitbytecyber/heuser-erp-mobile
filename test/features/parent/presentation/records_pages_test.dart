import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_extras.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_meeting.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_overview.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_records.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_step.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/academics/exams_page.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/academics/homework_page.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/college/child_page.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/records/appeals_page.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/records/changes_page.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/records/meetings_page.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/records/steps_page.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_cubit.dart';
import 'package:heuser_erp_mobile/shared/notices/data/notice.dart';
import 'package:heuser_erp_mobile/shared/notices/presentation/notices_page.dart';
import 'package:mocktail/mocktail.dart';

import '../parent_fixtures.dart';
import 'parent_harness.dart';

void main() {
  group('Meetings', () {
    testWidgets('coming up with the rule and when (captured)', (t) async {
      await pumpWardPage<WardMeetings>(
        t,
        const MeetingsPage(),
        read: ok(meetingsFixture()),
      );
      expect(find.text('Meetings'), findsWidgets);
      expect(find.text('Coming up'), findsOneWidget);
      expect(
        find.text('Parent meeting with the Head of Academics'),
        findsOneWidget,
      );
      expect(find.text('Scheduled'), findsOneWidget);
      expect(find.text('§5.6'), findsOneWidget);
    });

    testWidgets('none this year', (t) async {
      await pumpWardPage<WardMeetings>(
        t,
        const MeetingsPage(),
        read: ok(WardMeetings.fromJson(parentJson('meetings_empty'))),
      );
      expect(
        find.text('No meetings with the family this year.'),
        findsOneWidget,
      );
    });

    testWidgets('a failure offers a retry', (t) async {
      await pumpWardPage<WardMeetings>(
        t,
        const MeetingsPage(),
        read: fail(offline),
      );
      expect(find.text("Couldn't load meetings"), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('a closed Ward says so and re-reads the Wards', (t) async {
      final wards = wardCubit();
      await pumpWardPage<WardMeetings>(
        t,
        const MeetingsPage(),
        read: fail(closed),
        wards: wards,
      );
      expect(find.text('These records have closed'), findsOneWidget);
      await t.tap(find.text('Try again'));
      verify(wards.refresh).called(1);
    });

    testWidgets('200% text', (t) async {
      await pumpWardPage<WardMeetings>(
        t,
        const MeetingsPage(),
        read: ok(meetingsFixture()),
        textScale: 2,
      );
      expect(t.takeException(), isNull);
    });
  });

  group('Steps', () {
    testWidgets('every parent-level step (captured) and a failure', (t) async {
      await pumpWardPage<WardSteps>(
        t,
        const StepsPage(),
        read: ok(WardSteps.fromJson(parentJson('steps'))),
      );
      expect(find.textContaining('Below 95%'), findsWidgets);
      expect(
        find.text('Early warning email to the student and parents.'),
        findsWidgets,
      );
      await pumpWardPage<WardSteps>(t, const StepsPage(), read: fail(offline));
      expect(find.text("Couldn't load the steps"), findsOneWidget);
    });

    testWidgets('200% text', (t) async {
      await pumpWardPage<WardSteps>(
        t,
        const StepsPage(),
        read: ok(WardSteps.fromJson(parentJson('steps'))),
        textScale: 2,
      );
      expect(t.takeException(), isNull);
    });
  });

  group('Appeals (read-only)', () {
    testWidgets('status and to whom, no appeal button (captured)', (t) async {
      await pumpWardPage<WardAppeals>(
        t,
        const ParentAppealsPage(),
        read: ok(appealsFixture()),
      );
      expect(find.text('Filed out of time: not heard'), findsOneWidget);
      expect(find.textContaining('to the Dean'), findsOneWidget);
      expect(find.text('Appeal this'), findsNothing);
    });

    testWidgets('failure and 200% text', (t) async {
      await pumpWardPage<WardAppeals>(
        t,
        const ParentAppealsPage(),
        read: fail(offline),
      );
      expect(find.text("Couldn't load appeals"), findsOneWidget);
      await pumpWardPage<WardAppeals>(
        t,
        const ParentAppealsPage(),
        read: ok(appealsFixture()),
        textScale: 2,
      );
      expect(t.takeException(), isNull);
    });
  });

  group('Subject changes (read-only)', () {
    testWidgets('outcome with its rule (captured)', (t) async {
      await pumpWardPage<WardSubjectChanges>(
        t,
        const ParentChangesPage(),
        read: ok(changesFixture()),
      );
      expect(find.text('Drop Business Studies'), findsOneWidget);
      expect(find.text('Refused'), findsOneWidget);
      expect(find.text('§21.3'), findsOneWidget);
      expect(find.text('Withdraw'), findsNothing);
    });

    testWidgets('failure and 200% text', (t) async {
      await pumpWardPage<WardSubjectChanges>(
        t,
        const ParentChangesPage(),
        read: fail(offline),
      );
      expect(find.text("Couldn't load subject changes"), findsOneWidget);
      await pumpWardPage<WardSubjectChanges>(
        t,
        const ParentChangesPage(),
        read: ok(changesFixture()),
        textScale: 2,
      );
      expect(t.takeException(), isNull);
    });
  });

  group('Homework', () {
    testWidgets('still to hand in, then handed in (captured)', (t) async {
      await pumpWardPage<WardHomework>(
        t,
        ParentHomeworkPage(clock: () => DateTime(2026, 12, 1, 20)),
        read: ok(homeworkFixture()),
      );
      expect(find.text('Still to hand in'), findsOneWidget);
      expect(find.text('Chemistry: chapter review'), findsWidgets);
    });

    testWidgets('failure and 200% text', (t) async {
      await pumpWardPage<WardHomework>(
        t,
        const ParentHomeworkPage(),
        read: fail(offline),
      );
      expect(find.text("Couldn't load homework"), findsOneWidget);
      await pumpWardPage<WardHomework>(
        t,
        ParentHomeworkPage(clock: () => DateTime(2026, 12, 1, 20)),
        read: ok(homeworkFixture()),
        textScale: 2,
      );
      expect(t.takeException(), isNull);
    });
  });

  group('Exam timetable', () {
    testWidgets('none published yet (captured), failure, 200%', (t) async {
      await pumpWardPage<WardExams>(
        t,
        const ParentExamsPage(),
        read: ok(WardExams.fromJson(parentJson('exams_empty'))),
      );
      expect(find.text('No exam timetable published yet.'), findsOneWidget);
      await pumpWardPage<WardExams>(
        t,
        const ParentExamsPage(),
        read: fail(offline),
      );
      expect(find.text("Couldn't load the exam timetable"), findsOneWidget);
      await pumpWardPage<WardExams>(
        t,
        const ParentExamsPage(),
        read: ok(WardExams.fromJson(parentJson('exams_empty'))),
        textScale: 2,
      );
      expect(t.takeException(), isNull);
    });
  });

  group('Notice board', () {
    testWidgets('no notices (captured), failure, 200%', (t) async {
      final page = NoticePage.fromJson(
        parentJson('notices_empty')['data'] as Map<String, dynamic>,
      );
      await pumpWardPage<NoticePage>(t, const NoticesPage(), read: ok(page));
      expect(find.text('No notices.'), findsOneWidget);
      await pumpWardPage<NoticePage>(
        t,
        const NoticesPage(),
        read: fail(offline),
      );
      expect(find.text("Couldn't load the notice board"), findsOneWidget);
      await pumpWardPage<NoticePage>(
        t,
        const NoticesPage(),
        read: ok(page),
        textScale: 2,
      );
      expect(t.takeException(), isNull);
    });
  });

  group('About the Ward', () {
    testWidgets('subjects and their groups (captured)', (t) async {
      await pumpWardPage<WardOverview>(
        t,
        ChildPage(ward: zain()),
        read: ok(overviewFixture()),
      );
      expect(find.text('About Zain'), findsWidgets);
      expect(find.text('Economics'), findsOneWidget);
      expect(find.text('AS PHY – Syed Faizan Pasha'), findsOneWidget);
    });

    testWidgets('a Ward who left shows the read-only notice; failure; 200%', (
      t,
    ) async {
      await pumpWardPage<WardOverview>(
        t,
        ChildPage(ward: zainLeft()),
        read: ok(overviewFixture()),
        wards: wardCubit(selected: zainLeft(), wards: [zainLeft()]),
      );
      expect(find.text('Zain has left the college'), findsOneWidget);
      await pumpWardPage<WardOverview>(
        t,
        ChildPage(ward: zain()),
        read: fail(offline),
      );
      expect(find.text("Couldn't load Zain's details"), findsOneWidget);
      await pumpWardPage<WardOverview>(
        t,
        ChildPage(ward: zain()),
        read: ok(overviewFixture()),
        textScale: 2,
      );
      expect(t.takeException(), isNull);
    });
  });

  test('the harness Ward cubit is a WardCubit', () {
    expect(wardCubit(), isA<WardCubit>());
  });
}
