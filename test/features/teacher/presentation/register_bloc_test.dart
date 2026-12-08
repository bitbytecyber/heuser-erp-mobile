import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_bloc.dart';

import '../domain/register_rules_test.dart' show openRegister;
import '../teacher_fixtures.dart';
import 'teacher_fakes.dart';

void main() {
  final today = DateTime(2026, 12, 1, 8, 30);
  late SessionRegister reg;
  late int inside;
  late int outside;

  setUp(() {
    reg = openRegister();
    inside = reg.students
        .firstWhere((s) => s.defaultState == MarkState.bunk)
        .student;
    outside = reg.students
        .firstWhere((s) => s.defaultState == MarkState.absent)
        .student;
  });

  RegisterBloc bloc(FakeRegisterRepository repo, {Stream<bool>? online}) =>
      RegisterBloc(
        repo,
        session: reg.session.id,
        userId: 1,
        online: online,
        clock: () => today,
      );

  Future<RegisterBloc> started(
    FakeRegisterRepository repo, {
    Stream<bool>? online,
  }) async {
    final b = bloc(repo, online: online)..add(const RegisterEvent.started());
    await b.stream.firstWhere((s) => !s.loading && !s.refreshing);
    return b;
  }

  test('opens cache first, then the server', () async {
    final repo = FakeRegisterRepository(register: reg, cached: reg);
    final b = bloc(repo)..add(const RegisterEvent.started());
    final first = await b.stream.first;
    expect(first.register, reg);
    expect(first.loading, isFalse);
    await b.stream.firstWhere((s) => !s.refreshing);
    expect(b.state.draft[inside], MarkState.bunk);
    await b.close();
  });

  test('nothing cached and the read fails: a load failure', () async {
    final repo = FakeRegisterRepository();
    final b = await started(repo);
    expect(b.state.register, isNull);
    expect(b.state.loadFailure, isA<NoConnection>());
    await b.close();
  });

  test('a failed refresh behind the cached copy keeps it', () async {
    final repo = FakeRegisterRepository(cached: reg);
    final b = bloc(repo)..add(const RegisterEvent.started());
    await b.stream.firstWhere((s) => s.refreshFailure != null);
    expect(b.state.register, reg);
    expect(b.state.refreshFailure, isA<NoConnection>());
    await b.close();
  });

  test('marks only offered choices on open rows', () async {
    final b = await started(FakeRegisterRepository(register: reg));
    b
      ..add(RegisterEvent.marked(inside, MarkState.absent))
      ..add(RegisterEvent.marked(outside, MarkState.present))
      ..add(RegisterEvent.marked(inside, MarkState.late));
    await b.stream.firstWhere((s) => s.draft[inside] == MarkState.late);
    expect(b.state.draft[outside], MarkState.absent);
    expect(b.state.changes.single.state, MarkState.late);
    expect(b.state.dirty, isTrue);
    await b.close();
  });

  test('a closed day ignores marks', () async {
    final closed = reg.copyWith(dayStatus: 'closed');
    final b = await started(FakeRegisterRepository(register: closed));
    b
      ..add(RegisterEvent.marked(inside, MarkState.late))
      ..add(const RegisterEvent.restPresent())
      ..add(const RegisterEvent.saved());
    await pumpEventQueue();
    expect(b.state.dirty, isFalse);
    await b.close();
  });

  blocTest<RegisterBloc, RegisterState>(
    'everyone else present, then the times',
    build: () => bloc(FakeRegisterRepository(register: reg)),
    act: (b) async {
      b.add(const RegisterEvent.started());
      await b.stream.firstWhere((s) => !s.refreshing && !s.loading);
      b
        ..add(const RegisterEvent.restPresent())
        ..add(const RegisterEvent.doorClosedSet(485))
        ..add(const RegisterEvent.classEndedSet(540));
    },
    skip: 2,
    verify: (b) {
      expect(b.state.draft[inside], MarkState.present);
      expect(b.state.doorClosed, 485);
      expect(b.state.classEnded, 540);
      expect(b.state.timesChanged, isTrue);
    },
  );

  test('Send: kept on the phone first, sent once, then cleared', () async {
    final repo = FakeRegisterRepository(register: reg)..gate = Completer();
    final b = await started(repo);
    b
      ..add(RegisterEvent.marked(inside, MarkState.present))
      ..add(const RegisterEvent.doorClosedSet(485))
      ..add(const RegisterEvent.saved())
      ..add(const RegisterEvent.saved());
    await b.stream.firstWhere((s) => s.send == SendStatus.sending);
    expect(repo.outbox[reg.session.id]!.marks.single.student, inside);
    expect(repo.outbox[reg.session.id]!.actualStart, '08:05');
    repo.gate!.complete();
    await b.stream.firstWhere(
      (s) => s.send == SendStatus.sent && !s.refreshing,
    );
    await pumpEventQueue();
    // The second Save found nothing left to send.
    expect(repo.sent, hasLength(1));
    expect(repo.outbox, isEmpty);
    expect(b.state.sentAt, today);
    await b.close();
  });

  test('offline: queued, kept, and sent when the connection is back', () async {
    final online = StreamController<bool>();
    final repo = FakeRegisterRepository(register: reg)
      ..sends.insert(0, res.fail(const Failure.noConnection()));
    final b = await started(repo, online: online.stream);
    b
      ..add(RegisterEvent.marked(inside, MarkState.late))
      ..add(const RegisterEvent.saved());
    await b.stream.firstWhere((s) => s.send == SendStatus.queued);
    expect(repo.outbox, hasLength(1));
    online.add(false);
    await pumpEventQueue();
    expect(repo.sent, hasLength(1));
    online.add(true);
    await b.stream.firstWhere((s) => s.send == SendStatus.sent);
    expect(repo.sent, hasLength(2));
    expect(repo.sent.last.marks.single.state, MarkState.late);
    expect(repo.outbox, isEmpty);
    await b.close();
    await online.close();
  });

  test('a server error is queued too (sent again later)', () async {
    final repo = FakeRegisterRepository(register: reg)
      ..sends.insert(0, res.fail(const Failure.server(status: 502)));
    final b = await started(repo);
    b
      ..add(RegisterEvent.marked(inside, MarkState.present))
      ..add(const RegisterEvent.saved());
    await b.stream.firstWhere((s) => s.send == SendStatus.queued);
    expect(repo.outbox, hasLength(1));
    await b.close();
  });

  test('a refused send fails, keeps the marks, drops the outbox', () async {
    final repo = FakeRegisterRepository(register: reg)
      ..sends.insert(
        0,
        res.fail(
          const Failure.validation(code: 'no_gate_entry', message: 'No.'),
        ),
      );
    final b = await started(repo);
    b
      ..add(RegisterEvent.marked(inside, MarkState.present))
      ..add(const RegisterEvent.saved());
    await b.stream.firstWhere((s) => s.send == SendStatus.failed);
    expect(b.state.sendFailure, isA<Validation>());
    expect(b.state.draft[inside], MarkState.present);
    expect(repo.outbox, isEmpty);
    await b.close();
  });

  test('a 403 (taken off the rota) fails the same way', () async {
    final repo = FakeRegisterRepository(
      register: reg,
    )..sends.insert(0, res.fail(const Failure.forbidden(message: 'Not yours')));
    final b = await started(repo);
    b
      ..add(RegisterEvent.marked(inside, MarkState.present))
      ..add(const RegisterEvent.saved());
    await b.stream.firstWhere((s) => s.send == SendStatus.failed);
    expect(b.state.sendFailure, isA<Forbidden>());
    await b.close();
  });

  test('reopening with unsent marks restores them and sends', () async {
    final repo = FakeRegisterRepository(register: reg);
    repo.outbox[reg.session.id] = PendingMarks(
      session: reg.session.id,
      marks: [PendingMark(student: inside, state: MarkState.late)],
      actualEnd: '09:00',
    );
    final b = bloc(repo)..add(const RegisterEvent.started());
    await b.stream.firstWhere((s) => s.send == SendStatus.sent);
    expect(repo.sent.single.marks.single.state, MarkState.late);
    expect(repo.sent.single.actualEnd, '09:00');
    expect(repo.outbox, isEmpty);
    await b.close();
  });

  test('offline with nothing cached: the queued copy is kept', () async {
    final repo = FakeRegisterRepository();
    repo.outbox[reg.session.id] = PendingMarks(
      session: reg.session.id,
      marks: [PendingMark(student: inside, state: MarkState.late)],
    );
    final b = bloc(repo)..add(const RegisterEvent.started());
    await b.stream.firstWhere((s) => s.loadFailure != null);
    await pumpEventQueue();
    expect(repo.sent, isEmpty);
    expect(repo.outbox, hasLength(1));
    await b.close();
  });

  test('a queued copy for a day closed since is refused and shown', () async {
    final repo = FakeRegisterRepository(
      register: reg.copyWith(dayStatus: 'closed'),
    )..sends.insert(0, res.fail(const Failure.validation(code: 'day_closed')));
    repo.outbox[reg.session.id] = PendingMarks(
      session: reg.session.id,
      marks: [PendingMark(student: inside, state: MarkState.late)],
    );
    final b = bloc(repo)..add(const RegisterEvent.started());
    await b.stream.firstWhere((s) => s.send == SendStatus.failed);
    expect(repo.outbox, isEmpty);
    expect(b.state.draft[inside], MarkState.late);
    await b.close();
  });

  test('a stale queued copy with nothing left to send is dropped', () async {
    final marked = reg.copyWith(
      students: [
        for (final s in reg.students)
          if (s.student == inside) s.copyWith(state: MarkState.late) else s,
      ],
    );
    final repo = FakeRegisterRepository(register: marked);
    repo.outbox[reg.session.id] = PendingMarks(
      session: reg.session.id,
      marks: [PendingMark(student: inside, state: MarkState.late)],
    );
    final b = bloc(repo)..add(const RegisterEvent.started());
    await b.stream.firstWhere(
      (s) => s.send == SendStatus.idle && !s.refreshing,
    );
    await pumpEventQueue();
    expect(repo.sent, isEmpty);
    expect(repo.outbox, isEmpty);
    await b.close();
  });

  test('a refresh keeps unsent marks over the fresh copy', () async {
    final repo = FakeRegisterRepository(register: reg);
    final b = await started(repo);
    b.add(RegisterEvent.marked(inside, MarkState.late));
    await b.stream.firstWhere((s) => s.dirty);
    b.add(const RegisterEvent.refreshed());
    await b.stream.firstWhere((s) => !s.refreshing);
    expect(b.state.draft[inside], MarkState.late);
    await b.close();
  });

  test('registered with fixtures that parse', () {
    expect(fixtureRegister('register_exemption').students, isNotEmpty);
  });
}
