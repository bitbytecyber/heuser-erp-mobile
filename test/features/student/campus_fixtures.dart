import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/features/student/data/models/student_discipline.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';

/// Raw JSON captured from the test API for the demo student (Zainab
/// Bukhari, 1 Dec 2026, data seeded for the slice): `discipline` (three
/// public records; an internal one is never sent), `library_loans` (four
/// out, two past due of which one flagged `overdue` by the nightly sweep,
/// one returned), `library_catalog` (the whole campus catalogue),
/// `library_catalog_search` (`?search=chem`), `library_disabled` (503
/// with the `portal` switch off).
Object? campusJson(String name) =>
    jsonDecode(File('test/fixtures/student/$name.json').readAsStringSync());

Map<String, dynamic> _map(String name) =>
    campusJson(name)! as Map<String, dynamic>;

/// The captured discipline file.
StudentDiscipline disciplineFixture() =>
    StudentDiscipline.fromJson(_map('discipline'));

/// The captured loans.
LibraryLoans loansFixture() => LibraryLoans.fromJson(_map('library_loans'));

/// A captured catalogue page.
CatalogPage catalogFixture([String name = 'library_catalog']) =>
    CatalogPage.fromJson(_map(name));

/// 1 Dec 2026, the day the fixtures were captured (noon, local).
final captureDay = DateTime(2026, 12, 1, 12);
