import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/leave/leave_form_cubit.dart';
import 'package:heuser_erp_mobile/features/student/presentation/leave/leave_form_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';

import '../../../helpers/pump_page.dart';
import '../student_fixtures.dart';
import 'today_harness.dart' show iPhone;

class _Repo extends Fake implements StudentRepository {
  _Repo(this.reply);
  final res.Result<LeaveRow> reply;
  int sent = 0;

  @override
  Future<res.Result<LeaveRow>> submitLeave({
    required DateTime start,
    required DateTime end,
    required String reason,
    String? filePath,
    String? fileName,
  }) async {
    sent++;
    return reply;
  }
}

class _Files extends Fake implements FilePickService;

void main() {
  final now = DateTime(2026, 11, 29, 15);

  Future<LeaveFormCubit> pump(WidgetTester tester, _Repo repo) async {
    iPhone(tester);
    final cubit = LeaveFormCubit(repo, _Files(), clock: () => now);
    await pumpPage(
      tester,
      BlocProvider.value(
        value: cubit,
        child: LeaveFormPage(now: now),
      ),
    );
    addTearDown(cubit.close);
    return cubit;
  }

  testWidgets('the form explains what is missing before sending', (
    tester,
  ) async {
    final repo = _Repo(res.ok(leaveRowFixture('leave_created')));
    await pump(tester, repo);
    expect(
      find.text(
        'Leave is asked for before the day, so it can start tomorrow at the '
        'earliest.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Send request'));
    await tester.pumpAndSettle();
    expect(find.text('Pick the dates.'), findsOneWidget);
    expect(find.text('Say why the leave is needed.'), findsOneWidget);
    expect(repo.sent, 0);
  });

  testWidgets("the server's refusal lands under its field", (tester) async {
    final cubit = await pump(
      tester,
      _Repo(
        res.fail(
          const Failure.validation(
            code: 'overlap',
            message:
                'There is already a leave request covering some of these days.',
          ),
        ),
      ),
    );
    cubit
      ..startChanged(DateTime(2026, 12, 9))
      ..reasonChanged('Again');
    await tester.tap(find.text('Send request'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'There is already a leave request covering some of these days.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a sent request closes the sheet with the row', (tester) async {
    iPhone(tester);
    final cubit = LeaveFormCubit(
      _Repo(res.ok(leaveRowFixture('leave_created'))),
      _Files(),
      clock: () => now,
    );
    addTearDown(cubit.close);
    LeaveRow? result;
    await pumpPage(
      tester,
      Builder(
        builder: (context) => GestureDetector(
          onTap: () async {
            result = await Navigator.of(context).push<LeaveRow>(
              PageRouteBuilder(
                pageBuilder: (_, _, _) => BlocProvider.value(
                  value: cubit,
                  child: LeaveFormPage(now: now),
                ),
              ),
            );
          },
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    cubit
      ..startChanged(DateTime(2026, 12, 21))
      ..reasonChanged('Passport office appointment.');
    await tester.tap(find.text('Send request'));
    await tester.pumpAndSettle();
    expect(result?.id, 11);
  });
}
