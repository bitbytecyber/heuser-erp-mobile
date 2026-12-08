import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/features/staff_self/staff_self.dart';

/// Raw JSON captured from the test API on 2 Dec 2026 as
/// `counsellor1@heuser.test` (Sadia Rehman, posted to campus 1 as a
/// counsellor for the test): `hr_me` (December so far, one missing
/// checkout, an appraisal meeting, one notice), `hr_me_nov` (`?month=2026-11`),
/// `leave_balances`, `leave_types`, `leave_requests` (the request the app
/// sent, pending) and `leave_requests_withdrawn` (after Withdraw),
/// `payslips` (October and November), `id_card` and `id_card_barcode.svg`
/// (`id-cards/me/`), `complaints_empty`, `complaints` and `complaint_1` (the
/// complaint the app filed) and `hr_options` (staff trimmed to six).
Object? staffJson(String name) =>
    jsonDecode(File('test/fixtures/staff_self/$name.json').readAsStringSync());

/// [staffJson] as a map.
Map<String, dynamic> staffMap(String name) => unwrapEnvelope(staffJson(name));

/// The captured leave as one bundle.
MyLeave fixtureLeave({bool withdrawn = false}) => MyLeave(
  balances: LeaveBalances.fromJson(staffMap('leave_balances')),
  requests: [
    for (final r
        in staffJson(withdrawn ? 'leave_requests_withdrawn' : 'leave_requests')!
            as List)
      StaffLeaveRequest.fromJson(r as Map<String, dynamic>),
  ],
  types: [
    for (final x in staffJson('leave_types')! as List)
      StaffLeaveType.fromJson(x as Map<String, dynamic>),
  ],
);

/// The payslips.
Payslips fixturePayslips() => Payslips.fromJson(staffMap('payslips'));

/// A month of attendance with HR.
MyHr fixtureHr({bool november = false}) =>
    MyHr.fromJson(staffMap(november ? 'hr_me_nov' : 'hr_me'));

/// The complaint the app filed.
StaffComplaint fixtureComplaint() =>
    StaffComplaint.fromJson(staffMap('complaint_1'));
