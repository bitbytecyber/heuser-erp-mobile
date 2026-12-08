import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/bloc/student_home_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/pages/student_today_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';

import '../../../helpers/pump_page.dart';

/// Answers from fixed values; the fetch may be left pending.
class TodayRepo extends Fake implements StudentRepository {
  /// Creates the fake.
  TodayRepo({this.cached, this._fetch});

  /// The cached payload.
  final StudentHome? cached;
  final Future<res.Result<StudentHome>>? _fetch;

  /// Fetches so far.
  int fetches = 0;

  @override
  Future<StudentHome?> cachedHome({required int userId}) async => cached;

  @override
  Future<res.Result<StudentHome>> fetchHome({required int userId}) {
    fetches++;
    return _fetch ?? Completer<res.Result<StudentHome>>().future;
  }
}

/// iPhone 17 Pro: 402×874 pt, notch and home indicator insets.
void iPhone(WidgetTester tester) {
  tester.view
    ..physicalSize = const Size(1206, 2622)
    ..devicePixelRatio = 3
    ..padding = const FakeViewPadding(top: 186, bottom: 102);
  addTearDown(tester.view.reset);
}

/// Pumps the Today page over [repo] at iPhone size.
Future<TodayRepo> pumpToday(
  WidgetTester tester,
  TodayRepo repo, {
  DateTime? now,
  double textScale = 1,
  bool dark = false,
  VoidCallback? onAttendance,
  VoidCallback? onOverview,
  VoidCallback? onAppeals,
}) async {
  iPhone(tester);
  await pumpPage(
    tester,
    BlocProvider(
      create: (_) =>
          StudentHomeBloc(repo, userId: 1)
            ..add(const StudentHomeEvent.started()),
      child: StudentTodayPage(
        clock: () => now ?? DateTime(2026, 11, 23, 10, 30),
        onAttendance: onAttendance,
        onOverview: onOverview,
        onAppeals: onAppeals,
      ),
    ),
    textScale: textScale,
    dark: dark,
  );
  return repo;
}
