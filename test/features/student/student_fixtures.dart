import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/id_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/issued_report.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_counselling.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_records.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_results.dart';

/// Raw JSON of a captured `student-portal/home/` response.
Map<String, dynamic> homeJson(String name) =>
    jsonDecode(File('test/fixtures/student/$name.json').readAsStringSync())
        as Map<String, dynamic>;

/// A parsed captured response: `home` (Sunday, no classes), `home_weekday`
/// (four classes), `home_restricted` (called to an office).
StudentHome homeFixture(String name) => StudentHome.fromJson(homeJson(name));

/// Raw JSON (map or list) of any captured student-portal response.
Object? fixtureJson(String name) =>
    jsonDecode(File('test/fixtures/student/$name.json').readAsStringSync());

/// The official finance-lock text (`finance_lock.MESSAGE` on the backend).
const financeLockMessage =
    'Downloads are on hold until your fees are cleared with the Finance '
    'Office. You can still see your results here.';

/// The captured Results tab.
StudentRecords recordsFixture({bool locked = false}) => StudentRecords(
  results: StudentResults.fromJson(
    fixtureJson('results')! as Map<String, dynamic>,
  ),
  reports: [
    for (final r in fixtureJson('reports')! as List<dynamic>)
      IssuedReport.fromJson(r as Map<String, dynamic>),
  ],
  downloads: locked
      ? const DownloadsStatus(downloads: false, message: financeLockMessage)
      : DownloadsStatus.fromJson(
          fixtureJson('downloads')! as Map<String, dynamic>,
        ),
);

/// A captured fee payload: `fees` (one Rs 6,000 bill) or `fees_empty`.
StudentFees feesFixture(String name) =>
    StudentFees.fromJson(fixtureJson(name)! as Map<String, dynamic>);

/// `enabled: false` as `portal/services/fees.py` `_disabled_payload` builds
/// it. Not captured: the finance switch is on in the demo database.
const feesDisabledJson = <String, Object?>{
  'enabled': false,
  'reason': 'finance_disabled',
  'currency': 'PKR',
  'household': {
    'children': 0,
    'invoices': 0,
    'billed': '0.00',
    'concessions': '0.00',
    'paid': '0.00',
    'outstanding': '0.00',
    'overdue': '0.00',
    'credit': '0.00',
  },
  'children': <Object?>[],
};

/// The captured barcode SVG (`id-card/barcode/?output=svg`).
String barcodeSvgFixture() =>
    File('test/fixtures/student/id_card_barcode.svg').readAsStringSync();

/// The captured ID card with its barcode.
IdCardBundle idCardFixture({bool withBarcode = true}) => IdCardBundle(
  card: IdCard.fromJson(fixtureJson('id_card')! as Map<String, dynamic>),
  barcodeSvg: withBarcode ? barcodeSvgFixture() : null,
);

/// A captured leave payload: `leave` (six requests, six absences) or
/// `leave_empty`.
StudentLeave leaveFixture(String name) =>
    StudentLeave.fromJson(fixtureJson(name)! as Map<String, dynamic>);

/// A captured leave row: `leave_created` (201) or `leave_withdrawn`.
LeaveRow leaveRowFixture(String name) =>
    LeaveRow.fromJson(fixtureJson(name)! as Map<String, dynamic>);

/// A captured counselling payload: `counselling` or `counselling_empty`.
StudentCounselling counsellingFixture(String name) =>
    StudentCounselling.fromJson(fixtureJson(name)! as Map<String, dynamic>);

/// A captured CRP payload: `crp` (student 2026000010) or `crp_none_mine`.
StudentCrp crpFixture(String name) =>
    StudentCrp.fromJson(fixtureJson(name)! as Map<String, dynamic>);

/// A captured CRP check: `crp_check_ok`, `_clash`, `_full`, `_withdrawn`.
CrpCheck crpCheckFixture(String name) =>
    CrpCheck.fromJson(fixtureJson(name)! as Map<String, dynamic>);

/// A captured Peer Learning payload: `peer_learning` (2026000010) or
/// `peer_learning_blocked` (2025000327, third HLA).
StudentPeer peerFixture(String name) =>
    StudentPeer.fromJson(fixtureJson(name)! as Map<String, dynamic>);

/// A captured class row (`peer_class_created`, `peer_class_joined`, …).
PeerClassRow peerClassFixture(String name) =>
    PeerClassRow.fromJson(fixtureJson(name)! as Map<String, dynamic>);
