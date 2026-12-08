# One app, one shell per Portal

The institution ships a single mobile app for every role (Student, Parent, Teacher, Staff, Apply) instead of separate student and staff apps. Each Portal is a `PortalShellSpec` (its own tabs and routes), chosen after sign-in from `me/abilities`; a person holding several roles switches Portals in-app. Registration gives a new Student a separate college-email login, so the Apply Portal hands off with a "sign in as a student" prompt rather than converting the account; a parent who applied keeps their account and gains the Parent Portal beside Apply. We chose this because the backend already models one person with many roles and unioned capabilities, and one binary keeps auth, push deep-links, theming and releases in one place.

## Consequences

- Store listings, screenshots and review notes must cover every Portal in one app.
- Admin-heavy configuration stays on the web; Staff on mobile is the on-the-go subset (approvals, dashboards, lookup, announcements), while Student, Parent and Teacher get full self-service parity.
