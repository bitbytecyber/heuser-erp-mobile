import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/hand_in_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_detail_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_detail_page.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_file_cubit.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

import '../../../../helpers/pump_page.dart';
import '../../homework_fixtures.dart';
import '../today_harness.dart' show TodayRepo, iPhone;
import 'homework_harness.dart';

void main() {
  Future<(FakeHomeworkRepo, List<HomeworkQuestion>)> pump(
    WidgetTester tester, {
    HomeworkItem? detail,
    Failure? failure,
    double textScale = 1,
    bool dark = false,
  }) async {
    iPhone(tester);
    final repo = FakeHomeworkRepo(detail: detail, failure: failure);
    final opened = <HomeworkQuestion>[];
    await pumpPage(
      tester,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                HomeworkDetailBloc(repo, TodayRepo(), 'hw', userId: 1)
                  ..add(const HomeworkDetailEvent.started()),
          ),
          BlocProvider(
            create: (_) => HandInCubit(
              repo,
              FilePickService(),
              'hw',
              userId: 1,
              sizeOf: (_) => 10,
            ),
          ),
          BlocProvider(
            create: (_) => HomeworkFileCubit(repo, DocumentOpener()),
          ),
        ],
        child: HomeworkDetailPage(
          caption: 'Listed title',
          clock: () => homeworkNow,
          onQuestion: (q) async => opened.add(q),
          onAsk: () async => null,
        ),
      ),
      textScale: textScale,
      dark: dark,
    );
    return (repo, opened);
  }

  testWidgets('a piece to do: instructions, files, hand in, questions', (
    tester,
  ) async {
    final (repo, opened) = await pump(tester);
    expect(find.text('Advert analysis: two perfume ads'), findsOneWidget);
    expect(find.text('Media Studies · Hira Shah'), findsNothing);
    expect(find.text('advert-sheet.pdf'), findsOneWidget);
    expect(find.text('Hand it in'), findsOneWidget);
    await tester.enterText(find.byType(EditableText), ' My essay ');
    await tester.ensureVisible(find.widgetWithText(HButton, 'Hand in'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Hand in'));
    await tester.pumpAndSettle();
    expect(repo.handIns.single.$1, 'My essay');
    expect(repo.handIns.single.$2, isEmpty);
    expect(find.text('Handed in late.'), findsOneWidget);
    expect(find.text('Hand in again'), findsOneWidget);
    await tester.ensureVisible(find.text('Do we include question 10?'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Do we include question 10?'));
    await tester.pumpAndSettle();
    expect(opened.single.subject, 'Do we include question 10?');
    await tester.pump(const Duration(seconds: 5)); // the toast leaves
  });

  testWidgets('an empty hand-in is stopped with a reason', (tester) async {
    final (repo, _) = await pump(tester);
    await tester.ensureVisible(find.widgetWithText(HButton, 'Hand in'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Hand in'));
    await tester.pumpAndSettle();
    expect(find.text('Write an answer or attach a file.'), findsOneWidget);
    expect(repo.handIns, isEmpty);
  });

  testWidgets('marked: the mark, the feedback, the work read only', (
    tester,
  ) async {
    await pump(tester, detail: homeworkFixture('homework_marked'));
    expect(find.text('Feedback from Dr. Parsa Asif'), findsOneWidget);
    expect(find.text("Marked work can't be handed in again."), findsOneWidget);
    expect(find.text('titration-results.png'), findsOneWidget);
    expect(find.text('Hand in again'), findsNothing);
    expect(find.bySemanticsLabel('17 out of 20'), findsOneWidget);
  });

  testWidgets('not one of theirs: a failure card', (tester) async {
    await pump(tester, failure: const Failure.notFound());
    expect(find.text('Listed title'), findsOneWidget);
    expect(find.text("Couldn't load homework"), findsOneWidget);
  });

  testWidgets('200% text in dark: nothing overflows', (tester) async {
    await pump(
      tester,
      detail: homeworkFixture('homework_marked'),
      textScale: 2,
      dark: true,
    );
    expect(tester.takeException(), isNull);
    await pump(tester, textScale: 2);
    expect(tester.takeException(), isNull);
  });
}
