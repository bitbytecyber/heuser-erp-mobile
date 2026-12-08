import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/ask_question_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/ask_question_page.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/question_thread_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/question_thread_page.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

import '../../../../helpers/pump_page.dart';
import '../today_harness.dart' show iPhone;
import 'homework_harness.dart';

void main() {
  Future<FakeHomeworkRepo> thread(
    WidgetTester tester,
    String id, {
    Failure? failure,
    double textScale = 1,
    bool dark = false,
  }) async {
    iPhone(tester);
    final repo = FakeHomeworkRepo(failure: failure);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            QuestionThreadBloc(repo, id)
              ..add(const QuestionThreadEvent.started()),
        child: const QuestionThreadPage(subject: 'Loading subject'),
      ),
      textScale: textScale,
      dark: dark,
    );
    return repo;
  }

  testWidgets("a classmate's question: the answer, follow, no reply box", (
    tester,
  ) async {
    await thread(tester, 'peer');
    expect(find.textContaining('A student'), findsOneWidget);
    expect(
      find.text('Yes, do part (b) too. Part (c) is optional.'),
      findsOneWidget,
    );
    expect(find.text('Reply to your teacher'), findsNothing);
    await tester.tap(find.text('I have the same question'));
    await tester.pumpAndSettle();
    expect(find.text('You have the same question'), findsOneWidget);
    expect(find.text('1 student has the same question'), findsOneWidget);
  });

  testWidgets('their own: reply and resolve', (tester) async {
    final repo = await thread(tester, 'mine');
    expect(find.text('This is resolved'), findsOneWidget);
    await tester.enterText(find.byType(EditableText), 'Thanks!');
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Send'));
    await tester.pumpAndSettle();
    expect(repo.replies, ['Thanks!']);
    await tester.tap(find.text('This is resolved'));
    await tester.pumpAndSettle();
    expect(find.text("I'm still stuck: reopen"), findsOneWidget);
    await tester.pump(const Duration(seconds: 5)); // the toast leaves
  });

  testWidgets('a thread that will not load offers a retry', (tester) async {
    await thread(tester, 'mine', failure: const Failure.noConnection());
    expect(find.text("Couldn't load this question."), findsOneWidget);
  });

  testWidgets('threads at 200% text in dark do not overflow', (tester) async {
    await thread(tester, 'mine', textScale: 2, dark: true);
    expect(tester.takeException(), isNull);
    await thread(tester, 'peer', textScale: 2);
    expect(tester.takeException(), isNull);
  });

  Future<List<Object?>> ask(WidgetTester tester, {double textScale = 1}) async {
    iPhone(tester);
    final popped = <Object?>[];
    await pumpPage(
      tester,
      Navigator(
        onGenerateRoute: (_) => PageRouteBuilder<void>(
          pageBuilder: (context, _, _) => Builder(
            builder: (context) => HButton.filled(
              label: 'open',
              onPressed: () async => popped.add(
                await Navigator.of(context).push<HomeworkQuestion>(
                  PageRouteBuilder(
                    pageBuilder: (_, _, _) => BlocProvider(
                      create: (_) => AskQuestionCubit(FakeHomeworkRepo(), 'hw'),
                      child: const AskQuestionPage(teacher: 'Adeel Paperwala'),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      textScale: textScale,
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return popped;
  }

  testWidgets('ask: checks, then sends and closes with the question', (
    tester,
  ) async {
    final popped = await ask(tester);
    expect(find.text('Your question goes to Adeel Paperwala.'), findsOneWidget);
    await tester.tap(find.text('Send question'));
    await tester.pumpAndSettle();
    expect(find.text('Write the question in one line.'), findsOneWidget);
    expect(find.text('Say what you need help with.'), findsOneWidget);
    await tester.tap(find.text("It's too hard"));
    final fields = find.byType(EditableText);
    await tester.enterText(fields.at(0), 'Stuck on question 5');
    await tester.enterText(fields.at(1), 'The merge step in question 5.');
    await tester.tap(find.text('Send question'));
    await tester.pumpAndSettle();
    expect(popped.single, isA<HomeworkQuestion>());
    await tester.pump(const Duration(seconds: 5)); // the toast leaves
  });

  testWidgets('ask at 200% text does not overflow', (tester) async {
    await ask(tester, textScale: 2);
    expect(tester.takeException(), isNull);
  });
}
