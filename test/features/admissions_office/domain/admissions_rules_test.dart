import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/office_rows.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/staff_application.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_rules.dart';

void main() {
  ApplicationInterview iv(
    String state, {
    String outcome = '',
    bool locked = false,
  }) => ApplicationInterview(
    id: 1,
    state: state,
    outcome: outcome,
    locked: locked,
  );

  test('the marks that make sense for an interview', () {
    expect(interviewMoves(iv('upcoming')), [
      InterviewMove.held,
      InterviewMove.noShow,
    ]);
    expect(interviewMoves(iv('delayed')), [
      InterviewMove.held,
      InterviewMove.noShow,
    ]);
    expect(interviewMoves(iv('no_show')), [InterviewMove.undo]);
    expect(interviewMoves(iv('held')), [InterviewMove.undo]);
    expect(interviewMoves(iv('held', outcome: 'recommend')), isEmpty);
    expect(interviewMoves(iv('upcoming', locked: true)), isEmpty);
    expect(interviewMoves(iv('cancelled')), isEmpty);
    expect(interviewMoves(iv('completed')), isEmpty);
    expect(InterviewMove.noShow.state, 'no_show');
    expect(InterviewMove.undo.state, 'upcoming');
  });

  test('a calendar row: interviews with an id only', () {
    const s = OfficeSession(application: 1, id: 5, state: 'upcoming');
    expect(sessionMoves(s), [InterviewMove.held, InterviewMove.noShow]);
    expect(sessionMoves(s.copyWith(kind: 'trial')), isEmpty);
    expect(sessionMoves(s.copyWith(id: null)), isEmpty);
  });

  test('documents by state', () {
    final n = docTally(const [
      ApplicationDocumentRow(id: 1, state: 'approved'),
      ApplicationDocumentRow(id: 2, state: 'approved'),
      ApplicationDocumentRow(id: 3, state: 'pending'),
      ApplicationDocumentRow(id: 4),
      ApplicationDocumentRow(id: 5, state: 'rejected'),
      ApplicationDocumentRow(id: 6, state: 'later'),
    ]);
    expect(n, (approved: 2, pending: 1, missing: 1, rejected: 1, later: 1));
  });

  test('time order puts unscheduled last; the day as the server writes it', () {
    final sorted = inTimeOrder(const [
      OfficeSession(application: 1, at: '2026-12-03T10:30:00Z'),
      OfficeSession(application: 2),
      OfficeSession(application: 3, at: '2026-12-03T06:00:00Z'),
    ]);
    expect(sorted.map((s) => s.application), [3, 1, 2]);
    expect(isoDay(DateTime(2026, 3, 7)), '2026-03-07');
  });
}
