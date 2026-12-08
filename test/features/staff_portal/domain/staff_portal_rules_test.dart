import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_decision.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_rules.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/board_bucket.dart';

import '../staff_portal_fixtures.dart';

void main() {
  final inbox = ApprovalsInbox.fromJson(staffPortalMap('approvals_hoa'));

  test('a CRP appeal needs its decision written; the rest do not', () {
    const appeal = ApprovalItem(kind: ApprovalKind.crpAppeal, id: '5');
    const leave = ApprovalItem(kind: ApprovalKind.leave, id: '1');
    const unknown = ApprovalItem(kind: ApprovalKind.unknown, id: '2');
    expect(noteRequired(ApprovalKind.crpAppeal, approve: true), isTrue);
    expect(noteRequired(ApprovalKind.crpAppeal, approve: false), isTrue);
    expect(
      decisionReady(appeal, const ApprovalDecision(approve: true, note: ' ')),
      isFalse,
    );
    expect(
      decisionReady(appeal, const ApprovalDecision(approve: true, note: 'Ok')),
      isTrue,
    );
    expect(
      decisionReady(leave, const ApprovalDecision(approve: false)),
      isTrue,
    );
    expect(canDecide(unknown), isFalse);
    expect(
      decisionReady(unknown, const ApprovalDecision(approve: true)),
      isFalse,
    );
  });

  test('a kind the app does not know is kept, not dropped', () {
    final item = ApprovalItem.fromJson(const {
      'kind': 'something_new',
      'id': '9',
    });
    expect(item.kind, ApprovalKind.unknown);
  });

  test('filters by kind, lists the kinds present, drops a decided one', () {
    expect(kindsIn(inbox.items), [
      ApprovalKind.leave,
      ApprovalKind.tutor,
      ApprovalKind.crpAppeal,
    ]);
    expect(ofKind(inbox.items, ApprovalKind.tutor), hasLength(2));
    expect(ofKind(inbox.items, null), inbox.items);
    final first = inbox.items.first;
    final left = without(inbox, first);
    expect(left.items, hasLength(inbox.items.length - 1));
    expect(left.items.contains(first), isFalse);
  });

  test('the board: each bucket reads its figure, the share in college', () {
    const t = BoardTally(
      strength: 10,
      inNow: 6,
      out: 2,
      absent: 1,
      leave: 1,
      late: 3,
    );
    expect(
      {for (final b in BoardBucket.values) b.code: b.of(t)},
      {'in': 6, 'out': 2, 'absent': 1, 'leave': 1, 'late': 3},
    );
    expect(BoardBucket.split.fold<int>(0, (n, b) => n + b.of(t)), t.strength);
    expect(inShare(t), 60);
    expect(inShare(const BoardTally()), isNull);
  });

  test('decisions compare by value', () {
    expect(
      const ApprovalDecision(approve: true, note: 'a'),
      const ApprovalDecision(approve: true, note: 'a'),
    );
    expect(
      const ApprovalDecision(approve: true).hashCode,
      const ApprovalDecision(approve: true).hashCode,
    );
  });

  group('admissions approvals', () {
    final adm = ApprovalsInbox.fromJson(staffPortalMap('approvals_hoa_offers'));
    final live = ApprovalsInbox.fromJson(
      staffPortalMap('approvals_hoa_admissions'),
    );

    test('the four kinds parse, in the inbox order', () {
      expect(kindsIn(adm.items), [
        ApprovalKind.admOffer,
        ApprovalKind.admPlan,
        ApprovalKind.admRejection,
        ApprovalKind.admInterviewer,
      ]);
      expect(admissionsKinds.containsAll(kindsIn(adm.items)), isTrue);
      expect(kindsIn(live.items), [ApprovalKind.admInterviewer]);
      final offer = adm.items.firstWhere(
        (i) => i.kind == ApprovalKind.admOffer && !i.held,
      );
      expect(offer.scholarships.first.percent, '25.00');
      expect(offer.scholarshipPercent, '65.00');
      expect(offer.fees, isNotEmpty);
      expect(offer.dueNow, isNotNull);
      final plan = adm.items.firstWhere((i) => i.kind == ApprovalKind.admPlan);
      expect(plan.offer, isNotNull);
    });

    test('holding an offer needs its reason; approving does not', () {
      const offer = ApprovalItem(kind: ApprovalKind.admOffer, id: '7');
      const held = ApprovalItem(
        kind: ApprovalKind.admOffer,
        id: '8',
        held: true,
      );
      expect(noteRequired(ApprovalKind.admOffer, approve: true), isFalse);
      expect(noteRequired(ApprovalKind.admOffer, approve: false), isTrue);
      expect(
        decisionReady(offer, const ApprovalDecision(approve: false)),
        isFalse,
      );
      expect(
        decisionReady(
          offer,
          const ApprovalDecision(approve: false, note: 'Why'),
        ),
        isTrue,
      );
      expect(canDecline(offer), isTrue);
      expect(canDecline(held), isFalse);
      expect(
        decisionReady(held, const ApprovalDecision(approve: false, note: 'x')),
        isFalse,
      );
      expect(
        decisionReady(held, const ApprovalDecision(approve: true)),
        isTrue,
      );
      for (final k in [
        ApprovalKind.admPlan,
        ApprovalKind.admRejection,
        ApprovalKind.admInterviewer,
      ]) {
        expect(noteRequired(k, approve: false), isFalse, reason: '$k');
        expect(
          decisionReady(
            ApprovalItem(kind: k, id: '1'),
            const ApprovalDecision(approve: false),
          ),
          isTrue,
        );
      }
    });

    test('percents read as people say them', () {
      expect(percentLabel('25.00'), '25%');
      expect(percentLabel('12.50'), '12.5%');
      expect(percentLabel('0'), '0%');
      expect(percentLabel(null), '');
      expect(percentLabel('x'), '');
    });
  });
}
