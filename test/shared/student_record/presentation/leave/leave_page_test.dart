import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/leave/leave_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/leave/leave_page.dart';

import '../../../../features/student/presentation/today_harness.dart'
    show iPhone;
import '../../../../features/student/student_fixtures.dart';
import '../../../../helpers/pump_page.dart';

class _Repo extends Fake implements StudentRepository {
  _Repo(this.leave);
  final res.Result<StudentLeave> leave;
  final withdrawn = <int>[];

  @override
  Future<StudentLeave?> cachedLeave({required int userId}) async => null;

  @override
  Future<res.Result<StudentLeave>> fetchLeave({required int userId}) async =>
      leave;

  @override
  Future<res.Result<LeaveRow>> withdrawLeave(int id) async {
    withdrawn.add(id);
    return res.ok(leaveRowFixture('leave_withdrawn'));
  }

  @override
  Future<res.Result<StudentHome>> fetchHome({required int userId}) async =>
      res.ok(homeFixture('home_restricted'));
}

void main() {
  Future<_Repo> pump(
    WidgetTester tester,
    _Repo repo, {
    Future<LeaveRow?> Function()? onAsk,
    double textScale = 1,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) => LeaveBloc(
          repo,
          userId: 1,
          restrictionAfter: (f) => restrictionBehind(f, repo, userId: 1),
        )..add(const LeaveEvent.started()),
        child: LeavePage(onAsk: onAsk ?? () async => null),
      ),
      textScale: textScale,
    );
    return repo;
  }

  testWidgets('requests (pending first) and absences (captured)', (
    tester,
  ) async {
    await pump(tester, _Repo(res.ok(leaveFixture('leave'))));
    expect(find.text('Ask for leave'), findsOneWidget);
    expect(find.text('4 Dec'), findsOneWidget);
    expect(find.text('Hospital appointment (orthodontist).'), findsOneWidget);
    expect(
      find.text('Covers an assessment · the Head of Academics decides'),
      findsOneWidget,
    );
    expect(find.text('Pending'), findsNWidgets(3));
    expect(find.text('Withdraw'), findsNWidgets(3));
    await tester.scrollUntilVisible(find.text('Uninformed absences'), 300);
    expect(find.text('Approved'), findsOneWidget);
    expect(find.text("From a parent's email"), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Treated as leave'), 300);
    expect(find.text('Uninformed absence stands'), findsOneWidget);
  });

  testWidgets('withdraw asks first, then withdraws', (tester) async {
    final repo = await pump(tester, _Repo(res.ok(leaveFixture('leave'))));
    await tester.tap(find.text('Withdraw').first);
    await tester.pumpAndSettle();
    expect(find.text('Withdraw this request?'), findsOneWidget);
    await tester.tap(find.text('Withdraw').last);
    await tester.pumpAndSettle();
    expect(repo.withdrawn, [6]);
    expect(find.text('Request withdrawn.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a request sent from the form says so', (tester) async {
    await pump(
      tester,
      _Repo(res.ok(leaveFixture('leave_empty'))),
      onAsk: () async => leaveRowFixture('leave_created'),
    );
    expect(find.text('No leave requests yet.'), findsOneWidget);
    expect(find.text('No uninformed absences.'), findsOneWidget);
    await tester.tap(find.text('Ask for leave'));
    await tester.pump();
    expect(
      find.text('Request sent. The Dean or the Head of Academics decides.'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a failed first load: message and retry', (tester) async {
    await pump(tester, _Repo(res.fail(const Failure.noConnection())));
    expect(find.text("Couldn't load your leave"), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('a Restriction replaces the page', (tester) async {
    await pump(tester, _Repo(res.fail(const Failure.forbidden())));
    expect(find.text("You've been called to an office"), findsOneWidget);
  });

  testWidgets('nothing cached: the skeleton', (tester) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            LeaveBloc(_Pending(), userId: 1)..add(const LeaveEvent.started()),
        child: LeavePage(onAsk: () async => null),
      ),
    );
    expect(find.text('Ask for leave'), findsOneWidget);
  });

  testWidgets('lays out at 200% text', (tester) async {
    await pump(tester, _Repo(res.ok(leaveFixture('leave'))), textScale: 2);
    expect(tester.takeException(), isNull);
  });
}

class _Pending extends Fake implements StudentRepository {
  @override
  Future<StudentLeave?> cachedLeave({required int userId}) async => null;

  @override
  Future<res.Result<StudentLeave>> fetchLeave({required int userId}) =>
      Completer<res.Result<StudentLeave>>().future;
}
