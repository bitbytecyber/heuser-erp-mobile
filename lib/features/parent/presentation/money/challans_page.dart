import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_extras.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/widgets/ward_read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/results/student_pdf_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// The bank's printed fee challans for the Ward: voucher, what it is for,
/// due date and amount; a tap opens the PDF to print and pay at the bank.
/// Reads `ReadCubit<WardChallans>` and [StudentPdfCubit].
class ChallansPage extends StatelessWidget {
  /// Creates the page.
  const ChallansPage({required this.ward, super.key});

  /// The Ward.
  final Ward ward;

  static const _placeholder = WardChallans(
    results: [
      ChildChallan(
        id: 0,
        voucherNo: '000000',
        feeTitle: 'Tuition fee',
        dueDate: '2026-01-01',
        totalFee: 10000,
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final c = t.parent.college;
    return BlocListener<StudentPdfCubit, StudentPdfState>(
      listenWhen: (a, b) => a.seq != b.seq && b.failure != null,
      listener: (context, s) =>
          HToast.error(context, serverText(s.failure!, t)),
      child: WardReadPage<WardChallans>(
        title: c.challansTitle,
        failedTitle: c.challansFailed,
        placeholder: _placeholder,
        builder: (context, list) {
          final busy = context.select<StudentPdfCubit, Set<String>>(
            (x) => x.state.busy,
          );
          return [
            SectionCard(
              title: c.challansTitle,
              empty: c.challansNone(name: ward.firstName),
              rows: [
                for (final ch in list.results)
                  _ChallanRow(
                    challan: ch,
                    busy: busy.contains(StudentPdfCubit.challanKey(ch.id)),
                  ),
              ],
            ),
          ];
        },
      ),
    );
  }
}

class _ChallanRow extends StatelessWidget {
  const _ChallanRow({required this.challan, required this.busy});
  final ChildChallan challan;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final c = Translations.of(context).parent.college;
    final ch = challan;
    final amount = ch.totalFee == ch.totalFee.roundToDouble()
        ? '${ch.totalFee.toInt()}'
        : '${ch.totalFee}';
    void open() => context.read<StudentPdfCubit>().openChallan(
      ch.id,
      fileName: c.challanFile(voucher: ch.voucherNo),
    );
    return HPressable(
      onPressed: ch.hasPdf && !busy ? open : null,
      semanticsLabel: c.challanOpen(voucher: ch.voucherNo),
      pressedScale: 1,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.all(HSpace.x3),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HText(ch.feeTitle, style: HTextStyle.titleSm),
                  HText(
                    [
                      ch.voucherNo,
                      if (ch.dueDate != null)
                        c.challanDue(
                          date: isoDateLabel(ch.dueDate, 'd MMM yyyy'),
                        ),
                      if (!ch.hasPdf) c.challanNoPdf,
                    ].join(' · '),
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                ],
              ),
            ),
            HSpace.hgap3,
            HText(
              c.challanAmount(amount: amount),
              style: HTextStyle.figure,
              weight: FontWeight.w700,
              tabular: true,
            ),
            HSpace.hgap2,
            if (busy)
              const HSpinner()
            else if (ch.hasPdf)
              const HIcon(
                HIcons.pdf,
                size: HIconSize.sm,
                tone: HTextTone.secondary,
              ),
          ],
        ),
      ),
    );
  }
}
