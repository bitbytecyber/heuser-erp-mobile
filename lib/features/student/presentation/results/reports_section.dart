import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_records.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/results/student_pdf_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:intl/intl.dart';

/// "Reports": every issued report and the transcript, each opening its PDF.
/// While finance has not cleared downloads, the official message heads the
/// section once and the rows are disabled (the results stay visible).
class ReportsSection extends StatelessWidget {
  /// Creates the section.
  const ReportsSection({
    required this.records,
    this.showTranscript = true,
    super.key,
  });

  /// Lists the transcript (the student's own portal only).
  final bool showTranscript;

  /// The Results payload.
  final StudentRecords records;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.results;
    final lock = records.downloads;
    final locked = !lock.downloads;
    final busy = context.select<StudentPdfCubit, Set<String>>(
      (c) => c.state.busy,
    );
    final pdf = context.read<StudentPdfCubit>();
    String issued(String iso) {
      final d = DateTime.tryParse(iso);
      return d == null ? iso : DateFormat('d MMM yyyy').format(d);
    }

    return SectionCard(
      title: t.reports,
      lead: locked && (lock.message ?? '').isNotEmpty
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HIcon(
                  HIcons.lock,
                  size: HIconSize.sm,
                  tone: HTextTone.secondary,
                ),
                HSpace.hgap2,
                Expanded(
                  child: HText(
                    lock.message!,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                ),
              ],
            )
          : null,
      rows: [
        for (final r in records.reports)
          _PdfRow(
            title: r.title ?? r.kind,
            detail: t.issued(period: r.period ?? '', date: issued(r.issuedOn)),
            busy: busy.contains(StudentPdfCubit.reportKey(r.id)),
            onTap: locked
                ? null
                : () => pdf.openReport(r.id, fileName: 'report-${r.id}.pdf'),
          ),
        if (showTranscript)
          _PdfRow(
            title: t.transcript,
            detail: t.transcriptDetail,
            busy: busy.contains(StudentPdfCubit.transcriptKey),
            onTap: locked
                ? null
                : () => pdf.openTranscript(fileName: 'transcript.pdf'),
          ),
      ],
    );
  }
}

class _PdfRow extends StatelessWidget {
  const _PdfRow({
    required this.title,
    required this.detail,
    required this.busy,
    required this.onTap,
  });
  final String title;
  final String detail;
  final bool busy;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.results;
    final enabled = onTap != null;
    return HPressable(
      onPressed: busy ? null : onTap,
      enabled: enabled,
      semanticsLabel: '$title, ${t.openPdf}',
      excludeChildSemantics: true,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.all(HSpace.x3),
        child: Row(
          children: [
            HIcon(
              HIcons.pdf,
              tone: enabled ? HTextTone.primary : HTextTone.tertiary,
            ),
            HSpace.hgap3,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HText(
                    title,
                    style: HTextStyle.titleSm,
                    tone: enabled ? HTextTone.primary : HTextTone.tertiary,
                  ),
                  HText(
                    detail,
                    style: HTextStyle.bodySm,
                    tone: enabled ? HTextTone.secondary : HTextTone.tertiary,
                  ),
                ],
              ),
            ),
            if (busy)
              const HSpinner()
            else if (enabled)
              const HIcon(
                HIcons.chevronRight,
                size: HIconSize.sm,
                tone: HTextTone.tertiary,
              ),
          ],
        ),
      ),
    );
  }
}
