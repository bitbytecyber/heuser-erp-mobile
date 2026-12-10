import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/session_check.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_cubits.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/widgets/counselling_labels.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// The check of a proposed time: nothing until a day and time are picked,
/// then the student's classes it falls in (going ahead excuses them, and
/// must be confirmed) and their open flags; or "no classes at that time".
class ClashCard extends StatelessWidget {
  /// Creates the card.
  const ClashCard({
    required this.check,
    required this.acknowledged,
    required this.onAcknowledge,
    this.mustConfirm = false,
    super.key,
  });

  /// The check.
  final LookupCubit<CheckKey, SessionCheck> check;

  /// The counsellor confirmed going ahead.
  final bool acknowledged;

  /// Confirms (or takes back) going ahead.
  final ValueChanged<bool> onAcknowledge;

  /// Sending was tried without confirming.
  final bool mustConfirm;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.counselling;
    return BlocBuilder<
      LookupCubit<CheckKey, SessionCheck>,
      ReadState<SessionCheck>?
    >(
      bloc: check,
      builder: (context, s) => switch (s) {
        null => HText(
          t.checkHint,
          style: HTextStyle.bodySm,
          tone: HTextTone.tertiary,
        ),
        ReadLoading() => HText(
          t.checking,
          style: HTextStyle.bodySm,
          tone: HTextTone.secondary,
        ),
        ReadFailed(:final failure) => HText(
          failureMessage(failure, tr),
          style: HTextStyle.bodySm,
          tone: HTextTone.danger,
        ),
        ReadReady(:final value) => HCard(
          elevation: HCardElevation.flat,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (value.classes.isEmpty)
                HText(t.noClash, tone: HTextTone.success)
              else ...[
                HText(
                  t.clashTitle(n: value.classes.length),
                  style: HTextStyle.titleSm,
                ),
                for (final c in value.classes)
                  HText(
                    t.clashLine(
                          subject: c.subject,
                          from: c.startsAt,
                          to: c.endsAt,
                        ) +
                        (c.assessment ? ' · ${t.assessment}' : ''),
                    style: HTextStyle.bodySm,
                  ),
                HSpace.gap2,
                HCheckbox(
                  value: acknowledged,
                  label: t.clashGoAhead,
                  onChanged: onAcknowledge,
                ),
                if (mustConfirm) _Shown(t.clashConfirm),
              ],
              if (value.counsellingFlag case final f?) ...[
                HSpace.gap2,
                HText(
                  t.flaggedNow(note: f.note),
                  style: HTextStyle.bodySm,
                  tone: HTextTone.warning,
                ),
              ],
              for (final f in value.thresholdFlags)
                HText(
                  t.thresholdLine(
                    level: f.level,
                    course: f.course ?? t.overall,
                    percent: percentText(f.percent),
                  ),
                  style: HTextStyle.bodySm,
                  tone: HTextTone.warning,
                ),
            ],
          ),
        ),
      },
    );
  }
}

/// An error that scrolls itself into view when it appears, clear of the
/// pinned send button.
class _Shown extends StatefulWidget {
  const _Shown(this.message);
  final String message;

  @override
  State<_Shown> createState() => _ShownState();
}

class _ShownState extends State<_Shown> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Scrollable.ensureVisible(
        context,
        alignment: 0.6,
        duration: context.h.motion.of(context.h.motion.standard),
      ).ignore();
    });
  }

  @override
  Widget build(BuildContext context) =>
      HText(widget.message, style: HTextStyle.bodySm, tone: HTextTone.danger);
}
