import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/features/support/data/models/ticket.dart';

// Frappe Helpdesk is not configured on the test server and the `support`
// switch is off, so these were produced by the backend's real support views
// (support/views.py, run in the claude-erp-test-api container as the demo
// student) with frappe_client patched to return HD Ticket / Communication
// documents shaped like those in support/tests/test_views.py (`_doc`,
// `test_owner_sees_the_thread`), 2026-11-30:
//   tickets.json / tickets_empty.json   GET my-tickets/
//   ticket_created.json                 POST my-tickets/ (201)
//   ticket_create_invalid.json          POST my-tickets/ without phone (400)
//   thread.json                         GET my-tickets/0000123/thread/
//   unavailable.json                    GET my-tickets/ with Frappe down (503)
//   switch_off.json                     GET my-tickets/ with the switch off
//                                       (503 module_disabled, from the module gate)
// feature_flags.json is live: GET me/feature-flags/ (support: false).
// The Helpdesk queue (2026-12-03), made the same way as the Admin-group
// member asma.abbas@heuser.test (switch on) with HD Tickets for real demo
// users: queue_admin.json (GET all-tickets/), thread_admin.json (GET
// my-tickets/0000131/thread/, someone else's ticket); queue_unavailable.json
// is live (GET all-tickets/, Frappe not set up: 503 support_unavailable).

/// Raw JSON of a captured support response.
Map<String, dynamic> supportJson(String name) =>
    jsonDecode(File('test/fixtures/support/$name.json').readAsStringSync())
        as Map<String, dynamic>;

/// The three captured tickets (open, replied, resolved).
MyTickets ticketsFixture() => MyTickets.fromJson(supportJson('tickets'));

/// The captured thread.
TicketThread threadFixture() => TicketThread.fromJson(supportJson('thread'));
