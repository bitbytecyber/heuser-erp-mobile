import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/datasources/staff_self_api.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/my_hr.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/payslip.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_card.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_complaint.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_leave.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/complaint_draft.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/leave_draft.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_self_repository.dart';
import 'package:heuser_erp_mobile/shared/campus/campus_source.dart';

String _key(int userId, String what) => 'ss_${userId}_$what';

/// [StaffLeaveRepository] over [StaffSelfApi]: the three reads together,
/// cached per user; writes once.
class StaffLeaveRepositoryImpl implements StaffLeaveRepository {
  /// Creates the repository.
  StaffLeaveRepositoryImpl(this._api, this._campus, this._cached);

  final StaffSelfApi _api;
  final CampusSource _campus;
  final CachedReads _cached;

  @override
  Future<MyLeave?> cachedLeave({required int userId}) =>
      _cached.read(_key(userId, 'leave'), MyLeave.fromJson);

  @override
  Future<Result<MyLeave>> fetchLeave({required int userId}) => _cached.fetch(
    _key(userId, 'leave'),
    () => onCampusOf(_campus, userId, (c) async {
      final (b, r, t) = await (
        _api.fetchBalances(c),
        _api.fetchRequests(),
        _api.fetchTypes(c),
      ).wait;
      return b.flatMap(
        (balances) => r.flatMap(
          (requests) => t.map(
            (types) =>
                MyLeave(balances: balances, requests: requests, types: types),
          ),
        ),
      );
    }),
    (v) => v.toJson(),
  );

  @override
  Future<Result<StaffLeaveRequest>> apply(
    LeaveDraft draft, {
    required int userId,
  }) => onCampusOf(_campus, userId, (c) => _api.apply(draft.body(c)));

  @override
  Future<Result<StaffLeaveRequest>> withdraw(String id) => _api.cancel(id);
}

/// [PayslipsRepository] over [StaffSelfApi].
class PayslipsRepositoryImpl implements PayslipsRepository {
  /// Creates the repository.
  PayslipsRepositoryImpl(this._api, this._cached);

  final StaffSelfApi _api;
  final CachedReads _cached;

  @override
  Future<Payslips?> cachedPayslips({required int userId}) =>
      _cached.read(_key(userId, 'payslips'), Payslips.fromJson);

  @override
  Future<Result<Payslips>> fetchPayslips({required int userId}) => _cached
      .fetch(_key(userId, 'payslips'), _api.fetchPayslips, (v) => v.toJson());

  @override
  Future<Result<Uint8List>> pdf(String id) => _api.fetchPayslipPdf(id);
}

/// [StaffHrRepository] over [StaffSelfApi].
class StaffHrRepositoryImpl implements StaffHrRepository {
  /// Creates the repository.
  StaffHrRepositoryImpl(this._api, this._cached);

  final StaffSelfApi _api;
  final CachedReads _cached;

  String _month(int userId, String? month) =>
      _key(userId, 'hr_${month ?? 'now'}');

  @override
  Future<MyHr?> cachedHr({required int userId, String? month}) =>
      _cached.read(_month(userId, month), MyHr.fromJson);

  @override
  Future<Result<MyHr>> fetchHr({required int userId, String? month}) =>
      _cached.fetch(
        _month(userId, month),
        () => _api.fetchHr(month: month),
        (v) => v.toJson(),
      );

  @override
  Future<StaffCardBundle?> cachedCard({required int userId}) =>
      _cached.read(_key(userId, 'card'), StaffCardBundle.fromJson);

  @override
  Future<Result<StaffCardBundle>> fetchCard({required int userId}) =>
      _cached.fetch(_key(userId, 'card'), () async {
        final (card, svg) = await (_api.fetchCard(), _api.fetchBarcode()).wait;
        final previous = await cachedCard(userId: userId);
        return card.map((c) {
          final fresh = svg.valueOrNull;
          final kept = previous?.card.code == c.code
              ? previous?.barcodeSvg
              : null;
          return StaffCardBundle(
            card: c,
            barcodeSvg: fresh != null && fresh.isNotEmpty ? fresh : kept,
          );
        });
      }, (v) => v.toJson());
}

/// [ComplaintsRepository] over [StaffSelfApi].
class ComplaintsRepositoryImpl implements ComplaintsRepository {
  /// Creates the repository.
  ComplaintsRepositoryImpl(this._api, this._campus, this._cached);

  final StaffSelfApi _api;
  final CampusSource _campus;
  final CachedReads _cached;

  @override
  Future<ComplaintList?> cachedComplaints({required int userId}) =>
      _cached.read(_key(userId, 'complaints'), ComplaintList.fromJson);

  @override
  Future<Result<ComplaintList>> fetchComplaints({required int userId}) =>
      _cached.fetch(
        _key(userId, 'complaints'),
        () => onCampusOf(_campus, userId, _api.fetchComplaints),
        (v) => v.toJson(),
      );

  @override
  Future<StaffComplaint?> cachedComplaint(int id, {required int userId}) =>
      _cached.read(_key(userId, 'complaint_$id'), StaffComplaint.fromJson);

  @override
  Future<Result<StaffComplaint>> fetchComplaint(
    int id, {
    required int userId,
  }) => _cached.fetch(
    _key(userId, 'complaint_$id'),
    () => _api.fetchComplaint(id),
    (v) => v.toJson(),
  );

  @override
  Future<Result<ComplaintOptions>> options({required int userId}) =>
      onCampusOf(_campus, userId, _api.fetchOptions);

  @override
  Future<Result<StaffComplaint>> file(
    ComplaintDraft draft, {
    required int userId,
  }) => onCampusOf(_campus, userId, (c) => _api.file(draft.body(c)));
}
