import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';

void main() {
  final w = timeWindow('08:00:00', '09:00:00');

  test('the window is the slot with 15 minutes either side', () {
    expect(w, (earliest: 465, ends: 540, latest: 555));
    expect(hhmm(465), '07:45');
    expect(minutesOf('08:05:00'), 485);
    expect(minutesOf('x'), isNull);
    expect(minutesOf(null), isNull);
    expect(timeWindow('00:05:00', '23:55:00').earliest, 0);
    expect(timeWindow('00:05:00', '23:55:00').latest, 24 * 60 - 1);
  });

  test('door closed: inside the slot, not later than now', () {
    expect(doorClosedProblem(null, w), isNull);
    expect(doorClosedProblem(470, w), isNull);
    expect(doorClosedProblem(460, w), TimeProblem.outsideSlot);
    expect(doorClosedProblem(541, w), TimeProblem.outsideSlot);
    expect(doorClosedProblem(500, w, now: 490), TimeProblem.inFuture);
  });

  test('class ended: near the slot, after the door, not later than now', () {
    expect(classEndedProblem(null, w), isNull);
    expect(classEndedProblem(550, w, start: 485), isNull);
    expect(classEndedProblem(560, w), TimeProblem.outsideSlot);
    expect(classEndedProblem(480, w, start: 485), TimeProblem.beforeStart);
    expect(classEndedProblem(550, w, now: 540), TimeProblem.inFuture);
  });
}
