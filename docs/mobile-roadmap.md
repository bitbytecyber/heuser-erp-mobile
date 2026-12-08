# Mobile app roadmap — decisions (agreed 2026-11-28)

Outcome of the design grilling for the all-roles mobile app. Terms are defined in `../GLOSSARY.md`; the app-shape decision is `adr/0001-single-role-adaptive-app.md`.

## Shape and scope

- One app, one shell per Portal (Student, Parent, Teacher, Staff, Apply); role switcher for multi-role people.
- Slices, each built, verified on simulator and shown before the next:
  0. **Baseline + Apply fixes** — verify the uncommitted Cupertino migration (`make check`), then fix the admissions contract gaps: Registration block on the tracker, `?tab=` deep links, `fetchProfile` shape (`{user, person, guardian}`), enveloped validation errors, "enrollment" wording, drop signup `username`. Registration hand-off card ("sign in with your college email", prefilled). Parent Portal appears when the applicant account gains the Parent role.
  1. **Student** — full self-service parity with web plus: own fees/challans (view + PDF), digital ID card (static card barcode), helpdesk tickets, notification inbox + preferences, account security (password, 2FA, sessions). Also, from develop (2026-11-28): **My counselling** (upcoming/past sessions with the student note; accept or reject a Commitment), **CRP** (browse, clash check, join a group, leave before its 2nd class, appeal a CRP withdrawal), **Peer Learning** (apply as tutor, answer offers, join/leave a Series, a tutor's own classes and session cancel), **Downloads** under the finance results lock (reports/transcript held until fees clear), subject-change status. **Restrictions** mirror web, applied instantly via push/socket: the student-portal 403 body carries one of four codes — `suspended`, `called_to_office`, `portal_frozen` (counsellor), `crp_blocked` (CRP Head); the overview stays readable, appeals stay open while suspended; the portal opens only when none is in force.
  2. **Parent** — built on the new SOP parent API `/api/v1/parent-portal/` (`children/`, `child/<id>/today|status|steps|timetable|results|reports(+pdf)|meetings|appeals|subject-changes|overview|leave|absences/<case>/documents`), not the old `portal/` parent views. Wards are custody-only and go read-only after withdrawal/graduation (closed after 90 days). Status banner (suspension/probation: ground, rule, start, lift condition, never the internal reason). Today shows "On college trip" (off-campus Exemption). Parent-level steps timeline; reports under the finance lock; appeals and subject changes read-only; CRP (view, appeal a withdrawal). Contact and PTM/helpdesk go to the Head of Academics' office. Push for the new `parent.*` categories (status banner, campus exit, leave, absence, schedule change, ladder step, meeting, college trip); locked categories show as "required by college policy". Fees/challans, assignments, gallery, notice board as before.
  3. **Teacher** — full parity (register marking, homework set/review, queries, quizzes, marks entry, discipline, subject-change, PTM) + on-the-go **Exemptions** (any Issuer pulls students out for a window; off-campus trips) + **counsellor** tools for staff holding that role (log/propose sessions, student and private notes, commitments, flags, portal freeze/lift, recommendations) + staff "Me" area (staff leave, payslips, own gate attendance, ID card, HR notices, HR meetings, staff complaints).
  4. **Staff** — on-the-go subset: Today KPIs, unified approvals inbox (now also leave requests incl. missed-assessment ones for the HoA, Peer Learning tutor approvals, CRP appeals), find (search → profile), announcements, attendance live board, admissions office lite, helpdesk; plus "Me". Heavy configuration (CRP setup, counsellor allocation, exemption categories, HR admin) stays on web. Built: 4A (Today, live board, approvals, find, Me), 4B (announcements read and send, admissions office lite, the Helpdesk queue read only, in Me → Office) and 4C (done 2026-12-03, slice **staff-4c-approvals**: admissions approvals in the Approvals inbox and Today's "waiting on you" count: offers approved or held, instalment plans, proposed rejections confirmed or overturned, interviewer requests; campus-scoped, only while the `admissions` switch is on; see ARCHITECTURE.md). The admissions office API behind it is campus-scoped since 2026-12-03 (**intake-campus-scope**, **scope-leaks-2**). Open for Staff: see the cards on a device (needs a cast account with an approval capability); on the web, not the phone, an offer's Return / reject-the-application and "undo approval"; backend `decide_interviewer` does not check the grant is still `requested`. Left on web from 4B: announcement attachments upload, templates, scheduling and resend; campus/class/department audiences; admissions setup, slots, booking, interviewer management, document review, offers (composing and changing figures), payments and enrolment; Helpdesk replies, status and assignment (Frappe).
- **Attendance and leave are in scope** (brought back 2026-11-28 after the backend settled them in ADRs 0002–0004). Student: standing (overall, per subject, CRP % apart), calendar, per-subject view, Excused marks naming their source (leave or the Exemption's department and reason), gate in/out today, and one Leave request (submit from tomorrow on, withdraw while pending, missed-assessment requests flagged). Parent: the same per ward from `parent-portal/child/<id>/attendance/*` (parent-level only), leave submit/cancel for any ward in custody, documents for an uninformed absence within 2 working days. Teacher: register marking (gate-first, Excused shown with cause, put a returned student back to Present). Staff: attendance live board and KPI tiles; own attendance with HR in "Me". Home screens are designed with attendance from the start; `StandingSnapshot` and the attendance parts of the aggregated home endpoints are back in the backend work.
- Deferred: phone-as-scanner (gate mode, ID verify) — not now; Ask assistant; payment gateway; tablet-specific layouts; Urdu/RTL (strings stay in slang).

## Develop pull 2026-11-28 — what changed underneath

Backend +44 / frontend +30 commits: parent portal rebuilt on SOP data (BE ADR 0003, `docs/plans/parent-portal/`), one Leave request for students and guardians on the operations leave (ADR 0003), Exemptions sharing the Excused state (ADR 0002), CRP as its own programme with its own attendance % (ADR 0004), counselling with portal freeze, Peer Learning, results download lock, gate-first register, HR portal. Terms: backend `CONTEXT.md`. Effects on this plan are folded into the slices above. Attendance and leave brought back into scope by the owner the same day.

## Platform rules

- iOS + Android phones, portrait first. White-label code; branding and theme from `site-branding` / `mobile_theme`; per-school builds.
- Disabled modules vanish (flags re-read on launch and resume; `503 module_disabled` closes the screen gracefully).
- Push: full FCM/APNs plumbing with deep links, activated when Firebase files are supplied; inbox + WebSocket meanwhile.
- No in-app payment: ledger → challan PDF → pay at bank.
- All existing CI gates stay (`make check`, 300-line files, coverage, goldens + Widgetbook per DS component, real fixtures).

## Performance

- Budgets: cached cold start < 1.2 s; first launch < 2.5 s; revisited screen < 100 ms from cache; endpoint server p95 < 250 ms with constant query count; no dropped frames (60/120 Hz).
- Loading: cache-first with quiet refresh; layout-exact skeletons only without cache, no full-screen spinners; optimistic low-risk actions; progressive sections; prefetch likely next screens and on press-down.
- Instrumentation: debug start-up/screen timings, Firebase Performance once configured; backend query-count tests for every mobile endpoint.
- Backend work: one aggregated `…/home/` endpoint per Portal (Student done: `GET /api/v1/student-portal/home/`, which returns the restriction only, with 200, while one is in force); persisted `StandingSnapshot` updated on register marking and day close; N+1 fixes + windowing/pagination on every mobile-touched endpoint; Cache-Control + Redis for branding/flags/abilities; avatar thumbnails (64/128/256 WebP) with stable time-bucketed signed URLs; gunicorn gthread 3×4 and Redis sessions (flagged for deploy review).
- Done 2026-12-03/04:
  - **intake-campus-scope** (2026-12-03): follow-ups N+1 fixed; the application list and admissions dashboard keep a constant query count (test).
  - **perf-backend** (2026-12-04): N+1s fixed in the admissions board, work list, payments and teacher availability (constant counts, `intake/tests/test_query_counts.py`); the staff-portal home and approvals were already constant. The teacher homework detail `GET /api/v1/homework/{id}/` no longer writes (test added; student side done 2026-11-30). ETag/304 on the six launch reads (portal homes, `site-branding/`, `me/feature-flags/`, `me/abilities/`) with the app's `EtagInterceptor`. Abilities group-sync runs only after a role or group change.
- Open:
  - Deploy review, listed not changed: gunicorn gthread 3×4 (check Postgres `max_connections` and thread safety); Redis sessions (`cached_db`); signed, bucketed avatar thumbnails (needs a migration and backfill); `UserViewSet.logged_in_users` should read `usersessions` instead of decoding every session.
  - The group-sync mark lives in the Django cache: shared in production (Redis), per process on a local-memory cache (a role change can lag up to 1 hour there).
  - The ETag cache is in memory only; persisting it would let a cold start revalidate too.
  - The staff-portal home's `as_of` changes every second, so it rarely gets a 304; dropping it from the home is the owner's call.
  - No parent-portal aggregated home yet (nothing to tag).
  - Windowing/pagination, `StandingSnapshot`, Cache-Control + Redis for branding/flags/abilities: not started in this round.
- Backend fixes from audit: Registration must invite guardians with real emails; guardian email matching case-insensitive; `library/my-loans` overdue count bug.
- Backend follow-ups found in the 2026-12 slices: the ID-card read (`idcards/services/context.py` `ensure_student_token`) writes a barcode on GET (use the `backfill_idcard_tokens` command instead); `academic_ops.ensure_meetings` is not in dev's beat schedule.

## Quality

- Done 2026-12-04, **quality-pass**: Teacher and Student portals checked on iOS and Android, light at default text size and dark at the largest. Large-text layouts fixed (DayStrip, WeekBand, timetable and result rows, ID number, sign-in row; DS `HButton` min-height, `HListTile` at accessibility sizes, `HAvatar` initials). Inbox and ID-card gate spinners replaced with skeletons. 9 counts moved to slang plurals. Inbox empty text no longer uses applicant wording.
- Open:
  - Parent portal not yet seen on a device (`castcheck.py` now accepts the `parent.*` cast logins, so a later pass can sign in as one).
  - Staff portal not yet seen on a device: no cast account holds a staff role; the 4C admissions approval cards are proven by widget tests only.
  - Content scrolls under the status bar with no backdrop.
  - Row overflow at large text may also exist in parent rows and homework cards (not reached).
  - iOS tab labels truncate at the largest text size.
  - Me wording: "Help & account" vs "Account", "Password & security" vs "Security".
  - The "Parent meetings" row was seen once and not investigated.
  - Apply portal: still a full-screen spinner, and hard-coded social sign-in error strings.

## Design

- Direction chosen 2026-11-29: **Scorecard**. A brand-filled scoreboard band holds the overall % with the requirement lines and now/next. Below it, a batting-card table of subjects shows held, present and %. Brief: `.impeccable/surfaces/presentation-pages-student-home-page-dart-*.md`; sketch: `.impeccable/mocks/decision/scorecard.html`. `DESIGN.md` is rewritten from the built screen. Keep the `heuser_ds` architecture (tokens, remote presets, no Material, contrast tests).
- One primary colour drives the theme: `HBrandScheme` derives every brand role, light and dark, from a single colour (`kHeuserPrimary` = maroon `#881A21`). The backend `mobile_theme` accepts `primary` (and optional `accent`) per preset, so the college can restyle the app without a release. Navy is not a brand surface colour.
- Language: English, everything through slang.

## Working agreement

- No commits or pushes unless explicitly asked. Every backend change listed for review.
