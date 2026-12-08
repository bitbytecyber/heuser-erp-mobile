import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/fees_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/fees/fees_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/fees/fees_summary.dart';
import 'package:heuser_erp_mobile/features/student/presentation/fees/invoice_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/results/student_pdf_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// The student's own fees: the summary band, then each bill. Reads
/// [FeesBloc] and [StudentPdfCubit] (bank challans) from the route.
class FeesPage extends StatelessWidget {
  /// Creates the page.
  const FeesPage({super.key});

  static const _placeholder = StudentFees(
    household: FeeTotals(
      billed: '10000.00',
      paid: '4000.00',
      outstanding: '6000.00',
    ),
    children: [
      FeeChild(
        invoices: [
          Invoice(
            id: 0,
            invoiceNumber: 'INV-0000-000000',
            issueDate: '2026-01-01',
            dueDate: '2026-01-08',
            netAmount: '6000.00',
            outstandingAmount: '6000.00',
            lines: [InvoiceLine(feeHead: 'Fee head', netAmount: '6000.00')],
          ),
        ],
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<FeesBloc>();
    return MultiBlocListener(
      listeners: [
        BlocListener<FeesBloc, FeesState>(
          listenWhen: (a, b) =>
              a is FeesReady &&
              a.refreshing &&
              b is FeesReady &&
              b.failure != null,
          listener: (context, _) =>
              HToast.error(context, t.student.refreshFailed),
        ),
        BlocListener<StudentPdfCubit, StudentPdfState>(
          // A refused challan says why in the server's own words.
          listenWhen: (a, b) => a.seq != b.seq && b.failure != null,
          listener: (context, s) =>
              HToast.error(context, serverText(s.failure!, t)),
        ),
      ],
      child: BlocBuilder<FeesBloc, FeesState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: t.student.fees.title,
          refreshLabel: t.common.loading,
          onRefresh: () async {
            bloc.add(const FeesEvent.refreshed(force: true));
            await bloc.stream
                .firstWhere((s) => s is! FeesReady || !s.refreshing)
                .timeout(
                  const Duration(seconds: 15),
                  onTimeout: () => bloc.state,
                );
          },
          children: switch (state) {
            FeesLoading() => [
              HSkeleton(enabled: true, child: _body(context, _placeholder)),
            ],
            FeesFailed(:final failure) => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: t.student.fees.loadFailedTitle,
                  message: failureMessage(failure, t),
                  actionLabel: t.common.retry,
                  onAction: () =>
                      bloc.add(const FeesEvent.refreshed(force: true)),
                ),
              ),
            ],
            FeesReady(:final fees) => [_body(context, fees)],
          },
        ),
      ),
    );
  }

  Widget _body(BuildContext context, StudentFees fees) {
    final t = Translations.of(context).student.fees;
    if (!fees.enabled) {
      // Switched off by configuration: say so plainly, no error tone.
      return HCard(
        elevation: HCardElevation.flat,
        child: HEmptyState(
          compact: true,
          icon: HIcons.payment,
          tone: HTone.neutral,
          title: t.unavailableTitle,
          message: t.unavailableBody,
        ),
      );
    }
    final bills = invoicesInOrder(fees);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FeesSummary(fees: fees),
        HSpace.gap4,
        if (bills.isEmpty)
          HCard(
            elevation: HCardElevation.flat,
            child: HText(t.empty, tone: HTextTone.secondary),
          ),
        for (final i in bills) ...[
          InvoiceCard(invoice: i, currency: fees.currency),
          HSpace.gap3,
        ],
      ],
    );
  }
}
