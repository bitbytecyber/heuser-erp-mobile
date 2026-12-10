import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/counselling/counselling_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/counselling/counselling_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_counselling.dart';

import '../../../helpers/pump_page.dart';
import '../student_fixtures.dart';
import 'today_harness.dart' show iPhone;

class _Repo extends Fake implements StudentRepository {
  _Repo(this.counselling);
  final res.Result<StudentCounselling> counselling;
  final answers = <(int, bool, String)>[];

  @override
  Future<StudentCounselling?> cachedCounselling({required int userId}) async =>
      null;

  @override
  Future<res.Result<StudentCounselling>> fetchCounselling({
    required int userId,
  }) async => counselling;

  @override
  Future<res.Result<Commitment>> answerCommitment(
    int id, {
    required bool accept,
    String reason = '',
  }) async {
    answers.add((id, accept, reason));
    final c = counsellingFixture('counselling').commitments
        .firstWhere((x) => x.id == id);
    return res.ok(
      c.copyWith(
        status: accept ? CommitmentStatus.accepted : CommitmentStatus.rejected,
        statusLabel: accept ? 'Accepted' : 'Rejected',
        rejectReason: reason,
      ),
    );
  }
}

void main() {
  Future<_Repo> pump(
    WidgetTester tester,
    _Repo repo, {
    double textScale = 1,
    DateTime? now,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            CounsellingBloc(repo, userId: 1)
              ..add(const CounsellingEvent.started()),
        // Before the fixture's answer-by day (2 Dec).
        child: CounsellingPage(clock: () => now ?? DateTime(2026, 11, 30)),
      ),
      textScale: textScale,
    );
    return repo;
  }

  testWidgets('past the answer-by day there is nothing to press', (
    tester,
  ) async {
    await pump(
      tester,
      _Repo(res.ok(counsellingFixture('counselling'))),
      now: DateTime(2026, 12, 3),
    );
    expect(find.text('Accept'), findsNothing);
    expect(
      find.textContaining('The time to answer has passed'),
      findsNWidgets(3),
    );
  });

  testWidgets('counsellor, waiting commitments first, sessions (captured)', (
    tester,
  ) async {
    await pump(tester, _Repo(res.ok(counsellingFixture('counselling'))));
    expect(find.text('Imran Siddiqui'), findsOneWidget);
    expect(find.text('Waiting for your answer'), findsOneWidget);
    expect(find.text('Accept'), findsNWidgets(3));
    expect(find.text('Answer by Wed 2 Dec'), findsNWidgets(3));
    // Where each commitment was agreed (session_info).
    expect(
      find.text(
        'From your Academic session on Business Studies attendance · 27 Nov',
      ),
      findsNWidgets(8), // every commitment in the capture
    );
    await tester.scrollUntilVisible(find.text('Past sessions'), 300);
    expect(find.text('Career · University shortlist'), findsOneWidget);
    await tester.scrollUntilVisible(find.textContaining('We agreed'), 300);
    expect(find.text('Wellness'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Your commitments'), 300);
    expect(find.text('Accepted'), findsWidgets);
  });

  testWidgets('accept answers at once', (tester) async {
    final repo = await pump(
      tester,
      _Repo(res.ok(counsellingFixture('counselling'))),
    );
    await tester.tap(find.text('Accept').first);
    await tester.pumpAndSettle();
    expect(repo.answers.single.$2, isTrue);
    expect(find.text('Accept'), findsNWidgets(2));
    expect(find.text('Commitment accepted.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('reject: the reason is optional, as on the web', (tester) async {
    final repo = await pump(
      tester,
      _Repo(res.ok(counsellingFixture('counselling'))),
    );
    await tester.tap(find.text('Reject').first);
    await tester.pumpAndSettle();
    expect(find.text('Reject this commitment'), findsOneWidget);
    expect(find.text('Reason (optional)'), findsOneWidget);
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(repo.answers.single, (repo.answers.single.$1, false, ''));
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('reject sends the reason when one is given', (tester) async {
    final repo = await pump(
      tester,
      _Repo(res.ok(counsellingFixture('counselling'))),
    );
    await tester.tap(find.text('Reject').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText), 'Exams.');
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(repo.answers.single.$3, 'Exams.');
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('nothing yet: the empty states', (tester) async {
    await pump(tester, _Repo(res.ok(counsellingFixture('counselling_empty'))));
    expect(find.text('Sadia Rehman'), findsOneWidget);
    expect(find.text('Waiting for your answer'), findsNothing);
    expect(find.text('No sessions planned.'), findsOneWidget);
    expect(find.text('No sessions yet.'), findsOneWidget);
  });

  testWidgets('a failed first load: message and retry', (tester) async {
    await pump(tester, _Repo(res.fail(const Failure.timeout())));
    expect(find.text("Couldn't load counselling"), findsOneWidget);
  });

  testWidgets('lays out at 200% text', (tester) async {
    await pump(
      tester,
      _Repo(res.ok(counsellingFixture('counselling'))),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
  });
}
