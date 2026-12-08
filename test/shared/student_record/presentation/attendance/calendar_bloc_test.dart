import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/calendar_bloc.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../features/student/attendance_fixtures.dart';

class _Att extends Mock implements AttendanceRepository;

void main() {
  late _Att att;
  final nov = monthFixture('calendar_2026_11');
  final oct = monthFixture('calendar_2026_10');
  final novFirst = DateTime(2026, 11);
  final octFirst = DateTime(2026, 10);
  final today = DateTime(2026, 11, 30, 18);
  const offline = Failure.noConnection();
  CalendarBloc build() => CalendarBloc(att, userId: 1, today: today);

  setUpAll(() => registerFallbackValue(DateTime(2000)));
  setUp(() => att = _Att());

  void month(
    DateTime m, {
    AttendanceMonth? cached,
    res.Result<AttendanceMonth>? fetched,
  }) {
    when(() => att.cachedMonth(userId: 1, month: m))
        .thenAnswer((_) async => cached);
    when(() => att.fetchMonth(userId: 1, month: m))
        .thenAnswer((_) async => fetched ?? res.fail(offline));
  }

  test('starts loading this month', () {
    expect(build().state, CalendarState.loading(month: novFirst));
  });

  blocTest<CalendarBloc, CalendarState>(
    'opens on this month with today selected',
    setUp: () => month(novFirst, fetched: res.ok(nov)),
    build: build,
    act: (b) => b.add(const CalendarEvent.started()),
    expect: () => [
      CalendarState.loading(month: novFirst),
      CalendarState.ready(
        month: novFirst,
        data: nov,
        selected: DateTime(2026, 11, 30),
      ),
    ],
  );

  blocTest<CalendarBloc, CalendarState>(
    'the previous month opens on its last marked day; a pick survives a '
    'refresh',
    setUp: () {
      month(novFirst, fetched: res.ok(nov));
      month(octFirst, cached: oct, fetched: res.ok(oct));
    },
    build: build,
    seed: () => CalendarState.ready(month: novFirst, data: nov),
    act: (b) async {
      b.add(const CalendarEvent.monthShifted(-1));
      await Future<void>.delayed(Duration.zero);
      b
        ..add(CalendarEvent.daySelected(DateTime(2026, 10, 7, 9)))
        ..add(const CalendarEvent.refreshed());
    },
    expect: () => [
      CalendarState.ready(
        month: octFirst,
        data: oct,
        selected: DateTime(2026, 10, 30),
        refreshing: true,
      ),
      CalendarState.ready(
        month: octFirst,
        data: oct,
        selected: DateTime(2026, 10, 30),
      ),
      CalendarState.ready(
        month: octFirst,
        data: oct,
        selected: DateTime(2026, 10, 7),
      ),
      CalendarState.ready(
        month: octFirst,
        data: oct,
        selected: DateTime(2026, 10, 7),
        refreshing: true,
      ),
      CalendarState.ready(
        month: octFirst,
        data: oct,
        selected: DateTime(2026, 10, 7),
      ),
    ],
  );

  blocTest<CalendarBloc, CalendarState>(
    'a month that fails with no cache is a failure; with a cache it is kept',
    setUp: () {
      month(octFirst);
      month(novFirst, cached: nov);
    },
    build: build,
    seed: () => CalendarState.ready(month: novFirst, data: nov),
    act: (b) async {
      b.add(const CalendarEvent.monthShifted(-1));
      await Future<void>.delayed(Duration.zero);
      b.add(const CalendarEvent.monthShifted(1));
    },
    expect: () => [
      CalendarState.loading(month: octFirst),
      CalendarState.failure(month: octFirst, failure: offline),
      CalendarState.ready(
        month: novFirst,
        data: nov,
        selected: DateTime(2026, 11, 30),
        refreshing: true,
      ),
      CalendarState.ready(
        month: novFirst,
        data: nov,
        selected: DateTime(2026, 11, 30),
        failure: offline,
      ),
    ],
  );

  blocTest<CalendarBloc, CalendarState>(
    'a day tap before anything loaded is ignored',
    setUp: () => month(novFirst),
    build: build,
    act: (b) => b.add(CalendarEvent.daySelected(DateTime(2026, 11, 3))),
    expect: () => const <CalendarState>[],
  );
}
