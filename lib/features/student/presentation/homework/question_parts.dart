import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/question_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_filters.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_labels.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

/// The thread: subject, status, the messages (the teacher's tinted), and
/// what the student may do here.
class QuestionThreadBody extends StatelessWidget {
  /// Creates the body.
  const QuestionThreadBody({
    required this.question,
    this.busy = false,
    this.onFollow,
    this.onResolve,
    super.key,
  });

  /// The question with its messages.
  final HomeworkQuestion question;

  /// A write is out.
  final bool busy;

  /// Follow / unfollow.
  final VoidCallback? onFollow;

  /// Resolve (`true`) or reopen.
  final ValueChanged<bool>? onResolve;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final h = t.student.homework;
    final q = t.student.question;
    final x = question;
    final (status, tone) = questionPill(x.status, t);
    final teacher = x.teacherName;
    final followers = x.followerCount > 0
        ? h.sameQuestion(n: x.followerCount)
        : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(x.subject, style: HTextStyle.headlineSm),
        HSpace.gap2,
        Wrap(
          spacing: HSpace.x2,
          runSpacing: HSpace.x1,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            StatusMark(status, tone: tone),
            if (x.isPrivate) StatusMark(h.private),
            if (teacher != null)
              HText(
                q.askedTo(teacher: teacher),
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
          ],
        ),
        for (final m in x.messages) ...[
          HSpace.gap3,
          _Message(message: m, mine: x.isMine && !m.fromStaff),
        ],
        HSpace.gap4,
        if (followers != null) ...[
          HText(followers, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          HSpace.gap3,
        ],
        if (canFollow(x))
          HButton.outline(
            label: x.isFollowing ? q.following : q.follow,
            icon: x.isFollowing ? HIcons.checkCircle : HIcons.add,
            onPressed: busy ? null : onFollow,
          ),
        if (canResolve(x))
          HButton.outline(
            label: q.resolve,
            icon: HIcons.check,
            loading: busy,
            onPressed: busy ? null : () => onResolve?.call(true),
          ),
        if (canReopen(x))
          HButton.outline(
            label: q.reopen,
            icon: HIcons.refresh,
            loading: busy,
            onPressed: busy ? null : () => onResolve?.call(false),
          ),
        if (x.status == QuestionStatus.closed)
          _Note(q.closedNote)
        else if (x.viewerRole == QuestionRole.peer) ...[
          HSpace.gap3,
          _Note(q.peerNote),
        ],
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.message, required this.mine});
  final QuestionMessage message;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final c = context.h.colors;
    final m = message;
    final who = mine
        ? t.student.question.you
        : m.authorName.isEmpty
        ? t.student.question.aStudent
        : m.authorName;
    final at = m.createdAt == null ? null : DateTime.tryParse(m.createdAt!);
    final when = at == null ? null : whenLabel(at.toLocal(), DateTime.now(), t);
    return HCard(
      elevation: HCardElevation.flat,
      color: m.fromStaff ? c.brandSoft : null,
      borderColor: m.fromStaff ? c.brandSoft : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(
            [who, ?when].join(' · '),
            style: HTextStyle.labelMd,
            color: m.fromStaff ? c.brandStrong : null,
            tone: HTextTone.secondary,
          ),
          HSpace.gap2,
          HText(m.body, style: HTextStyle.bodyLg),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const HIcon(HIcons.info, size: HIconSize.sm, tone: HTextTone.secondary),
      HSpace.hgap2,
      Expanded(
        child: HText(text, style: HTextStyle.bodySm, tone: HTextTone.secondary),
      ),
    ],
  );
}

/// The reply box pinned under the thread.
class ReplyBar extends StatelessWidget {
  /// Creates the bar.
  const ReplyBar({
    required this.controller,
    required this.busy,
    required this.onSend,
    super.key,
  });

  /// The reply text.
  final TextEditingController controller;

  /// Sending.
  final bool busy;

  /// Sends the trimmed text.
  final ValueChanged<String> onSend;

  @override
  Widget build(BuildContext context) {
    final q = Translations.of(context).student.question;
    final c = context.h.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.surfaceRaised,
        border: Border(top: BorderSide(color: c.divider)),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          HSpace.gutter,
          HSpace.x3,
          HSpace.x2,
          HSpace.x3 + MediaQuery.paddingOf(context).bottom,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: HTextField(
                controller: controller,
                hint: q.replyHint,
                minLines: 1,
                maxLines: 5,
                enabled: !busy,
              ),
            ),
            HSpace.hgap2,
            ListenableBuilder(
              listenable: controller,
              builder: (context, _) => HIconButton(
                icon: HIcons.send,
                variant: HIconButtonVariant.filled,
                semanticsLabel: q.send,
                onPressed: busy || controller.text.trim().isEmpty
                    ? null
                    : () => onSend(controller.text),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A status as a pill; at large text, where a one-line pill would not fit,
/// as plain toned words that wrap.
class StatusMark extends StatelessWidget {
  /// Creates the mark.
  const StatusMark(this.label, {this.tone = HTone.neutral, super.key});

  /// The words.
  final String label;

  /// The tone.
  final HTone tone;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.textScalerOf(context).scale(1) <= largeTextScale) {
      return HStatusPill(label, tone: tone);
    }
    final c = context.h.colors;
    return HText(
      label,
      style: HTextStyle.labelMd,
      color: switch (tone) {
        HTone.brand => c.brand,
        HTone.success => c.success,
        HTone.warning => c.warning,
        HTone.danger => c.danger,
        HTone.info => c.info,
        HTone.neutral => c.textSecondary,
      },
    );
  }
}
