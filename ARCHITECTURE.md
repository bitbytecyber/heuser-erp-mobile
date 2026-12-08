# Architecture

How the app is put together, in the order things happen. The rules behind the
choices are in `.claude/rules/*.md`; this document explains the moving parts.

## 1. Layers

```
presentation   pages, widgets, blocs/cubits          (lib/features/*/presentation, lib/app)
domain         entities, abstract repositories, pure rules   (lib/features/*/domain)
data           Dio apis, DTOs, repository impls, caches      (lib/features/*/data)
core           env, network, auth token, connectivity, storage, format, i18n (lib/core)
heuser_ds      tokens, presets, H* components (packages/heuser_ds)
```

Dependencies point downwards only. A widget talks to a bloc; a bloc talks to
an abstract repository; a repository talks to an api; only an api touches
`Dio`. Every async boundary returns `Result<T>` (`Either<Failure, T>`).

The intake payloads are the contract shared with the web portal, so their
freezed DTOs (`features/applications/data/models`) are used directly by blocs
and widgets. App-side domain types exist only where the app adds logic:
`FormDraft`, `FormError`, `DocRow`, `CachedDraft`, `Failure`, `PendingFlow`.

## 2. Bootstrap

`lib/main_<flavor>.dart` → `bootstrap(flavor)`:

1. `WidgetsFlutterBinding` + `FlutterNativeSplash.preserve()`.
2. `AppEnv.fromDefines()` reads `--dart-define-from-file=env/<flavor>.json`.
3. `configureDependencies(env)` registers `AppEnv` by hand, then injectable
   builds the graph from `app/di/modules/core_module.dart` (Dio with its
   interceptors, token store, connectivity, apis, repositories, caches).
4. `ConnectivityService.initialize()`, user agent, `runApp(HeuserApp)`.

`HeuserApp` (`app/app.dart`) owns the root blocs: `ThemeCubit` (branding
cache → remote `mobile_theme` → user preference) and `AuthBloc` (`started`
restores the session with a 6 s budget). The native splash is removed on the
first non-`unknown` auth state; `GoRouter.redirect` is the pure
`authRedirect(state, location)` so every route change re-checks the session.

## 3. Networking

One `Dio` from `DioFactory`. Interceptor order is load-bearing:

```
SessionTokenInterceptor → TruncatingLogInterceptor (debug) → EtagInterceptor →
TransientRetryInterceptor (GET + transport errors only) → NetworkErrorInterceptor
```

`EtagInterceptor` (`core/network/interceptors/etag_interceptor.dart`) makes the
launch reads conditional. The backend tags six GETs with an `ETag` (a hash of
the body) and `Cache-Control: private, no-cache`: the student-portal,
my-teaching and staff-portal homes, `site-branding/`, `me/feature-flags/` and
`me/abilities/` (`heusererp_backend/conditional_get.py`, per view, not
site-wide). The interceptor remembers each tagged answer in memory (an LRU of
64, keyed by the session token the request carried and the URL), sends
`If-None-Match` next time, and turns a `304` into a `200` with the remembered
body, so callers and `safeCall` never see a 304. It sits after the token
interceptor (it keys on that token, so one account never gets another's copy)
and before retry and error classification (a 304 is never an error). The cache
is not persisted: a cold start downloads in full. The staff-portal home carries
`as_of` to the second, so it rarely revalidates.

Dio keeps the default `validateStatus`; `safeCall()` turns any
`DioException` into a `Failure` via `FailureMapper` (admissions
`{code, detail, details}` → `Failure.validation` with `missing`; `503
module_disabled` → `Failure.moduleDisabled`). The allauth datasource is the
only caller reading 401/409/410 bodies as data.

A `/api/v1` 401, or a 403 whose body says `UNAUTHENTICATED`, is a dead
session only when the token the request carried equals the current token
(`AuthSignals.onSessionRejected`). Nothing is retried after a 401/403.

## 4. Auth state machine

`AuthRepositoryImpl` is split into parts: `_AuthTransitions` (a lock and the
credential-swap window so a rotated token never races a request),
`_SocialFlows` (Google / Apple → precheck → applicant signup → provider
token) and `_AccountFlows` (login, signup, codes, passwords). It emits
`SessionEvent`s; `AuthBloc` folds them into

```
unknown → unauthenticated(reason) | pending(flow, email) | authenticated(user, abilities, portal, fromSnapshot)
```

`Abilities.portal` (`adm_apply.use` → applicant, `dashboard.view_student` →
student) picks the shell. A session snapshot (`SessionSnapshotStore`) lets a
cold start work offline; abilities refresh on resume after 10 minutes.

Per-page auth actions run in an `AuthActionCubit` (idle / busy / failed /
needsChoice / done) created by the route.

## 5. Routing and shells

`app/router/routes.dart` (+ `routes_applicant.dart`, both parts of one
library) declares typed go_router routes. The applicant portal is a
`StatefulShellRoute` with three branches (Applications, Notifications,
Profile); `ApplicantShellRoute.builder` provides the shell-scoped
`ApplicationsBloc` so the list and the nested `/apply/:id` page share it.
Blocs are created in route builders, never registered in GetIt.

**Portals.** A portal is a `PortalShellSpec` (`app/router/shells/portal_shell_spec.dart`): its tabs as
data, drawn by `PortalShell` over the branch navigator. `Abilities.portals` lists every portal the account
holds (from `portals.routes` and the capabilities); `AuthState.portal` is the one on screen. A person with
several (a parent who applied, a parent who is staff) switches in Me (`PortalSwitch` →
`AuthEvent.portalSwitched`); the choice is remembered per user (`PortalChoiceStore`) and the redirect sends
any location under another portal's root home.

**Parent portal.** `WardCubit` (session scope, beside the applicant's blocs) holds the Guardian's Wards and
the one on screen (remembered across launches). Per-Ward routes build inside `WardScope`, keyed by the
Ward, so switching child rebuilds every bloc. `WardsRepository.ward(id)` returns a `WardRepository` that
implements the student screens' narrow sources (`AttendanceRepository`, `WeekSource`, `RecordsSource`,
`LeaveSource`, `PdfSource` in `shared/student_record/domain/student_sources.dart`), so the student's blocs and
widgets draw a Ward's data unchanged; read-only parent screens share one generic `WardReadCubit<T>`.

**Teacher portal.** `PortalShellSpec.teacher` (Today · Classes · Homework · Inbox · Me) opens for
`dashboard.view_teacher` / `my_section.view` or the `teacher` portal code. Today is one read,
`TeachingRepository.fetchHome` → `my-teaching/home/` (`assessment_ops/api_teaching.py`), cache first: the
day's classes and the next one this week, the registers of those classes the teacher may mark (`null`
without a marking role), the homework with hand-ins waiting and the question counts; the campus comes from
the cached `TeachingContextStore` beside it. Whether a class is the teacher's to mark is the server's
`your_role` on each register row (`adm`, `marker` or `null`), never a match on the rota's marker name. The
teacher's view of a student adds the A-Level attendance standing
(`academic-ops/students/{id}/attendance/standing/`, a student they teach) drawn with the shared
`SubjectsCard`; the 360's K-12 attendance figures are left out. Reads never write on the server: an ended
class's unmarked rows show their starting state and Celery beat writes them. Classes reuses the student's `TimetablePage` through the shared
`WeekSource` (the repository maps `MyWeek` to `TimetableWeek`). The register (`RegisterBloc`) is a form
state over the server's register: the draft marks, the two times and a send status. Writes are never
retried by Dio: the bloc writes each submission to the outbox (`RegisterRepository.keepPending`, the drafts
folder) before sending, sends one at a time (`sequential()`), keeps it on a connectivity or server failure
and sends again when the connection is back or the page reopens, and drops it once the server answered
(yes, or a rule it refuses). A submission is only the marks that differ from where each row stands, so a
repeat after a lost answer is harmless. Its rules (`domain/register_rules.dart`, `register_times.dart`)
mirror `academic_ops/services/register.py`. Generic cache-first reads use `lib/shared/read` (`ReadCubit<T>`,
`ReadPage<T>`, also the parent portal's); the notice board is `lib/shared/notices`; the homework question
DTO and api are `lib/shared/homework_questions`.

**Teacher portal, the rest of the teaching work (2A).** Marks and quizzes, discipline, subject changes, parent
meetings, peer learning and Exemptions live in `features/teacher` beside part 1 and are reached from Me →
Teaching work (each row only for an account that may use it: a capability from `me/abilities`, plus the
`discipline` / `communication` module switch from `me/feature-flags`); Marks also from the Classes band, and
Today surfaces what needs action (marks to enter, a section returned, marks still on the phone, meeting requests
a guardian made). The routes are `routes_teacher_marks|cases|people.dart`, imported through the
`features/teacher/teacher_work.dart` barrel. *Marks* (`SittingBloc`) mirror `assessment_ops/services/core.py`
(`domain/marks_rules.dart`): a section's marks change while its sheet is not sent or after it is returned, an
excused mark is the Head of Academics' alone, `zero` is Absent; the pad (`HKeypad`) refuses a key that would go
above the maximum or past two decimals. Every key is kept in the marks outbox at once, a quiet send follows two
seconds after "Next", only rows that differ from the server go (`sequential()`), a connection failure stays queued,
a rule refusal is shown on the row the server names. The two outboxes (registers and marks) are one generic
`core/storage/json_outbox.dart` (`JsonOutbox<T>`: one entry per key, writes queued; `flush` sends each entry
through a `SerialRunner` shared with the open page, drops what the server took, keeps a rule refusal marked
`refused` and skips it until its page opens). `OutboxSyncCubit` (created by `OutboxSyncScope` in the teacher
shell) flushes both on start, on resume and when the connection comes back; Today and the sign-out warning read
its counts (`ProfilePage.unsentWarning`, worded by `unsentLine`). Forms that send once share `DraftFormCubit<D,R>`
and `FormSheet`; detail actions share `ActionCubit<T>`; a read that depends on a choice (a student's subject
options or guardians, an Exemption's preview) is a `LookupCubit<K,T>`. Exemptions follow
`academic_ops/services/exemptions.py` and ADR 0002: Issuers only (`exemption.issue`), one of their departments,
a check (`preview/`, writes nothing) before an assessment clash needs "Pull them out anyway"; "Came back" releases
one student, End early all; in the register an exempted student is Excused with the cause and "Came back" marks
Present (part 1's register).

**Staff features several portals compose (2B): counselling and the staff Me area.** Counselling
(`features/counselling`) and a member of staff's own HR area (`features/staff_self`: leave, payslips, gate
attendance, the staff card, HR notices and meetings, staff complaints for HR) are features of their own, not
part of `features/teacher`, because the Staff portal (slice 4) needs the same screens: a counsellor or an
office member who does not teach has leave, payslips and a card too. They are closed like a portal feature
(`scripts/check-imports.sh`: no other feature imports their `data/` or `presentation/`, and the portal features
never import them at all); only the app layer wires them in. The Teacher portal does so from the router:
`TeacherMeRoute` builds `CounsellingMeLinks` (only with `counselling.view`) and `StaffMeLinks` (each row only
while its module switch is on: leave needs `staff_leave` and `portal`, since `me/leave-*` sit in the `portal`
app; payslips `payroll`; the card `id_cards`; complaints need `hr_complaint.view`) and hands them to
`TeacherMeLinks(more: …)`, which draws them after Teaching work without knowing what they are. The routes are
`routes_work_counselling*.dart`, `routes_work_staff.dart` and `routes_work_complaints.dart` under `/work/…`, a path
no portal owns, so the Teacher and the Staff portal's Me push the same routes (`WorkMyLeaveRoute`,
`WorkCounsellingRoute`…); they are imported through each feature's barrel (`counselling.dart`, `staff_self.dart`).
The campus their endpoints ask for comes from `shared/campus/CampusSource`, bound in `StaffModule` to
`app/di/PortalCampusSource`: a teacher's is their teaching year's (`TeachingContextStore`, as before), anyone
else's the campus of their first role that names one, read from the account's abilities with no network.
*Counselling* mirrors `subject_change/api.py` and `services/counselling.py`: my students (the Head of
Counselling's: everyone allocated) with search and quick filters, a student's standing and history, log a held
session (up to 30 days back) or propose one (`check/` first; a class clash must be confirmed, which excuses
the class), mark held, missed or cancelled, commitments (closed kept or broken once accepted and due, or
dropped), Counselling flags (raise and clear with a note), Portal freeze and lift (the form says what the
student will see and asks once more before sending; the reason is internal), recommendations (the Head of
Academics may decline with a reason), notes shared with me and sharing a private note. The student note and
the private note are separate fields and separate cards everywhere, the private one marked with a lock and
who reads it; a viewer the server does not let read it sees "not shared with you". Student-level actions run
in `StudentCaseCubit`, which updates the row from each answer so the 473-student list is not re-read per
action. *Staff Me* mirrors the web's My leave (balances, requests, apply, withdraw while pending, the 90-day
and half-day rules, the balance of the type picked), My payslips (released only; PDF through the system viewer
like the student's challans), My attendance with HR (`hr/me/?month=`, month by month), the staff card (the
student card's face, now `shared/widgets/IdCardFaceView`, kept for the gate offline) and HR notices and
meetings; complaints (list, record, file) follow the HR portal for whoever holds HR's capability. The generic
form pieces both features share with the teacher's 2A screens moved to `lib/shared/forms` (`DraftFormCubit`,
`FormSheet` with an optional `confirm` and `lead`, `ActionCubit`, `LookupCubit`) and `lib/shared/widgets`
(`WorkRow`, `CappedText`, `TallyStrip`). A route `$extra` stays the typed object it was pushed as: go_router
stores extras with the route and reads them back when the platform restores a route (Android recreating the
activity after a text-size change), and `InMemoryExtraCodec` (`app/router/extra_codec.dart`) hands back the same
object instead of its JSON.

**Staff portal (4A).** `Portal.staff` opens for office and leadership staff: an account whose roles give the
server's `admin` portal code (every office role does; the backend has no `staff` code) and that holds at least one
of `Abilities.staffCapabilities` — what some Staff screen needs and the teacher role never grants
(`att_leave.view|decide|approve`, `att_gate.view`, `att_absence.view`, `att_report.daily`, `peer_learning.decide`,
`crp.view|appeal`, `leave_request.respond`, `adm_application.view`, `exemption.issue`, `dashboard.view_admin`,
`dean_portal.view`, `hr_portal.view`). So the Head of Academics, the Dean, the ADM, gate staff, admissions, HR,
accounts, the CRP Head and counsellors get it; a teacher who also holds an office role (an admission manager who
teaches) sees both portals in the switcher and opens on the server's default (`admin`, as the web does); a teacher
who only interviews applicants or marks registers (an `admin`-portal role with none of those capabilities) keeps the
Teacher portal alone. `PortalShellSpec.staff`: Today · Approvals · Find · Inbox · Me (the inbox stays a tab because
every push link lands there, as in the other portals). The feature is `features/staff_portal`, closed like the other
portal features (`check-imports.sh`). Reads are three aggregated endpoints built for it
(`academic_ops/api_staff_portal.py`, `services/staff_portal.py`, `services/staff_approvals.py`; constant query
counts, writes nothing): `staff-portal/home/` (the campus; the attendance live board for `att_gate.view`,
`att_absence.view` or `att_report.daily`; the register so far; the approvals waiting, by kind; the admissions
office's day while the `admissions` switch is on for `adm_application.view`; each part `null` for whoever may not
see it), `staff-portal/board/?bucket=&group=` (the students behind one figure) and `staff-portal/approvals/` (one
list, oldest first). The campus is the caller's own unless sent. *The live board* is gate-first: in = last allowed
gate event today is an entry, left = an exit, not in = no entry (on leave when an approved Leave request covers
today), late = a current Late mark today (apart, may be in or gone); groups are homeroom sections, else programmes.
Today draws it in the band (`HSplitBar`, the figure in college now, a chip per bucket opening `BoardListPage`) and
by programme. *Approvals* lists only what the person decides, by the rule each decide endpoint applies: Leave
requests (ADR 0003) for the Head of Academics and the Dean, a Missed-assessment request (`covers_assessment`) for
the Head of Academics alone; Peer Learning tutor applications (`peer_learning.decide`; a subject teacher decides
theirs in the Teacher portal); open CRP appeals (`crp.appeal`); HR leave requests (`leave_request.respond`, switch
`staff_leave`), never the person's own; and, while the `admissions` switch is on (4C, `services/staff_approvals_admissions.py`),
what the web's Admissions → Approvals page lists at the campus: offers waiting (`adm_offer`, `adm_offer.approve`: approve
at `intake/offers/{id}/decide/`, or hold with the reason the Admission Manager is told at `…/hold/`; a held offer can only
be approved; the card shows level and cycle, version, scholarships with reasons and total, due now, monthly, each fee after
scholarships, condition, reply-by, and the hold or "asked again" note; the figures are edited on the web), instalment plans
proposed (`adm_plan`, `adm_offer.approve`, `…/plans/{id}/decide/`), proposed rejections (`adm_rejection`,
`adm_application.reject_confirm`, confirm or overturn at `applications/{id}/decide-rejection/`) and interviewer requests
(`adm_interviewer`, `adm_interviewer.approve`, `interviewers/{id}/decide/`). With the switch off they are left out of the
list and Today's counts, and the other kinds carry on. The server lists them only at campuses where the person holds
the kind's capability (`intake/services/campus_scope.py`), at a constant query count, and they count towards Today's
"waiting on you". The sheet (`DecideSheet`, `DecideCubit`) says what each answer does, takes
the note (internal for leave, the family's reading for a CRP appeal, where it is required) and posts to the web's
own endpoint for the kind. Each kind has two answers: an offer Approve or Hold (the reason is required to hold; a held
offer shows Approve only), a rejection Confirm or Overturn, a plan or interviewer request Approve or Decline; which
answers an item takes and when a note is needed are pure rules in `domain/approval_rules.dart` (`canDecline`,
`noteRequired`, `decisionReady`); HR leave that would take a balance below zero comes back 409 and offers "Approve
anyway" (`force`). A decided item leaves the list at once and the list is read again. *Find* searches
`students/summary/` (scoped to the person's campuses by the server) and opens a read-only profile: the 360's
identity, contact, guardians and, where the viewer may see them, discipline and fees (`StudentBrief`, now in
`shared/student_record` beside the teacher's use of it), plus the attendance standing when they may read it (a 403
leaves that card out). *Me* composes `staff_self` and counselling exactly as Teacher → Me does (`_staffLinks`, the
same `/work` routes), then help, notifications (the teacher's categories) and security.

**Staff portal (4B): announcements, the admissions office lite, the Helpdesk queue.** These are occasional office
work rather than an at-a-glance figure, so they sit in Me → *Office* (first section, above the person's own HR rows)
instead of a sixth tab; Today's admissions card links to the office (*Open*). Each row shows only when the module and
the person allow it: *Announcements* needs `announcement.view` and the `communication` switch (the web's menu gate;
the backend's `notifications` app has no switch), writing needs `announcement.add` plus `publish_campus` or
`publish_schoolwide`; *Admissions office* needs `admissions` and `adm_application.view`; *Helpdesk queue* is the
backend's `IsAdminOnly` (the Admin group or a superuser), a rule the capabilities do not carry, so
`staff-portal/home/` now says it (`helpdesk: {queue: true}` while `support` is on). Announcements and the admissions
office are features of their own (`features/announcements`, `features/admissions_office`), closed like counselling
(`check-imports.sh`) and wired in by `routes_staff_office.dart` / `routes_staff_admissions.dart` through their
barrels; the queue extends `features/support` and reuses its thread page (`TicketThreadPage(requester:)` names the
requester and says replies are made in the Helpdesk). *Announcements* mirror the web's endpoints: the list the server
scopes (own, the campus's for writers, what was received) by status with more on demand, one announcement with its
attachments (opened by the system viewer), and the composer (`ComposerCubit`): a draft saved on the server
(`POST`, then `PATCH` by id), sent with `publish/`; a send saves first and keeps the id, so a retry changes that draft.
Who it reaches is picked from named people (`users/?search=`, `user.view`) and roles; the count and the first names
come from `notifications/audience-preview/` (writes nothing) and the send sheet repeats them, says how they will get
it and that it cannot be taken back. A saved draft whose audience the phone cannot edit (a campus, class or department)
opens read only. *The admissions office* reads today's sessions (`intake/office/sessions/?day=`, new) and, for an
approver, the proposed rejections and offers waiting (`offers/approvals/`); applications are `intake/applications/`
with search and a status filter, one application is the staff payload (interview, documents, family, offers and
payments). Its quick actions (`ApplicationActionsCubit`, rules in `domain/admissions_rules.dart`): an interview marked
attended or no-show and back (`interviews/{id}/state/`, `adm_slot.book`; none once completed), and a proposed rejection
confirmed or overturned with a note (`adm_application.reject_confirm`); each says what it does first. Offers are
approved (or held) from Approvals since 4C; their figures are changed on the web. *The Helpdesk queue* is the web's "All tickets"
(`support/all-tickets/`, newest 200) with open first and a search on the phone; tickets live in Frappe Helpdesk, which
the college system only reads, so reply, status and assignment stay in the Helpdesk.

**Shared student record.** What both portals show about a Student (the DTOs, the attendance, leave,
CRP and money rules, the narrow sources and the widgets drawn from them: score and standing bands,
calendar, subject list, leave list) lives in `lib/shared/student_record/`, mirroring a feature's
`data/domain/presentation` layout; generic widgets several features use (`HtmlBody`) sit in
`lib/shared/widgets/`. `lib/shared` imports core and the DS, never a feature; the student and parent
features import it, never each other's data or presentation (`scripts/check-imports.sh`). A bloc that
lives there takes portal differences as parameters: `LeaveBloc(restrictionAfter:)` is given the
Restriction lookup by the student route and nothing by the parent one, since a Ward's data never
answers a Restriction. Screens only one portal has stay in its feature; the routes in `lib/app/router`
compose them (the app layer may import any feature).

## 6. The application form (autosave)

`ApplicationFormBloc` (`features/application_form/presentation/bloc`) mirrors
`components/apply/application-form.tsx`:

- `draftChanged(update)` applies a pure `FormDraft → FormDraft` update, marks
  the current step dirty, mirrors the draft to the per-user `DraftStore`
  (JSON file) and restarts a 900 ms debounce.
- `_SaveQueue` serialises every `PATCH step/{n}/` through one promise chain,
  in ascending dirty-step order, whichever handler asks (debounce, step
  change, Continue, Finish later, Send). The payload is built when the
  request runs, so it always carries the latest draft. New result rows get
  their server ids back (`_reconcileResults`) so later saves update in place.
- A connectivity failure keeps the step dirty and shows `SaveStatus.offline`;
  `connectivityChanged(online: true)` flushes. Other failures surface as a
  `FormNotice.saveFailed` for the page to toast.
- `continuePressed` runs `validateStep` (pure, `domain/form_validation.dart`)
  and only then saves; the server's `missing` list becomes field errors via
  `serverMissing`. `submitPressed` checks 80–300 words and the declaration,
  saves step 3, then `POST submit/`; a `missing_fields` error jumps to the
  first offending step (`FormFieldKeys.firstStep`).
- On open, a cached draft whose `baseUpdatedAt` equals the server
  `updated_at` and has dirty steps is offered as "Resume unsaved changes?";
  an older cache is dropped.

Pages never hold form logic: each block widget takes the draft and calls
`context.patch` / `context.patchField` (`widgets/form_scope.dart`). Error
copy is resolved in `formErrorText` from slang keys.

Documents (`features/documents`) share one `DocumentsCubit` per
application: uploads, "later" and removals return the fresh `Application`,
which the page feeds back into the form bloc. `buildDocRows` is a line-for-
line port of the web's `documents-list.tsx`.

## 7. Theme

Material is not used anywhere: the root is `CupertinoApp.router` and
`packages/heuser_ds` is the only place that imports Cupertino. `HThemeData`
(tokens + colour scheme) is resolved by `theme_resolver.dart`:
remote policy (`mobile_theme`) → user preference (only if
`allow_user_override`) → system brightness. Presets are registered in
`preset_registry.dart`; the backend's `BUILTIN_MOBILE_PRESETS` must list the
same ids.

**Large text.** The text scale is never clamped. Layouts change shape at the
accessibility sizes, when `textScaler.scale(1) > 1.5` (iOS accessibility
sizes, Android 200 %); below that nothing changes. In the DS: `HButton`'s
height is a minimum, so a long label grows the button instead of being cut;
`HListTile` lets a title wrap to 8 lines (2 otherwise) and moves
`additionalInfo` under the title, as iOS Settings does; `HAvatar` initials
ignore text scaling (`MediaQuery.withNoTextScaling`), so they fit the circle.
App layouts use the same threshold to stack: the shared `DayStrip`
(`shared/student_record`), the timetable and result rows, the sign-in row (a `Wrap`); WeekBand day names and the ID
number scale down to fit one line. Loading states are skeletons shaped like
the page, never a full-screen spinner (the Apply portal still has one).

## 8. Testing

`test/` mirrors `lib/`. Pure rules (validation, payloads, doc rows, masks)
are unit-tested against the web test cases; blocs with `bloc_test` +
mocktail fakes of the abstract repositories, and `fakeAsync` for the
debounce; DS components with alchemist goldens across presets × brightness.
`make check` runs what CI runs.
