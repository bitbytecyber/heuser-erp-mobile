import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/board_bucket.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/board/board_list_page.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/find/find_page.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/find/student_profile_page.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_brief.dart';

import '../../../helpers/pump_page.dart';
import '../../teacher/presentation/teacher_harness.dart';
import '../staff_portal_fixtures.dart';

void main() {
  final rows = [
    for (final s in staffPortalMap('board_absent')['students'] as List)
      BoardStudent.fromJson(s as Map<String, dynamic>),
  ];

  Future<List<BoardBucket>> board(
    WidgetTester t, {
    Failure? failure,
    double textScale = 1,
  }) async {
    final asked = <BoardBucket>[];
    final cubit = LookupCubit<BoardBucket, List<BoardStudent>>((b) async {
      asked.add(b);
      return failure == null ? res.ok(rows) : res.fail(failure);
    });
    await pumpPage(
      t,
      BlocProvider.value(
        value: cubit,
        child: BoardListPage(
          initial: BoardBucket.absent,
          group: const BoardTally(key: 'p16', label: 'A2 Level'),
          tally: const BoardTally(strength: 700, inNow: 89, absent: 611),
          onStudent: (_) {},
        ),
      ),
      textScale: textScale,
    );
    await cubit.load(BoardBucket.absent);
    await t.pumpAndSettle();
    return asked;
  }

  testWidgets('board: who is not in; another bucket; failure; 200%', (t) async {
    final asked = await board(t);
    expect(find.text('A2 Level'), findsWidgets);
    expect(find.text('Not in today · 5 students'), findsOneWidget);
    expect(find.text('Ahmed Abbasi'), findsOneWidget);
    await t.tap(find.text('Left 0'));
    await t.pumpAndSettle();
    expect(asked, [BoardBucket.absent, BoardBucket.out]);
    expect(find.text('Left today · 5 students'), findsOneWidget);
    await board(t, failure: const Failure.timeout());
    expect(find.text("Couldn't load the list"), findsOneWidget);
    await board(t, textScale: 2);
    expectNoOverflow(t);
  });

  testWidgets('find: a search, a match opens; nothing; not allowed', (t) async {
    final hits = [
      for (final s in staffPortalMap('search')['results'] as List)
        FoundStudent.fromJson(s as Map<String, dynamic>),
    ];
    final opened = <int>[];
    final cubit = LookupCubit<String, List<FoundStudent>>(
      (q) async => res.ok(q == 'zzz' ? const [] : hits),
    );
    await pumpPage(
      t,
      BlocProvider.value(
        value: cubit,
        child: FindPage(onOpen: (s) => opened.add(s.id)),
      ),
    );
    expect(
      find.text('Search by a student’s name or student ID.'),
      findsNothing,
    );
    await t.enterText(find.byType(EditableText), 'rizvi');
    await t.pump(const Duration(milliseconds: 400));
    await t.pumpAndSettle();
    await t.tap(find.text(hits.first.fullName));
    expect(opened, [hits.first.id]);
    await t.enterText(find.byType(EditableText), 'zzz');
    await t.pump(const Duration(milliseconds: 400));
    await t.pumpAndSettle();
    expect(find.text('No student matches “zzz”.'), findsOneWidget);
    await pumpPage(
      t,
      BlocProvider.value(
        value: cubit,
        child: FindPage(onOpen: (_) {}, allowed: false),
      ),
      textScale: 2,
    );
    expect(
      find.text("Finding students isn't part of your role."),
      findsOneWidget,
    );
    expectNoOverflow(t);
  });

  testWidgets('a student: contact, guardians, standing, fees; failure; 200%', (
    t,
  ) async {
    final s = StudentBrief.fromServer(staffPortalMap('student_360')).copyWith(
      attendance: AttendanceStanding.fromJson(staffPortalMap('standing')),
    );
    await pumpRead<StudentBrief>(t, const StudentProfilePage(), value: s);
    expect(find.text('Ali Rizvi'), findsOneWidget);
    expect(find.text('No phone or email on record.'), findsOneWidget);
    expect(find.text('Faris Rizvi'), findsOneWidget);
    expect(find.text('Overall attendance'), findsOneWidget);
    expect(find.text('Discipline'), findsNothing); // not shown to this viewer
    await t.scrollUntilVisible(find.text('Outstanding'), 300);
    expect(find.text('Outstanding'), findsOneWidget);
    await pumpRead<StudentBrief>(
      t,
      const StudentProfilePage(),
      failure: const Failure.notFound(),
    );
    expect(find.text("Couldn't load the student"), findsOneWidget);
    await pumpRead<StudentBrief>(
      t,
      const StudentProfilePage(),
      value: s,
      textScale: 2,
      dark: true,
    );
    expectNoOverflow(t);
  });
}
