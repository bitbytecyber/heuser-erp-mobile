import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_repository.dart';
import 'package:mocktail/mocktail.dart';

// Captured live from the test API on 3 Dec 2026 as `asma.abbas@heuser.test`
// (a demo-cast teacher given the Head of Admissions role for the test), with
// two test applications made for it (S4B-TEST-1, interview booked today with
// her; S4B-TEST-2, a rejection proposed):
//   list.json / list_q.json / list_status.json  GET intake/applications/
//                                               (?q=S4B, ?status=interview_scheduled)
//   detail_109.json / detail_110.json           GET intake/applications/{id}/
//   sessions.json                               GET intake/office/sessions/ (before ?day=)
//   approvals.json                              GET intake/offers/approvals/
// No application in the test data has an offer, so offers and payments are
// exercised with objects built in the tests.

/// Raw JSON of a captured response.
Object? admissionsJson(String name) => jsonDecode(
  File('test/fixtures/admissions_office/$name.json').readAsStringSync(),
);

/// [admissionsJson] as a map.
Map<String, dynamic> admissionsMap(String name) =>
    admissionsJson(name)! as Map<String, dynamic>;

/// Mocktail [AdmissionsRepository].
class MockAdmissionsRepository extends Mock implements AdmissionsRepository;
