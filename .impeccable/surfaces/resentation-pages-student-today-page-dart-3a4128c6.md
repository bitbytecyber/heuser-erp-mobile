---
version: 1
slug: "resentation-pages-student-today-page-dart-3a4128c6"
primary_target: "lib/features/student/presentation/pages/student_today_page.dart"
related_targets: ["lib/features/student/presentation/widgets/score_band.dart","lib/features/student/presentation/widgets/subjects_card.dart"]
---

# Student Today

Scope: the Student portal's home tab ("Today"), native phone, portrait. Mode: Operate.
Audience: Heuser A-Level students (16–19) checking their day between classes.
Job: see where they stand and what's next in one glance; act on anything at risk (a ladder step, a Restriction, something due).
Constraints: every figure comes from the SOP endpoints (standing, timetable, dues); the cache renders first and skeletons match the layout; the four Restriction codes replace the board with the reason and the fix; all colour comes from the theme, which is derived from one brand colour (owner requirement 2026-11-29).
Empty days (decided 2026-11-29): the strip says there are no more classes today and names the next class from the payload's next_class ("Next: Mon 30 Nov · 10:00 · Computer Science").
Unresolved: where the CRP percentage goes (a row, or kept apart below the subjects).

## Direction contract

THESIS: Standing kept like a cricket scorecard. One brand-colour scoreboard owns the top: overall %, the 75 and 85 lines, and what's on now. Below it sits a batting card of subjects. It refuses the category default of greeting, card, ring and tile grid.
OWN-WORLD: a brand-filled scoreboard band (Heuser maroon by default, never navy), a deeper brand shade for the "now" strip, and an apricot marker for thresholds. White batting-card table with hairline rules, Barlow Semi Condensed figures, Manrope labels, tabular numerals. Amber appears only for ladder steps.
STORY: the student sees their overall %, how close it is to the lines, and the current and next class, then reads each subject's held/present/% and the one action that recovers a slipping subject.
FIRST VIEWPORT: band with overall % in 84 pt display, a threshold bar with 75/85 marks, and the now/next strip. Then a "By subject" table (subject, held, present, %), ladder chips on rows, and a one-line recovery target. Native tab bar: Today, Timetable, Results, Inbox, Me.
FORM: the pick from my grounded list (position 1), chosen by the owner with steering: navy removed, primary driven by one colour. seed:b8e2fa60ed1768a5
FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance
