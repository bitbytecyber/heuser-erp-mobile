import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/crp_rules.dart';

import '../student_fixtures.dart';

void main() {
  final crp = crpFixture('crp');
  final active = crp.mine.firstWhere((p) => p.status == 'active');
  final gone = crp.mine.firstWhere((p) => p.status == 'withdrawn');

  group('CRP', () {
    test('slot labels', () {
      expect(
        slotLabel(crp.open.first.groups.first.slots.first),
        'Wed 09:00–10:00 · R102',
      );
      expect(
        slotLabel(
          const CrpSlot(weekday: 4, startsAt: '14:00:00', endsAt: '15:00:00'),
        ),
        'Fri 14:00–15:00',
      );
    });

    test('leaving: only a live place the server still lets go', () {
      final late = crp.mine.firstWhere(
        (p) => p.crpName == 'Debating & public speaking',
      );
      expect((canLeavePlace(active), leaveClosed(active)), (true, false));
      expect((canLeavePlace(late), leaveClosed(late)), (false, true));
      expect((canLeavePlace(gone), leaveClosed(gone)), (false, false));
      // A row without can_leave parses to false.
      final bare = CrpPlace.fromJson(const {'id': 1, 'status': 'active'});
      expect((bare.canLeave, leaveClosed(bare)), (false, true));
    });

    test('live places and the appeal window', () {
      expect(isLivePlace(active), isTrue);
      expect(isLivePlace(gone), isFalse);
      expect(canAppeal(gone, DateTime(2026, 11, 29)), isTrue);
      expect(canAppeal(gone, DateTime(2026, 12, 2, 20)), isTrue);
      expect(canAppeal(gone, DateTime(2026, 12, 3)), isFalse);
      expect(canAppeal(active, DateTime(2026, 11, 29)), isFalse);
      final appealed = gone.copyWith(
        withdrawal: gone.withdrawal!.copyWith(
          appeal: const CrpAppealRow(id: 1, status: 'pending'),
        ),
      );
      expect(canAppeal(appealed, DateTime(2026, 11, 29)), isFalse);
      expect(
        canAppeal(
          gone.copyWith(withdrawal: gone.withdrawal!.copyWith(appealBy: null)),
          DateTime(2026, 11, 29),
        ),
        isFalse,
      );
    });

    test('refusal kinds from the captured checks', () {
      expect(refusalOf(crpCheckFixture('crp_check_ok')), isNull);
      expect(refusalOf(crpCheckFixture('crp_check_clash')), CrpRefusal.clash);
      expect(refusalOf(crpCheckFixture('crp_check_full')), CrpRefusal.full);
      expect(
        refusalOf(crpCheckFixture('crp_check_withdrawn')),
        CrpRefusal.other,
      );
      expect(
        refusalOf(const CrpCheck(code: 'window_closed')),
        CrpRefusal.windowClosed,
      );
    });

    test('places: live first, then appealable, then the rest', () {
      const left = CrpPlace(id: 9, status: 'left');
      final ordered = placesInOrder([
        left,
        gone,
        active,
      ], DateTime(2026, 11, 29));
      expect(ordered.map((p) => p.id), [active.id, gone.id, 9]);
    });
  });

  group('Peer Learning', () {
    final peer = peerFixture('peer_learning');

    test('class schedule and session labels', () {
      final s = classSchedule(peer.teaching.single);
      expect(s, (
        series: true,
        day: 'Thursday',
        time: '14:00–15:00',
        from: '3 Dec',
        to: '17 Dec',
      ));
      expect(
        sessionLabel(peer.teaching.single.upcoming.first),
        'Thu 3 Dec, 14:00–15:00',
      );
      expect(sessionLabel(const PeerSessionRow(id: 1, date: 'x')), 'x, –');
    });

    test('upcoming and cancelled sessions merge in date order, once', () {
      final c = peer.teaching.single;
      expect(sessionsInOrder(c).map((s) => (s.date, s.cancelled)), [
        ('2026-12-03', false),
        ('2026-12-10', true),
        ('2026-12-17', false),
      ]);
      final dup = c.copyWith(
        upcoming: [...c.upcoming, c.cancelledSessions.single],
      );
      expect(sessionsInOrder(dup), hasLength(3));
      expect(sessionsInOrder(const PeerClassRow(id: 1)), isEmpty);
    });

    test('offers, withdrawable and approved posts', () {
      expect(openOffers(peer.approvals).single.subject, 'Chemistry');
      expect(
        approvedTutoring(peer.approvals).single.subject,
        'Computer Science',
      );
      expect(peer.approvals.where(canWithdrawApproval).map((a) => a.subject), [
        'Chemistry',
      ]);
    });

    test('class form checks', () {
      final today = DateTime(2026, 11, 29, 10);
      const room = RoomOption(id: 1, name: 'R1', capacity: 5);
      expect(
        checkClassForm(
          approval: 1,
          title: 'T',
          period: 1,
          room: room,
          startsOn: DateTime(2026, 12, 4),
          until: null,
          capacity: 5,
          today: today,
        ),
        isEmpty,
      );
      expect(
        checkClassForm(
          approval: null,
          title: ' ',
          period: null,
          room: null,
          startsOn: DateTime(2026, 11, 28),
          until: null,
          capacity: 0,
          today: today,
        ),
        {
          'approval': ClassFormProblem.pickSubject,
          'title': ClassFormProblem.needsTitle,
          'period': ClassFormProblem.pickPeriod,
          'room': ClassFormProblem.pickRoom,
          'starts_on': ClassFormProblem.pickDate,
          'capacity': ClassFormProblem.badCapacity,
        },
      );
      expect(
        checkClassForm(
          approval: 1,
          title: 'T',
          period: 1,
          room: room,
          startsOn: DateTime(2026, 12, 4),
          until: DateTime(2026, 12, 2),
          capacity: 9,
          today: today,
        ),
        {
          'until': ClassFormProblem.endBeforeStart,
          'capacity': ClassFormProblem.overRoom,
        },
      );
    });
  });
}
