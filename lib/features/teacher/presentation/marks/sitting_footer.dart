import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sitting_bloc.dart';

/// The sheet's pinned bar while the pad is closed: where the marks stand
/// (sending, kept on the phone, refused) and Send.
class SittingFooter extends StatelessWidget {
  /// Creates the bar.
  const SittingFooter({required this.state, super.key});

  /// The sheet's state.
  final SittingState state;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.marks;
    final c = context.h.colors;
    final n = state.changes.length;
    final sending = state.send == MarksSend.sending;
    final status = switch (state.send) {
      MarksSend.queued => (t.queued, HTextTone.secondary),
      MarksSend.failed when state.sendFailure != null => (
        t.failed(reason: failureMessage(state.sendFailure!, tr)),
        HTextTone.danger,
      ),
      _ => null,
    };
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.6,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.surfaceRaised,
          border: Border(top: BorderSide(color: c.divider)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HSpace.gutter),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (status != null) ...[
                HText(status.$1, style: HTextStyle.bodySm, tone: status.$2),
                HSpace.gap2,
              ],
              HButton.filled(
                label: sending
                    ? t.sending
                    : (n > 0 ? t.save(n: n) : t.saveNothing),
                loading: sending,
                onPressed: n > 0 && !sending
                    ? () => context.read<SittingBloc>().add(
                        const SittingEvent.saved(),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
