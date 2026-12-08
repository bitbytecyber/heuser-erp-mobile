import 'dart:convert';
import 'dart:io';

/// Raw JSON captured from the test API on 2 Dec 2026, evening (no gate
/// events yet that day): as the Head of Academics `academics.hoa@heuser.test`
/// (`home_hoa` — the board, the register, two leave requests, two tutor
/// applications and a CRP appeal waiting; `approvals_hoa`; `board_absent`,
/// the A2 Level students not in, cut to five; `tutor_facts` for application
/// 63; `search` for "rizvi"; `student_360` — Ali Rizvi with the profile,
/// discipline (not shown to her) and fees sections; `standing`), as the Dean
/// `dean@heuser.test` (`approvals_dean` — leave and tutors, no CRP appeal),
/// as the admission manager `am@heuser.test` (`home_admissions` — admissions
/// only) and as the registration officer (`standing_forbidden`, a 403).
Object? staffPortalJson(String name) => jsonDecode(
  File('test/fixtures/staff_portal/$name.json').readAsStringSync(),
);

/// [staffPortalJson] as a map.
Map<String, dynamic> staffPortalMap(String name) =>
    staffPortalJson(name)! as Map<String, dynamic>;
