import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/approvals/approvals_page.dart';

import '../../teacher/presentation/teacher_harness.dart';
import '../staff_portal_fixtures.dart';

void main() {
  final inbox = ApprovalsInbox.fromJson(staffPortalMap('approvals_hoa'));

  testWidgets('one list, oldest first; chips narrow it; a row opens', (
    t,
  ) async {
    final opened = <String>[];
    await pumpRead<ApprovalsInbox>(
      t,
      ApprovalsPage(
        onOpen: (item) async {
          opened.add(item.id);
          return true;
        },
      ),
      value: inbox,
    );
    expect(find.text('All 5'), findsOneWidget);
    expect(find.text('Noor Khan'), findsOneWidget);
    expect(find.text('Leave · 3–4 Dec · 2 days'), findsOneWidget);
    expect(find.text('Peer tutor · Wants to tutor Chemistry'), findsOneWidget);
    await t.tap(find.text('Peer tutors 2'));
    await t.pumpAndSettle();
    expect(find.text('Noor Khan'), findsNothing);
    await t.tap(find.text('Hamza Abbasi'));
    await t.pumpAndSettle();
    expect(opened, ['63']);
  });

  testWidgets('nothing waiting; no kinds at all; a failure', (t) async {
    await pumpRead<ApprovalsInbox>(
      t,
      ApprovalsPage(onOpen: (_) async => null),
      value: const ApprovalsInbox(campus: CampusRef(id: 1), kinds: ['leave']),
    );
    expect(find.text('Nothing waiting on you'), findsOneWidget);
    await pumpRead<ApprovalsInbox>(
      t,
      ApprovalsPage(onOpen: (_) async => null),
      value: const ApprovalsInbox(campus: CampusRef(id: 1)),
    );
    expect(find.text("You don't decide requests"), findsOneWidget);
    await pumpRead<ApprovalsInbox>(
      t,
      ApprovalsPage(onOpen: (_) async => null),
      failure: const Failure.forbidden(),
    );
    expect(find.text("Couldn't load approvals"), findsOneWidget);
  });

  testWidgets('a missed-assessment request is flagged; 200% text', (t) async {
    final flagged = inbox.copyWith(
      items: [inbox.items.first.copyWith(coversAssessment: true)],
    );
    await pumpRead<ApprovalsInbox>(
      t,
      ApprovalsPage(onOpen: (_) async => null),
      value: flagged,
      textScale: 2,
      dark: true,
    );
    expect(find.text('Missed assessment'), findsOneWidget);
    expect(find.byType(ApprovalsPage), findsOneWidget);
    expectNoOverflow(t);
    expect(flagged.items.single.kind, ApprovalKind.leave);
  });

  testWidgets('admissions: offers, a plan, a rejection, an interviewer', (
    t,
  ) async {
    final adm = ApprovalsInbox.fromJson(staffPortalMap('approvals_hoa_offers'));
    final opened = <ApprovalKind>[];
    await pumpRead<ApprovalsInbox>(
      t,
      ApprovalsPage(
        onOpen: (item) async {
          opened.add(item.kind);
          return null;
        },
      ),
      value: adm,
    );
    expect(find.text('All 5'), findsOneWidget);
    expect(find.text('Offers 2'), findsOneWidget);
    expect(
      find.text(
        'Offer · AS Level · first year · Class of 2029 · 65% in '
        'scholarships',
      ),
      findsOneWidget,
    );
    expect(find.text('On hold'), findsOneWidget);
    expect(
      find.textContaining('Instalment plan · Half and half'),
      findsOneWidget,
    );
    expect(
      find.textContaining('Proposed rejection · AS Level'),
      findsOneWidget,
    );
    expect(
      find.text('Wants to interview · teacher0@college.test'),
      findsOneWidget,
    );
    await t.tap(find.text('Interviewers 1'));
    await t.pumpAndSettle();
    await t.tap(find.text('Teacher0'));
    await t.pumpAndSettle();
    expect(opened, [ApprovalKind.admInterviewer]);
  });

  testWidgets('the live interviewer requests; 200% text in dark', (t) async {
    await pumpRead<ApprovalsInbox>(
      t,
      ApprovalsPage(onOpen: (_) async => null),
      value: ApprovalsInbox.fromJson(
        staffPortalMap('approvals_hoa_admissions'),
      ),
      textScale: 2,
      dark: true,
    );
    expect(find.text('Asma Abbas'), findsOneWidget);
    expect(find.text('Bilal Zindani'), findsOneWidget);
    expectNoOverflow(t);
  });
}
