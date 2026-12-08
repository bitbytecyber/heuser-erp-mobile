import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_bloc.dart';

/// The register's pinned bar, within reach of a thumb: where the last send
/// stands (sending, sent at, kept on the phone, refused), "Everyone else
/// present" and Send. Its height only changes when the send status does.
class RegisterFooter extends StatelessWidget {
  /// Creates the bar.
  const RegisterFooter({required this.state, this.timesOk = true, super.key});

  /// The register's state.
  final RegisterState state;

  /// The entered times pass the slot's rules (Send waits until they do).
  final bool timesOk;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.register;
    final c = context.h.colors;
    final bloc = context.read<RegisterBloc>();
    final n = state.changes.length;
    final sending = state.send == SendStatus.sending;
    final status = _status(tr, t);
    final stack = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final rest = HButton.tonal(
      label: t.restPresent,
      onPressed: sending
          ? null
          : () => bloc.add(const RegisterEvent.restPresent()),
    );
    final send = HButton.filled(
      label: n > 0 ? t.saveCount(n: n) : t.save,
      loading: sending,
      onPressed: state.dirty && timesOk && !sending
          ? () => bloc.add(const RegisterEvent.saved())
          : null,
    );
    // The bar stays within reach and on screen at the largest sizes: its
    // text grows to twice the base size, no further.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 2,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.surfaceRaised,
          border: Border(top: BorderSide(color: c.divider)),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            HSpace.gutter,
            HSpace.x3,
            HSpace.gutter,
            HSpace.x3,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (status != null) ...[
                Semantics(liveRegion: true, child: status),
                HSpace.gap2,
              ],
              if (stack) ...[
                rest,
                HSpace.gap2,
                send,
              ] else
                Row(
                  children: [
                    Expanded(child: rest),
                    HSpace.hgap3,
                    Expanded(child: send),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget? _status(Translations tr, Translations$teacher$register$en t) {
    final at = state.sentAt;
    final time = at == null ? '' : hhmm(at.hour * 60 + at.minute);
    return switch (state.send) {
      SendStatus.idle => null,
      SendStatus.sending => _Line(t.sending, tone: HTextTone.secondary),
      SendStatus.sent =>
        (state.result?.openBunkFlags ?? 0) > 0
            ? _Line(
                t.sentFlags(time: time, n: state.result!.openBunkFlags),
                tone: HTextTone.success,
                icon: HIcons.checkCircle,
              )
            : _Line(
                t.sent(time: time),
                tone: HTextTone.success,
                icon: HIcons.checkCircle,
              ),
      SendStatus.queued => _Line(
        t.queued,
        tone: HTextTone.secondary,
        icon: HIcons.offline,
      ),
      SendStatus.failed => _Line(
        t.failed(
          reason: state.sendFailure == null
              ? tr.common.somethingWentWrong
              : failureMessage(state.sendFailure!, tr),
        ),
        tone: HTextTone.danger,
        icon: HIcons.warning,
      ),
    };
  }
}

class _Line extends StatelessWidget {
  const _Line(this.text, {required this.tone, this.icon});
  final String text;
  final HTextTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (icon != null) ...[HIcon(icon!, tone: tone), HSpace.hgap2],
      Expanded(
        child: HText(text, style: HTextStyle.bodySm, tone: tone),
      ),
    ],
  );
}
