import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/homework_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_home.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teaching_context.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

import '../teacher_fixtures.dart';

void main() {
  test('the campus is the first active one with its year (captured)', () {
    final c = fixtureContext();
    expect(c.campusId, 1);
    expect(c.campusName, 'Heuser College');
    expect(c.yearId, 2);
    expect(TeachingContext.fromCampuses(const {'results': <Object>[]}), isNull);
    expect(TeachingContext.fromJson(c.toJson()), c);
  });

  test('the week parses with sessions as ids (captured)', () {
    final w = fixtureWeek();
    expect(w.weekOf, '2026-11-30');
    expect(w.classes, hasLength(10));
    final first = w.classes.first;
    expect(first.section, startsWith('A2 PHY'));
    expect(first.students, greaterThan(0));
  });

  test('a register: exemption, locked rows and roles (captured)', () {
    final r = fixtureRegister('register_exemption');
    expect(r.dayStatus, 'open');
    expect(r.yourRole, 'marker');
    expect(r.gateFirst, isTrue);
    final ex = r.students.singleWhere((s) => s.exemption != null);
    expect(ex.defaultState, MarkState.excused);
    expect(ex.allowedStates, [MarkState.present]);
    expect(ex.exemption!.department, 'Student Affairs & Discipline');
    expect(ex.exemption!.issuedBy, 'Sadia Rehman');
    expect(r.students.where((s) => s.locked), hasLength(75));
    expect(SessionRegister.fromJson(r.toJson()), r);
  });

  test('an open register marked from the app (captured 2 Dec)', () {
    final r = fixtureRegister('register_marked');
    expect(r.dayStatus, 'open');
    expect(r.yourRole, 'marker');
    final inside = r.students.where((s) => s.gateIn != null).toList();
    expect(inside, hasLength(3));
    expect(inside.every((s) => s.defaultState == MarkState.bunk), isTrue);
    // Memon was sent Late, then put back to Present through the app.
    expect(inside.every((s) => s.state == MarkState.present), isTrue);
    expect(
      r.students.where((s) => s.hold != null).single.state,
      MarkState.held,
    );
  });

  test('a hold and a suspension on a closed day (captured)', () {
    final r = fixtureRegister('register_hold');
    expect(r.dayStatus, 'closed');
    final held = r.students.singleWhere((s) => s.hold != null);
    expect(held.state, MarkState.held);
    expect(held.hold!.office, isNotEmpty);
    expect(
      r.students.where((s) => s.state == MarkState.suspended),
      hasLength(1),
    );
  });

  test('an unknown mark parses as unknown, none as null', () {
    expect(MarkState.parse('teleported'), MarkState.unknown);
    expect(MarkState.parse(null), isNull);
    expect(MarkState.parse('late'), MarkState.late);
  });

  test('homework board and detail (captured)', () {
    final b = fixtureBoard();
    expect(b.groups.where((g) => g.canSet), hasLength(4));
    expect(b.types.map((t) => t.value), ['assignment', 'homework']);
    final ws = b.homework.firstWhere((h) => h.handedIn == 42);
    expect(ws.toMark, 28);
    expect(ws.due, isNotNull);
    final d = fixtureDetail();
    expect(d.canSet, isTrue);
    expect(d.submissions, hasLength(61));
    expect(d.submissions.where((s) => s.handedIn), hasLength(42));
    expect(d.submissions.where((s) => s.isGraded), hasLength(14));
  });

  test('a hand-in marked from the app (captured 1 Dec)', () {
    final d = HomeworkDetail.fromServer(teacherMap('homework_detail_marked'));
    final marked = d.submissions.singleWhere((s) => s.isGraded);
    expect(marked.marksObtained, 17);
    expect(marked.feedback, 'Good');
    expect(d.homework.attachments.single.filename, 'photo-1.jpg');
    expect(d.homework.maxMarks, 20);
  });

  test('a student: hits and the record without K-12 KPIs (captured)', () {
    expect(fixtureHits().first.fullName, 'Ali Hashmi');
    final s = fixtureStudent();
    expect(s.fullName, 'Ali Hashmi');
    expect(s.stdId, '2026000409');
    expect(s.guardians.single.relation, 'Father');
    expect(s.guardians.single.contacts, isNotEmpty);
    expect(s.alerts, isNotEmpty);
  });

  test('question counts (captured)', () {
    final q = QuestionSummary.fromJson(teacherMap('questions_summary'));
    expect(q.open, 0);
  });

  test('a mark result parses', () {
    final r = MarkResult.fromJson(const {
      'changed': 2,
      'state': 'partial',
      'open_bunk_flags': 1,
    });
    expect(r.openBunkFlags, 1);
  });

  test('each class says what the caller may do (captured your_role)', () {
    final day = fixtureSessionsYourRole();
    final roles = {for (final s in day.sessions) s.yourRole};
    expect(roles, containsAll(<String?>['marker', null]));
    final mine = day.sessions.where((s) => s.canMark).map((s) => s.id);
    expect(mine, containsAll([20365, 26865]));
  });

  test('Today round-trips through the cache (captured home)', () {
    final h = fixtureHome();
    expect(TeacherHome.fromJson(h.toJson()), h);
  });
}
