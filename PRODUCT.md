# Product

<!-- impeccable:product-schema 1 -->

## Platform

adaptive

One Flutter codebase for iPhone and Android phones, portrait first. It runs on a bespoke design system (`packages/heuser_ds`) with Cupertino as the behaviour engine and no Material, so it keeps one visual language on both OSes while honouring each platform's gestures, sheets and pickers.

## Users

- **Primary: Heuser College A-Level students, 16–19.** They check their day between classes, often one-handed and on campus: what's next, their attendance standing, deadlines, fees, notices, and anything that blocks them. They must be able to do everything without the web portal.
- Parents/guardians (their own Parent portal), teachers, and office staff (on-the-go subset) use the same app through role-specific portals. Applicants use the Apply portal until Registration gives them a student login.

## Product Purpose

The college's official app for every role: one role-adaptive shell per Portal (Student, Parent, Teacher, Staff, Apply). For students, success means they never need the web portal and never miss something that affects their standing.

## Positioning

The app tells a student what matters right now (next class, a standing that is slipping, a deadline, a hold) and is the one trusted place for everything official: timetable, attendance, results, fees and challans, notices, leave, counselling, CRP and Peer Learning. It replaces scattered emails, PDFs and WhatsApp groups. The owner weighs "knows what's next" and "everything in one place" equally.

## Operating Context

- Short sessions between classes, at the gate, or at home in the evening; frequent revisits of the same screens.
- Rules come from the college SOP: the register follows the gate; attendance has per-subject, CRP and overall percentages with warning ladders; Excused marks carry their source; one Leave request per absence; Restrictions (`suspended`, `called_to_office`, `portal_frozen`, `crp_blocked`) can shut the portal and must be shown instantly.
- Fees are paid at the bank from a challan PDF; there is no in-app payment.
- Push notifications (when Firebase is configured), an in-app inbox and a live socket carry alerts.

## Capabilities and Constraints

- Full scope and slice order: `docs/mobile-roadmap.md`. Terms: `GLOSSARY.md` and the backend `CONTEXT.md`.
- White-label: the name, logo and theme come from `GET /api/v1/site-branding/` (`mobile_theme` presets, optional user override). Nothing college-specific is hard-coded.
- Disabled modules disappear. English only for now, with all strings in slang.
- Performance budgets: cached cold start under 1.2 s, revisits under 100 ms from cache, layout-exact skeletons, no dropped frames.
- Deferred: phone scanning, an AI assistant, tablet layouts, Urdu/RTL.

## Brand Commitments

- Heuser's colours are the red-to-maroon family from heusercollege.com: primary maroon `#881A21`, with red `#DA2A35` beside it. Navy is not a brand surface colour; at most it is a near-black text ink. Danger stays a distinct red so errors never read as branding.
- **One primary colour drives the theme** (owner, 2026-11-29). Every brand role (fills, deeper shades, pastel tints, on-brand text and the dark-scheme brand) is derived from a single primary, so the college or an admin can change it later through `mobile_theme` without hand-editing a preset. Derived roles must still pass the contrast tests.
- Fonts stay: **Barlow Semi Condensed** (display) and **Manrope** (text).
- Everything else (layout, composition, components, motion, surfaces) is free to redesign. It must not look AI-generated or generic.

## Evidence on Hand

- Seeded demo data in the backend (`seed_heuser_demo`) covers real student, parent, teacher and applicant cases. No real student photos, testimonials or marketing assets exist; do not invent them.

## Product Principles

1. **What matters now, first.** Every home screen leads with the next action or the thing at risk, not a menu.
2. **Official and exact.** Show the college's own numbers, rules and wording; never soften a Restriction or guess a figure.
3. **Instant on revisit.** Show cached data at once and refresh quietly; never put a full-screen spinner in front of content.
4. **One app, many roles.** Portals share one language, and each shows only what that role needs.
5. **Calm under pressure.** Warnings are clear and proportionate, and say how to fix the problem.

## Accessibility & Inclusion

Text roles meet 4.5:1 contrast in every preset (tested). Inputs and buttons are verified at text scale 1.3 and 2.0. Motion respects reduce-motion.
