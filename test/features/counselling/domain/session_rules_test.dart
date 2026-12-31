import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/leave_rules.dart';

void main() {
  const s = CounsellingSession(id: 1, scheduledAt: '2026-12-15T10:00:00');

  test('a session can be marked held from its day, not before', () {
    expect(s.isDueBy(DateTime(2026, 12, 14, 23)), isFalse);
    expect(s.isDueBy(DateTime(2026, 12, 15, 8)), isTrue);
    expect(s.isDueBy(DateTime(2026, 12, 16)), isTrue);
  });

  test('a response without the student keeps the one on screen', () {
    final old = s.copyWith(studentName: 'Dua Baig', stdId: '7');
    expect(s.keepingStudentOf(old).studentName, 'Dua Baig');
    final named = s.copyWith(studentName: 'Laiba Malik');
    expect(named.keepingStudentOf(old).studentName, 'Laiba Malik');
  });

  test('an answer is taken up to and including the answer-by day', () {
    expect(answerPassed('2026-12-10', DateTime(2026, 12, 10, 23)), isFalse);
    expect(answerPassed('2026-12-10', DateTime(2026, 12, 11)), isTrue);
    expect(answerPassed(null, DateTime(2026, 12, 11)), isFalse);
  });
}
