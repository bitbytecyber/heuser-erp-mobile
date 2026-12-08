import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/guided_study.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/guided_study_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/guided_study_page.dart';

import '../../../../helpers/pump_page.dart';
import '../../homework_fixtures.dart';
import '../today_harness.dart' show TodayRepo, iPhone;
import 'homework_harness.dart';

class _Empty extends FakeHomeworkRepo {
  @override
  Future<res.Result<GuidedStudy>> fetchGuidedStudy({
    required int userId,
  }) async => res.ok(guidedFixture('guided_study_empty'));
}

void main() {
  Future<void> pump(
    WidgetTester tester,
    FakeHomeworkRepo repo, {
    double textScale = 1,
    bool dark = false,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            GuidedStudyBloc(repo, TodayRepo(), userId: 1)
              ..add(const GuidedStudyEvent.started()),
        child: const GuidedStudyPage(),
      ),
      textScale: textScale,
      dark: dark,
    );
  }

  testWidgets('the weekly class and the Distinction Track (captured)', (
    tester,
  ) async {
    await pump(tester, FakeHomeworkRepo());
    expect(find.text('Chemistry'), findsOneWidget);
    expect(find.text('Monday, 14:00–15:00'), findsOneWidget);
    expect(find.text('Fahad Iqbal'), findsOneWidget);
    expect(find.text('Teacher Associate'), findsOneWidget);
    await tester.ensureVisible(find.text('Computer Science'));
    expect(find.textContaining('Flask'), findsOneWidget);
  });

  testWidgets('in neither: says so', (tester) async {
    await pump(tester, _Empty());
    expect(
      find.text("You're not in Guided Study in any subject."),
      findsOneWidget,
    );
    expect(
      find.text('No subject on the Distinction Track yet.'),
      findsOneWidget,
    );
  });

  testWidgets('a failed load offers a retry; 200% dark does not overflow', (
    tester,
  ) async {
    await pump(tester, FakeHomeworkRepo(failure: const Failure.noConnection()));
    expect(find.text("Couldn't load Guided Study"), findsOneWidget);
    await pump(tester, FakeHomeworkRepo(), textScale: 2, dark: true);
    expect(tester.takeException(), isNull);
  });
}
