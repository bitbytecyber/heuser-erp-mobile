import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_decision.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/approvals/decide_cubit.dart';
import 'package:mocktail/mocktail.dart';

import 'staff_portal_fakes.dart';

void main() {
  setUpAll(registerStaffPortalFallbacks);
  late MockStaffPortalRepository repo;
  setUp(() => repo = MockStaffPortalRepository());

  const leave = ApprovalItem(kind: ApprovalKind.leave, id: '16');
  const appeal = ApprovalItem(kind: ApprovalKind.crpAppeal, id: '5');
  const staff = ApprovalItem(kind: ApprovalKind.staffLeave, id: 'u');

  blocTest<DecideCubit, DecideState>(
    'approving sends the trimmed note and finishes',
    setUp: () =>
        when(() => repo.decide(any(), any()))
            .thenAnswer((_) async => res.ok(null)),
    build: () => DecideCubit(repo, leave),
    act: (c) async {
      c.note('  seen the email ');
      await c.decide(approve: true);
    },
    verify: (c) {
      expect(c.state.done, isTrue);
      verify(
        () => repo.decide(
          leave,
          const ApprovalDecision(approve: true, note: 'seen the email'),
        ),
      ).called(1);
    },
  );

  blocTest<DecideCubit, DecideState>(
    'a CRP appeal without a decision is not sent',
    build: () => DecideCubit(repo, appeal),
    act: (c) => c.decide(approve: false),
    expect: () => [const DecideState(checked: true, tried: false)],
    verify: (_) => verifyNever(() => repo.decide(any(), any())),
  );

  blocTest<DecideCubit, DecideState>(
    'a refusal keeps the note and clears the send',
    setUp: () => when(() => repo.decide(any(), any())).thenAnswer(
      (_) async => res.fail(const Failure.forbidden(message: 'HoA only')),
    ),
    build: () => DecideCubit(repo, leave),
    act: (c) async {
      c.note('x');
      await c.decide(approve: true);
    },
    verify: (c) {
      expect(c.state.sending, isFalse);
      expect(c.state.done, isNull);
      expect(c.state.failure, isA<Forbidden>());
      expect(c.state.note, 'x');
    },
  );

  blocTest<DecideCubit, DecideState>(
    'a short balance asks before approving anyway',
    setUp: () {
      when(() => repo.decide(staff, const ApprovalDecision(approve: true)))
          .thenAnswer(
            (_) async =>
                res.fail(const Failure.conflict(message: '2 days short')),
          );
      when(
        () => repo.decide(
          staff,
          const ApprovalDecision(approve: true, force: true),
        ),
      ).thenAnswer((_) async => res.ok(null));
    },
    build: () => DecideCubit(repo, staff),
    act: (c) async {
      await c.decide(approve: true);
      expect(c.state.short, '2 days short');
      expect(c.state.failure, isNull);
      c.keepPending();
      expect(c.state.short, isNull);
      await c.decide(approve: true);
      await c.decide(approve: true, force: true);
    },
    verify: (c) => expect(c.state.done, isTrue),
  );

  blocTest<DecideCubit, DecideState>(
    'a conflict on a decline is an ordinary failure',
    setUp: () =>
        when(() => repo.decide(any(), any()))
            .thenAnswer((_) async => res.fail(const Failure.conflict())),
    build: () => DecideCubit(repo, staff),
    act: (c) => c.decide(approve: false),
    verify: (c) {
      expect(c.state.short, isNull);
      expect(c.state.failure, isA<Conflict>());
    },
  );

  blocTest<DecideCubit, DecideState>(
    'nothing more is sent once decided',
    setUp: () =>
        when(() => repo.decide(any(), any()))
            .thenAnswer((_) async => res.ok(null)),
    build: () => DecideCubit(repo, leave),
    act: (c) async {
      await c.decide(approve: false);
      await c.decide(approve: true);
    },
    verify: (c) {
      expect(c.state.done, isFalse);
      verify(() => repo.decide(any(), any())).called(1);
    },
  );

  const offer = ApprovalItem(kind: ApprovalKind.admOffer, id: '7');
  const heldOffer = ApprovalItem(
    kind: ApprovalKind.admOffer,
    id: '8',
    held: true,
  );

  blocTest<DecideCubit, DecideState>(
    'an offer is approved without a note',
    setUp: () =>
        when(() => repo.decide(any(), any()))
            .thenAnswer((_) async => res.ok(null)),
    build: () => DecideCubit(repo, offer),
    act: (c) => c.decide(approve: true),
    verify: (c) {
      expect(c.state.done, isTrue);
      expect(c.missingNote(c.state), isFalse);
      verify(() => repo.decide(offer, const ApprovalDecision(approve: true)))
          .called(1);
    },
  );

  blocTest<DecideCubit, DecideState>(
    'holding an offer needs the reason, then holds it',
    setUp: () =>
        when(() => repo.decide(any(), any()))
            .thenAnswer((_) async => res.ok(null)),
    build: () => DecideCubit(repo, offer),
    act: (c) async {
      await c.decide(approve: false);
      expect(c.missingNote(c.state), isTrue);
      c.note(' Check the slip ');
      await c.decide(approve: false);
    },
    verify: (c) {
      expect(c.state.done, isFalse);
      verify(
        () => repo.decide(
          offer,
          const ApprovalDecision(approve: false, note: 'Check the slip'),
        ),
      ).called(1);
    },
  );

  blocTest<DecideCubit, DecideState>(
    'an offer already on hold cannot be held again',
    build: () => DecideCubit(repo, heldOffer),
    act: (c) async {
      c.note('again');
      await c.decide(approve: false);
    },
    verify: (c) {
      expect(c.state.done, isNull);
      verifyNever(() => repo.decide(any(), any()));
    },
  );

  blocTest<DecideCubit, DecideState>(
    'admissions off while deciding: the failure is shown, nothing done',
    setUp: () => when(() => repo.decide(any(), any())).thenAnswer(
      (_) async =>
          res.fail(const Failure.moduleDisabled(code: 'module_disabled')),
    ),
    build: () => DecideCubit(repo, offer),
    act: (c) => c.decide(approve: true),
    verify: (c) {
      expect(c.state.failure, isA<ModuleDisabled>());
      expect(c.state.sending, isFalse);
      expect(c.state.done, isNull);
    },
  );
}
