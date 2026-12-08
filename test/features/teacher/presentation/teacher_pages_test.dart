import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/student_lookup.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/me/teacher_me_links.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/queries/queries_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/queries/query_thread_cubit.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/queries/query_thread_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/students/student_page.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/students/student_search_bloc.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/students/students_page.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_brief.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../../student/homework_fixtures.dart';
import '../teacher_fixtures.dart';
import 'teacher_fakes.dart';
import 'teacher_harness.dart';

void main() {
  /// A question as captured on 30 Nov (the student portal's fixtures).
  HomeworkQuestion question() => HomeworkQuestion.fromJson(
    homeworkJson('question_replied')! as Map<String, dynamic>,
  );

  group('Questions', () {
    testWidgets('who asked about which homework (captured)', (t) async {
      HomeworkQuestion? opened;
      await pumpRead<QuestionPage>(
        t,
        QueriesPage(onOpen: (q) => opened = q),
        value: QuestionPage(results: [question()]),
      );
      expect(find.text('Can I hand in on Thursday?'), findsOneWidget);
      expect(
        find.text('Zainab Bukhari · Accounting: chapter review'),
        findsOneWidget,
      );
      await t.tap(find.text('Can I hand in on Thursday?'));
      expect(opened!.id, question().id);
    });

    testWidgets("the teacher's own queue (captured 1 Dec)", (t) async {
      await pumpRead<QuestionPage>(
        t,
        QueriesPage(onOpen: (_) {}),
        value: QuestionPage.fromJson(teacherMap('questions_open')),
      );
      expect(find.text('Can I hand in question 8 tomorrow?'), findsOneWidget);
      expect(find.text('Zainab Hashmi · MobileTestW'), findsOneWidget);
      expect(find.text('New'), findsOneWidget);
    });

    testWidgets('none, and a failure', (t) async {
      await pumpRead<QuestionPage>(
        t,
        QueriesPage(onOpen: (_) {}),
        value: QuestionPage.fromJson(teacherMap('questions_empty')),
      );
      expect(find.text('No questions about your homework.'), findsOneWidget);
      await pumpRead<QuestionPage>(
        t,
        QueriesPage(onOpen: (_) {}),
        failure: const Failure.server(),
      );
      expect(find.text("Couldn't load the questions"), findsOneWidget);
    });

    testWidgets('200% text', (t) async {
      await pumpRead<QuestionPage>(
        t,
        QueriesPage(onOpen: (_) {}),
        value: QuestionPage(results: [question()]),
        textScale: 2,
      );
      expectNoOverflow(t);
    });
  });

  group('A question', () {
    late MockHomeworkRepository repo;
    setUp(() => repo = MockHomeworkRepository());

    Future<void> pump(WidgetTester t, {double scale = 1}) async {
      final cubit = QueryThreadCubit(repo, 'q');
      await pumpPage(
        t,
        BlocProvider.value(value: cubit, child: const QueryThreadPage()),
        textScale: scale,
      );
      await cubit.start();
      await t.pumpAndSettle();
    }

    testWidgets('the thread, a reply (captured)', (t) async {
      final q = question();
      when(() => repo.fetchQuestion('q')).thenAnswer((_) async => res.ok(q));
      when(() => repo.reply('q', 'Yes')).thenAnswer((_) async => res.ok(q));
      await pump(t);
      expect(find.text(q.messages.first.body), findsOneWidget);
      await t.enterText(find.byType(EditableText), 'Yes');
      await t.tap(find.bySemanticsLabel('Send'));
      await t.pumpAndSettle();
      verify(() => repo.reply('q', 'Yes')).called(1);
      expect(find.text('Mark resolved'), findsOneWidget);
    });

    testWidgets('a failure', (t) async {
      when(() => repo.fetchQuestion('q'))
          .thenAnswer((_) async => res.fail(const Failure.notFound()));
      await pump(t);
      expect(find.text("Couldn't load this question"), findsOneWidget);
    });

    testWidgets('200% text', (t) async {
      when(() => repo.fetchQuestion('q'))
          .thenAnswer((_) async => res.ok(question()));
      await pump(t, scale: 2);
      expectNoOverflow(t);
    });
  });

  group('Students', () {
    late MockStudentsRepository repo;
    setUp(() => repo = MockStudentsRepository());

    Future<void> pump(
      WidgetTester t, {
      double scale = 1,
      void Function(StudentHit)? onOpen,
    }) async {
      final bloc = StudentSearchBloc(repo, userId: 1, debounce: Duration.zero)
        ..add(const StudentSearchEvent.started());
      await pumpPage(
        t,
        BlocProvider.value(
          value: bloc,
          child: StudentsPage(onOpen: onOpen ?? (_) {}),
        ),
        textScale: scale,
      );
      await t.pumpAndSettle();
    }

    testWidgets('lists and opens (captured)', (t) async {
      when(() => repo.search(any(), userId: 1))
          .thenAnswer((_) async => res.ok(fixtureHits()));
      StudentHit? opened;
      await pump(t, onOpen: (s) => opened = s);
      expect(find.text('Ali Hashmi'), findsWidgets);
      await t.tap(find.text('Ali Hashmi').first);
      expect(opened!.student, 1825);
    });

    testWidgets('a failure', (t) async {
      when(() => repo.search(any(), userId: 1))
          .thenAnswer((_) async => res.fail(const Failure.noConnection()));
      await pump(t);
      expect(find.text("Couldn't search"), findsOneWidget);
    });

    testWidgets('200% text', (t) async {
      when(() => repo.search(any(), userId: 1))
          .thenAnswer((_) async => res.ok(fixtureHits()));
      await pump(t, scale: 2);
      expectNoOverflow(t);
    });
  });

  group('A student', () {
    testWidgets('who, alerts and guardians (captured)', (t) async {
      await pumpRead<StudentBrief>(
        t,
        StudentPage(hit: fixtureHits().first),
        value: fixtureStudent(),
      );
      expect(find.text('Student ID 2026000409'), findsOneWidget);
      expect(find.text('Faris Hashmi'), findsOneWidget);
      expect(find.text('1 assignment(s) pending.'), findsOneWidget);
    });

    testWidgets('attendance from the standing (captured)', (t) async {
      await pumpRead<StudentBrief>(
        t,
        StudentPage(hit: fixtureHits().first),
        value: fixtureStudent().copyWith(attendance: fixtureStanding()),
      );
      expect(find.text('Attendance'), findsOneWidget);
      expect(find.text('Overall 96% · 252 of 261 classes'), findsOneWidget);
      expect(find.text('85% needed in every subject'), findsOneWidget);
      expect(find.text('By subject'), findsOneWidget);
    });

    testWidgets('no standing: no attendance section', (t) async {
      await pumpRead<StudentBrief>(
        t,
        StudentPage(hit: fixtureHits().first),
        value: fixtureStudent(),
      );
      expect(find.text('Attendance'), findsNothing);
    });

    testWidgets('a failure', (t) async {
      await pumpRead<StudentBrief>(
        t,
        const StudentPage(),
        failure: const Failure.forbidden(),
      );
      expect(find.text("Couldn't load this student"), findsOneWidget);
    });

    testWidgets('200% text', (t) async {
      await pumpRead<StudentBrief>(
        t,
        StudentPage(hit: fixtureHits().first),
        value: fixtureStudent().copyWith(attendance: fixtureStanding()),
        textScale: 2,
      );
      expectNoOverflow(t);
    });
  });

  testWidgets('Me: teaching and help rows; no helpdesk while off', (t) async {
    var students = 0;
    await pumpPage(
      t,
      TeacherMeLinks(
        onStudents: () => students++,
        onNotices: () {},
        onNotifications: () {},
        onSecurity: () {},
      ),
      textScale: 2,
    );
    expect(find.text('Portal help'), findsNothing);
    await t.tap(find.text('Find a student'));
    expect(students, 1);
    expectNoOverflow(t);
  });
}
