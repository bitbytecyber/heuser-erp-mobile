import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/student_sources.dart';

part 'student_pdf_cubit.freezed.dart';

/// Which PDFs are downloading, and the last failure (once per [seq]).
@freezed
abstract class StudentPdfState with _$StudentPdfState {
  /// Creates the state.
  const factory StudentPdfState({
    @Default(<String>{}) Set<String> busy,
    Failure? failure,
    @Default(0) int seq,
  }) = _StudentPdfState;
}

/// Downloads report, transcript, probation letter and bank challan PDFs and opens them in the system viewer,
/// as the offer letter does ([DocumentOpener]). A `403 finance_not_cleared`
/// arrives as a failure carrying the official text.
class StudentPdfCubit extends Cubit<StudentPdfState> {
  /// Creates the cubit.
  StudentPdfCubit(this._repo, this._opener) : super(const StudentPdfState());

  final PdfSource _repo;
  final DocumentOpener _opener;

  /// Busy key of a report.
  static String reportKey(int id) => 'report:$id';

  /// Busy key of the transcript.
  static const transcriptKey = 'transcript';

  /// Opens report [id].
  Future<void> openReport(int id, {required String fileName}) =>
      _open(reportKey(id), () => _repo.reportPdf(id), fileName);

  /// Busy key of a bill's bank challan.
  static String challanKey(int invoiceId) => 'challan:$invoiceId';

  /// Opens the bank challan of bill [invoiceId].
  Future<void> openChallan(int invoiceId, {required String fileName}) =>
      _open(challanKey(invoiceId), () => _repo.challanPdf(invoiceId), fileName);

  /// Busy key of a probation letter.
  static String letterKey(int id) => 'letter:$id';

  /// Opens probation letter [id].
  Future<void> openProbationLetter(int id, {required String fileName}) =>
      _open(letterKey(id), () => _repo.probationLetterPdf(id), fileName);

  /// Opens the transcript.
  Future<void> openTranscript({required String fileName}) =>
      _open(transcriptKey, _repo.transcriptPdf, fileName);

  Future<void> _open(
    String key,
    Future<Result<Uint8List>> Function() fetch,
    String fileName,
  ) async {
    if (state.busy.contains(key)) return;
    emit(state.copyWith(busy: {...state.busy, key}));
    final r = await fetch();
    if (isClosed) return;
    final failure = await r.fold<Future<Failure?>>(
      (f) async => f,
      (bytes) async =>
          await _opener.open(bytes, fileName) ? null : const Failure.unknown(),
    );
    if (isClosed) return;
    final busy = {...state.busy}..remove(key);
    emit(
      failure == null
          ? state.copyWith(busy: busy)
          : state.copyWith(busy: busy, failure: failure, seq: state.seq + 1),
    );
  }
}
