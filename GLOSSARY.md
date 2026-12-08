# Mobile App

The institution's single mobile app: one install that adapts to whoever signs in, so students, guardians, teachers and staff never need the web portal for their own work. Domain terms below follow the backend's `CONTEXT.md`; this file records the ones the mobile app commits to.

## Language

### People and access

**Student**:
A person enrolled at the institution who uses the app for their own academics.
_Avoid_: Pupil, learner

**Guardian**:
A person responsible for one or more Students, who acts on their behalf (leave, fees, PTM). Shown on screen with the institution's own label for the portal, typically "Parent".
_Avoid_: Parent (as a domain term), family member

**Ward**:
A Student linked to a Guardian. A Guardian sees only their own Wards.
_Avoid_: Child (as a domain term), kid

**Applicant**:
A person applying for admission, before they become a Student.
_Avoid_: Candidate, lead

**Registration**:
The office step that turns an enrolled Applicant into a Student: student ID, class, subjects and a new college-email login. The Applicant's account stays separate from that Student login.
_Avoid_: Enrolment (that is the admissions status just before Registration), onboarding

**Portal**:
One role-shaped experience inside the app (Student, Parent, Teacher, Staff, Apply). A person with several roles switches between Portals; their permissions are the union of all roles regardless of the active Portal.
_Avoid_: App, mode, workspace

**Capability**:
The single authority for what a person may see or do. Without it, the feature does not appear at all.
_Avoid_: Permission (loosely), right

**Restriction**:
Anything that shuts a Student out of self-service, named by the code the backend returns: `suspended` (Appeals stay open), `called_to_office` (a Hold), `portal_frozen` (a counsellor's Portal freeze) or `crp_blocked` (a CRP Head's CRP block). The overview stays readable under all four; the portal opens only when none is in force.
_Avoid_: Ban, lock

**Hold**:
A head's open-ended "come to my office now": until lifted, the Student sees only where to report. One kind of Restriction, distinct from an Exemption (backend `CONTEXT.md`).
_Avoid_: Summons

**Campus scope**:
The campuses where a person holds the Capability an action needs. Office staff see and act on records (applications, accounts, families, announcement audiences, approvals) only inside it; anything outside is not found. Someone holding the Capability at every campus has no limit. An application's campus is its admission cycle's campus.
_Avoid_: Branch access, site filter

**Waiting on you**:
What a member of staff must decide themselves, counted on the Staff portal's Today and listed in Approvals: leave, Peer Learning tutors, CRP appeals, staff leave and, while admissions is on, the admissions approval kinds. Only items the person may decide at their campus count.
_Avoid_: Pending (on its own), to-do, tasks

### Admissions approvals

**Offer approval**:
An approver (`adm_offer.approve`) agreeing an offer the Admission Manager composed; it then goes back to the Admission Manager to send to the family. The figures are changed on the web only.
_Avoid_: Offer sign-off, accept (that is the family's step)

**Offer hold**:
The approver keeping an offer unapproved, with a reason the Admission Manager is told; a held offer can later only be approved. Shown on screen as "Hold" / "On hold"; not the student Hold above.
_Avoid_: Return, reject

**Instalment plan**:
A proposed split of an offer's amount due now into instalments, approved or declined by an offer approver; the family is told either way.
_Avoid_: Payment plan, EMI

**Rejection sign-off**:
Confirming a rejection the Admission Manager proposed (`adm_application.reject_confirm`); the family is sent the outcome. Its other answer is the **overturn**: the rejection is dropped and the application carries on, and the family is not told.
_Avoid_: Reject (the proposal is not yet a rejection), veto

**Interviewer request**:
A member of staff asking to interview applicants, approved or declined by an `adm_interviewer.approve` holder; they are told either way.
_Avoid_: Interviewer grant (the backend's record), panel invite

### Money

**Challan**:
The bank-printed fee voucher a Student or Guardian downloads and pays at the bank. The app never takes payment itself.
_Avoid_: Invoice (a different finance record), bill, voucher
