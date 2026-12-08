import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_cubit.dart';

/// "Minahil has left the college": shown on a read-only Ward wherever
/// something could otherwise be asked or sent.
class ReadOnlyNotice extends StatelessWidget {
  /// Creates the notice for [ward].
  const ReadOnlyNotice(this.ward, {super.key});

  /// The Ward.
  final Ward ward;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.ward;
    return HCard(
      elevation: HCardElevation.flat,
      color: context.h.colors.infoSoft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HIcon(HIcons.info, tone: HTextTone.info),
          HSpace.hgap3,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(
                  t.readOnlyTitle(name: ward.firstName),
                  style: HTextStyle.titleSm,
                ),
                HSpace.gap1,
                HText(
                  t.readOnlyBody,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A Ward screen's first load failed. A `404` means the Ward's records have
/// closed (or the link was removed): say so and re-read the Wards, so the
/// switcher drops them. Anything else offers a retry.
class WardFailureView extends StatelessWidget {
  /// Creates the view.
  const WardFailureView({
    required this.failure,
    required this.title,
    required this.onRetry,
    super.key,
  });

  /// What went wrong.
  final Failure failure;

  /// "Couldn't load …".
  final String title;

  /// Tries again.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final closed = failure is NotFound;
    return HCard(
      elevation: HCardElevation.flat,
      child: HEmptyState(
        compact: true,
        icon: closed ? HIcons.lock : HIcons.warning,
        tone: closed ? HTone.neutral : HTone.warning,
        title: closed ? t.parent.ward.closedTitle : title,
        message: closed ? t.parent.ward.closedBody : failureMessage(failure, t),
        actionLabel: t.common.retry,
        onAction: closed ? () => context.read<WardCubit>().refresh() : onRetry,
      ),
    );
  }
}
