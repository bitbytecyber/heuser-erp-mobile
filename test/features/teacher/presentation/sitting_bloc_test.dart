import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sitting_bloc.dart';

import '../teacher_fixtures.dart';
import 'work_fakes.dart';

void main() {
  late SittingDetail sitting;
  late int a;
  late int b;

  setUp(() {
    sitting = SittingDetail.fromJson(teacherMap('sitting'));
    a = sitting.candidates[0].student;
    b = sitting.candidates[1].student;
  });

  SittingBloc bloc(FakeMarksRepository repo, {Stream<bool>? online}) =>
      SittingBloc(repo, sitting: 35, userId: 1, online: online);

  Future<SittingBloc> started(
    FakeMarksRepository repo, {
    Stream<bool>? online,
  }) async {
    final x = bloc(repo, online: online)..add(const SittingEvent.started());
    await x.stream.firstWhere((s) => !s.loading && !s.refreshing);
    return x;
  }

  Future<void> type(SittingBloc x, int student, String keys) async {
    x.add(SittingEvent.picked(student));
    for (final k in keys.split('')) {
      x.add(SittingEvent.keyed(k));
    }
    await x.stream.firstWhere(
      (s) => s.draft[student]?.text == keys || s.keyRefused,
    );
  }

  test(
    'opens cache first, then the server; one own section is shown',
    () async {
      final repo = FakeMarksRepository(sitting: sitting, cached: sitting);
      final x = bloc(repo)..add(const SittingEvent.started());
      final first = await x.stream.first;
      expect(first.sitting, sitting);
      expect(first.section, 319);
      await x.stream.firstWhere((s) => !s.refreshing);
      expect(x.state.shown.length, 71);
      await x.close();
    },
  );

  test('nothing cached and the read fails: a load failure', () async {
    final x = await started(FakeMarksRepository());
    expect(x.state.sitting, isNull);
    expect(x.state.loadFailure, isA<NoConnection>());
    await x.close();
  });

  test('a failed refresh behind the cached copy keeps it', () async {
    final x = bloc(FakeMarksRepository(cached: sitting))
      ..add(const SittingEvent.started());
    await x.stream.firstWhere((s) => s.refreshFailure != null);
    expect(x.state.sitting, sitting);
    await x.close();
  });

  test(
    'every key is kept on the phone; a mark above the maximum is refused',
    () async {
      final repo = FakeMarksRepository(sitting: sitting);
      final x = await started(repo);
      await type(x, a, '45');
      expect(repo.outbox[35]!.rows.single.marks, 45);
      x.add(const SittingEvent.keyed('5')); // 455
      await x.stream.firstWhere((s) => s.keyRefused);
      expect(x.state.refusedKeys, 1);
      expect(x.state.draft[a]!.text, '45');
      x.add(const SittingEvent.keyed('del'));
      await x.stream.firstWhere((s) => s.draft[a]!.text == '4');
      expect(x.state.keyRefused, isFalse);
      await x.close();
    },
  );

  test('Absent marks the row as missed (zero) and back', () async {
    final repo = FakeMarksRepository(sitting: sitting);
    final x = await started(repo);
    x
      ..add(SittingEvent.picked(a))
      ..add(const SittingEvent.absentToggled());
    await x.stream.firstWhere((s) => s.draft[a]?.state == Score.zero);
    expect(repo.outbox[35]!.rows.single.state, Score.zero);
    x.add(const SittingEvent.absentToggled());
    await x.stream.firstWhere((s) => s.draft[a]?.state == Score.sat);
    expect(repo.outbox, isEmpty); // nothing left to send
    await x.close();
  });

  test(
    'a key with no row picked, or on a shut section, changes nothing',
    () async {
      final shut = sitting.copyWith(
        sections: [
          for (final g in sitting.sections)
            g.copyWith(sheet: const MarkSheetRow(status: 'submitted')),
        ],
      );
      final x = await started(FakeMarksRepository(sitting: shut));
      x
        ..add(const SittingEvent.keyed('4'))
        ..add(SittingEvent.picked(a))
        ..add(const SittingEvent.keyed('4'))
        ..add(const SittingEvent.absentToggled());
      await x.stream.firstWhere((s) => s.cursor == a);
      expect(x.state.draft, isEmpty);
      await x.close();
    },
  );

  test('Next moves on, and the marks go when typing stops', () {
    fakeAsync((async) {
      final repo = FakeMarksRepository(sitting: sitting);
      final x = bloc(repo)..add(const SittingEvent.started());
      async.flushMicrotasks();
      x
        ..add(SittingEvent.picked(a))
        ..add(const SittingEvent.keyed('3'))
        ..add(const SittingEvent.advanced());
      async.flushMicrotasks();
      expect(x.state.cursor, b);
      expect(repo.sent, isEmpty);
      async
        ..elapse(const Duration(seconds: 2))
        ..flushMicrotasks();
      expect(
        repo.sent.single.rows.single,
        PendingScore(student: a, state: Score.sat, marks: 3),
      );
      expect(x.state.send, MarksSend.sent);
      expect(repo.outbox, isEmpty);
      expect(x.state.dirty, isFalse);
      unawaited(x.close());
    });
  });

  blocTest<SittingBloc, SittingState>(
    'Save sends only the changed rows, then clears the outbox',
    build: () => bloc(FakeMarksRepository(sitting: sitting)),
    act: (x) async {
      x.add(const SittingEvent.started());
      await x.stream.firstWhere((s) => !s.refreshing && s.sitting != null);
      await type(x, a, '45');
      x.add(const SittingEvent.saved());
      await x.stream.firstWhere((s) => s.send == MarksSend.sent);
    },
    verify: (x) {
      expect(x.state.sitting!.candidates.first.marks, 45);
      expect(x.state.changes, isEmpty);
      expect(x.state.saved, (entered: 1, changed: 0));
    },
  );

  test('no connection: kept on the phone and sent again when back', () async {
    final repo = FakeMarksRepository(sitting: sitting);
    repo.sends
      ..clear()
      ..addAll([
        res.fail(const Failure.noConnection()),
        res.ok((entered: 1, changed: 0)),
      ]);
    final online = StreamController<bool>();
    final x = await started(repo, online: online.stream);
    await type(x, a, '12');
    x.add(const SittingEvent.saved());
    await x.stream.firstWhere((s) => s.send == MarksSend.queued);
    expect(repo.outbox[35], isNotNull);
    online.add(true);
    await x.stream.firstWhere((s) => s.send == MarksSend.sent);
    expect(repo.sent.length, 2);
    expect(
      repo.sent.last.rows,
      repo.sent.first.rows,
    ); // the same rows, once more
    expect(repo.outbox, isEmpty);
    await x.close();
    await online.close();
  });

  test('a server error is kept too (it may pass on a retry)', () async {
    final repo = FakeMarksRepository(sitting: sitting);
    repo.sends.first = res.fail(const Failure.server(status: 502));
    final x = await started(repo);
    await type(x, a, '9');
    x.add(const SittingEvent.saved());
    await x.stream.firstWhere((s) => s.send == MarksSend.queued);
    expect(repo.outbox[35], isNotNull);
    await x.close();
  });

  test('refused by a rule: not kept, and the refused row is picked', () async {
    final repo = FakeMarksRepository(sitting: sitting);
    repo.sends.first = res.fail(
      Failure.validation(
        code: 'sheet_submitted',
        message: 'With the HoA',
        details: {'student': b},
      ),
    );
    final x = await started(repo);
    await type(x, a, '9');
    x.add(const SittingEvent.saved());
    await x.stream.firstWhere((s) => s.send == MarksSend.failed);
    expect(repo.outbox, isEmpty);
    expect(x.state.refusedStudent, b);
    expect(x.state.cursor, b);
    expect(x.state.dirty, isTrue); // still on screen to fix
    await x.close();
  });

  test('opening with marks waiting sends them at once', () async {
    final repo = FakeMarksRepository(sitting: sitting, cached: sitting);
    repo.outbox[35] = PendingScores(
      assessment: 35,
      rows: [PendingScore(student: a, state: Score.sat, marks: 7)],
    );
    final x = bloc(repo)..add(const SittingEvent.started());
    await x.stream.firstWhere((s) => s.send == MarksSend.sent);
    expect(repo.sent.single.rows.single.marks, 7);
    expect(repo.outbox, isEmpty);
    await x.close();
  });

  test(
    'a waiting copy that is already on the server is just dropped',
    () async {
      final done = withSaved(sitting, [
        PendingScore(student: a, state: Score.sat, marks: 7),
      ]);
      final repo = FakeMarksRepository(sitting: done, cached: done);
      repo.outbox[35] = PendingScores(
        assessment: 35,
        rows: [PendingScore(student: a, state: Score.sat, marks: 7)],
      );
      final x = bloc(repo)..add(const SittingEvent.started());
      await x.stream.firstWhere(
        (s) => s.send == MarksSend.idle && !s.refreshing,
      );
      await Future<void>.microtask(() {});
      expect(repo.sent, isEmpty);
      expect(repo.outbox, isEmpty);
      await x.close();
    },
  );
}
