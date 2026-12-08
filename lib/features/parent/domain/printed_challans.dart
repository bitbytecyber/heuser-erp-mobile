import 'dart:typed_data';

import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/parent/domain/ward_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/student_sources.dart';

/// The bank's printed challans of [ward] as a [PdfSource], so the shared
/// PDF cubit opens them (`challanPdf` takes the printed challan's id here).
class PrintedChallans implements PdfSource {
  /// Creates the source.
  const PrintedChallans(this.ward);

  /// The Ward's data.
  final WardRepository ward;

  @override
  Future<Result<Uint8List>> challanPdf(int invoiceId) =>
      ward.printedChallanPdf(invoiceId);

  @override
  Future<Result<Uint8List>> reportPdf(int id) => ward.reportPdf(id);

  @override
  Future<Result<Uint8List>> transcriptPdf() async =>
      fail(const Failure.notFound());

  @override
  Future<Result<Uint8List>> probationLetterPdf(int id) async =>
      fail(const Failure.notFound());
}
