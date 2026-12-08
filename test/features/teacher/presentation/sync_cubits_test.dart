import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/discipline_record.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/change_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemption_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meeting_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/discipline/discipline_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/meetings/meeting_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/peer/peer_actions.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/sync/outbox_sync_cubit.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:mocktail/mocktail.dart';

import 'teacher_fakes.dart';
import 'work_fakes.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(const DisciplineDraft());
    registerFallbackValue(const MeetingDraft());
    registerFallbackValue(const ChangeDraft());
    registerFallbackValue(const ExemptionDraft());
    registerFallbackValue((comment: '', status: ''));
  });

  group('OutboxSyncCubit', () {
    test('counts both outboxes and sends them all', () async {
      final regs = FakeRegisterRepository();
      regs.outbox[1] = const PendingMarks(session: 1, label: 'A2 PHY');
      final marks = FakeMarksRepository();
      marks.outbox[35] = const PendingScores(assessment: 35, label: 'A2 test');
      final c = OutboxSyncCubit(regs, marks, userId: 1);
      await c.recount();
      expect(c.state.registers.length, 1);
      expect(c.state.marks.length, 1);
      await c.sync();
      expect(regs.sent.length, 1);
      expect(marks.sent.length, 1);
      expect(c.state.isEmpty, isTrue);
      expect(c.state.syncing, isFalse);
      await c.close();
    });

    test(
      'a second sync while one runs joins it; nothing waiting, nothing sent',
      () async {
        final marks = FakeMarksRepository();
        marks.outbox[35] = const PendingScores(assessment: 35);
        marks.gate = Completer<void>();
        final c = OutboxSyncCubit(FakeRegisterRepository(), marks, userId: 1);
        final a = c.sync();
        final b = c.sync();
        await Future<void>.delayed(Duration.zero);
        marks.gate!.complete();
        await Future.wait([a, b]);
        expect(marks.sent.length, 1);
        await c.sync();
        expect(marks.sent.length, 1);
        await c.close();
      },
    );

    test(
      'sends when the connection comes back, not on the first online',
      () async {
        final marks = FakeMarksRepository();
        marks.outbox[35] = const PendingScores(assessment: 35);
        final online = StreamController<bool>();
        final c = OutboxSyncCubit(
          FakeRegisterRepository(),
          marks,
          userId: 1,
          online: online.stream,
        );
        online.add(true);
        await Future<void>.delayed(Duration.zero);
        expect(marks.sent, isEmpty);
        online
          ..add(false)
          ..add(true);
        await c.stream.firstWhere((s) => s.isEmpty && !s.syncing);
        expect(marks.sent.length, 1);
        await c.close();
        await online.close();
      },
    );
  });

  group('actions', () {
    test('resolve: success, failure, and a second tap while busy', () async {
      final repo = MockDisciplineRepository();
      final gate = Completer<void>();
      when(() => repo.resolve('x', 'done')).thenAnswer((_) async {
        await gate.future;
        return res.ok(
          const DisciplineCase(id: 'x', student: 1, status: 'resolved'),
        );
      });
      final c = DisciplineActions(repo);
      final first = c.resolve('x', 'done');
      expect(await c.resolve('x', 'done'), isFalse); // busy
      gate.complete();
      expect(await first, isTrue);
      expect(c.state.done, 1);
      expect(c.state.result!.isOpen, isFalse);
      when(() => repo.resolve('y', 'z'))
          .thenAnswer((_) async => res.fail(const Failure.forbidden()));
      expect(await c.resolve('y', 'z'), isFalse);
      expect(c.state.failure, isA<Forbidden>());
      await c.close();
    });

    test('meeting respond', () async {
      final repo = MockMeetingsRepository();
      when(() => repo.respond('a', any())).thenAnswer(
        (_) async =>
            res.ok(const PtmRequest(id: 'a', student: 1, status: 'closed')),
      );
      final c = MeetingActions(repo);
      expect(await c.respond('a', (comment: 'ok', status: 'closed')), isTrue);
      expect(c.state.result!.status, 'closed');
      await c.close();
    });

    test('peer actions map to the repository', () async {
      final repo = MockPeerRepository();
      when(() => repo.decide(1, approve: true))
          .thenAnswer((_) async => res.ok(null));
      when(() => repo.withdrawOffer(1)).thenAnswer((_) async => res.ok(null));
      when(() => repo.revoke(1, 'r')).thenAnswer((_) async => res.ok(null));
      when(() => repo.cancelClass(2, 'c'))
          .thenAnswer((_) async => res.ok(null));
      when(() => repo.noShow(3)).thenAnswer(
        (_) async => res.fail(const Failure.validation(code: 'marked')),
      );
      final c = PeerActions(repo);
      expect(await c.decide(1, approve: true), isTrue);
      expect(await c.withdraw(1), isTrue);
      expect(await c.revoke(1, 'r'), isTrue);
      expect(await c.cancelClass(2, 'c'), isTrue);
      expect(await c.noShow(3), isFalse);
      expect(c.state.done, 4);
      await c.close();
    });

    test('exemption release and cancel', () async {
      final repo = MockExemptionsRepository();
      when(() => repo.release(5, students: [1]))
          .thenAnswer((_) async => res.ok(const Exemption(id: 5)));
      when(() => repo.release(5))
          .thenAnswer((_) async => res.ok(const Exemption(id: 5)));
      when(() => repo.cancel(5)).thenAnswer(
        (_) async => res.ok(const Exemption(id: 5, status: 'cancelled')),
      );
      final c = ExemptionActions(repo);
      expect(await c.release(5, ids: [1]), isTrue);
      expect(await c.release(5), isTrue);
      expect(await c.cancel(5), isTrue);
      expect(c.state.result!.status, 'cancelled');
      await c.close();
    });
  });

  group('LookupCubit', () {
    test('null clears, a newer load wins', () async {
      final gate = Completer<void>();
      final c = LookupCubit<int, String>((k) async {
        if (k == 1) await gate.future;
        return k < 0 ? res.fail(const Failure.notFound()) : res.ok('v$k');
      });
      final slow = c.load(1);
      await c.load(2);
      gate.complete();
      await slow;
      expect(c.state, const ReadState<String>.ready('v2'));
      await c.load(-1);
      expect(c.state, isA<ReadFailed<String>>());
      await c.load(null);
      expect(c.state, isNull);
      await c.close();
    });
  });
}
