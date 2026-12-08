import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/features/announcements/domain/announcements_repository.dart';
import 'package:mocktail/mocktail.dart';

// Captured live from the test API on 3 Dec 2026 as `bilal.zindani@heuser.test`
// (a demo-cast teacher given the campus administrator role for the test):
//   list.json / drafts.json   GET announcements/ (all; ?status=draft) — two
//                             test announcements made for this capture, sent
//                             to that account alone, one with an attachment
//   detail.json               GET announcements/1/
//   preview.json              POST notifications/audience-preview/ (him alone)
//   preview_role.json         the same for the Head of Academics role
//   roles.json                GET rbac/roles/?ordering=name&limit=100
//   users_search.json         GET users/?search=asma
// All but users/ are enveloped `{ok, data, meta}`.

/// Raw JSON of a captured response.
Object? announcementsJson(String name) => jsonDecode(
  File('test/fixtures/announcements/$name.json').readAsStringSync(),
);

/// The `data` of an enveloped capture.
Map<String, dynamic> announcementsData(String name) =>
    (announcementsJson(name)! as Map<String, dynamic>)['data']
        as Map<String, dynamic>;

/// Mocktail [AnnouncementsRepository].
class MockAnnouncementsRepository extends Mock
    implements AnnouncementsRepository;
