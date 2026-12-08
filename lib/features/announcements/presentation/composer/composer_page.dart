import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/audience_options.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/announcement_draft.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/audience.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/composer/audience_card.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/composer/composer_actions.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/composer/composer_cubit.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/composer/send_confirm_sheet.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// Writes or finishes an announcement, as the web composer does: the
/// title, the message, how important it is, who it reaches (with the
/// server's live count) and whether it also goes by email. "Save draft"
/// keeps it on the server for later (here or on the web); "Send" asks
/// once more, naming how many people it reaches, then sends it now. Closes
/// with `true` once saved or sent. Reads [ComposerCubit] and a
/// `LookupCubit<Audience, AudiencePreview>`; [onPick] opens the picker.
class ComposerPage extends StatefulWidget {
  /// Creates the page.
  const ComposerPage({required this.onPick, super.key});

  /// Opens the audience picker over the audience so far.
  final Future<Audience?> Function(Audience current) onPick;

  @override
  State<ComposerPage> createState() => _ComposerPageState();
}

class _ComposerPageState extends State<ComposerPage> {
  late final ComposerCubit _cubit = context.read<ComposerCubit>();
  late final _title = TextEditingController(text: _cubit.state.draft.title);
  late final _body = TextEditingController(text: _cubit.state.draft.body);
  late final AnnouncementDraft _opened = _cubit.state.draft;

  /// Whether closing now would lose something typed.
  bool get _dirty => !sameDraft(_cubit.state.draft, _opened);

  Future<void> _close() async {
    final t = Translations.of(context);
    if (_dirty) {
      final drop = await HDialog.confirm(
        context,
        title: t.announcements.discardTitle,
        message: t.announcements.discardBody,
        confirmLabel: t.announcements.discard,
        cancelLabel: t.announcements.keepEditing,
        destructive: true,
      );
      if (!drop || !mounted) return;
    }
    Navigator.of(context).pop(false);
  }

  @override
  void initState() {
    super.initState();
    _preview(_cubit.state.draft.audience);
  }

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  /// Names people a saved draft only knew by id, from the preview.
  void _nameFrom(AudiencePreview p) {
    final a = _cubit.state.draft.audience;
    final named = {
      for (final e in a.people.entries)
        e.key: e.value.startsWith('#')
            ? p.sampleUsers
                      .where((u) => u.id == e.key)
                      .firstOrNull
                      ?.displayName ??
                  e.value
            : e.value,
    };
    if (named.toString() != a.people.toString()) {
      _cubit.edit((d) => d.copyWith(audience: a.copyWith(people: named)));
    }
  }

  void _preview(Audience a) => unawaited(
    context.read<LookupCubit<Audience, AudiencePreview>>().load(
      a.isEmpty ? null : a,
    ),
  );

  Future<void> _pick() async {
    final picked = await widget.onPick(_cubit.state.draft.audience);
    if (picked == null || !mounted) return;
    _cubit.edit((d) => d.copyWith(audience: picked));
    _preview(picked);
  }

  Future<void> _send() async {
    if (!_cubit.canSend) {
      await _cubit.send(); // shows what is missing
      return;
    }
    final preview = context
        .read<LookupCubit<Audience, AudiencePreview>>()
        .state;
    final t = Translations.of(context).announcements;
    if (preview is! ReadReady<AudiencePreview> || preview.value.count == 0) {
      HToast.error(
        context,
        preview is ReadReady<AudiencePreview>
            ? t.reachesNobody
            : t.waitForCount,
      );
      return;
    }
    final go = await SendConfirmSheet.ask(
      context,
      draft: _cubit.state.draft,
      preview: preview.value,
    );
    if (go && mounted) await _cubit.send();
  }

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.announcements;
    return BlocListener<
      LookupCubit<Audience, AudiencePreview>,
      ReadState<AudiencePreview>?
    >(
      listener: (context, p) {
        if (p case ReadReady(:final value)) _nameFrom(value);
      },
      child: BlocConsumer<ComposerCubit, ComposerState>(
        listenWhen: (a, b) =>
            (a.sent == null && b.sent != null) ||
            (a.saved != b.saved && b.saved != null) ||
            (a.failure == null && b.failure != null),
        listener: (context, s) {
          if (s.sent != null) {
            unawaited(HHaptics.success());
            HToast.success(context, t.sentToast);
            Navigator.of(context).pop(true);
          } else if (s.failure case final f?) {
            unawaited(HHaptics.error());
            HToast.error(context, failureMessage(f, tr));
          } else if (s.saved != null) {
            HToast.success(context, t.savedToast);
            Navigator.of(context).pop(true);
          }
        },
        builder: (context, s) {
          final problems = s.checked
              ? draftProblems(s.draft, forSend: s.busy != ComposerBusy.saving)
              : const <DraftProblem>{};
          final done = s.sent != null || s.saved != null;
          return PopScope(
            canPop: done || !_dirty,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop && s.busy == null) unawaited(_close());
            },
            child: HLargeTitleScaffold(
              title: s.draft.id == null ? t.newTitle : t.editTitle,
              showBack: false,
              actions: [
                HIconButton(
                  icon: HIcons.close,
                  semanticsLabel: tr.common.close,
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ],
              bottomBar: ComposerActions(
                busy: s.busy,
                onSave: () => unawaited(_cubit.saveDraft()),
                onSend: () => unawaited(_send()),
              ),
              children: [
                HTextField(
                  controller: _title,
                  label: t.titleField,
                  required: true,
                  maxLength: announcementTitleMax,
                  textCapitalization: TextCapitalization.sentences,
                  error: problems.contains(DraftProblem.noTitle)
                      ? t.needTitle
                      : problems.contains(DraftProblem.titleTooLong)
                      ? t.titleTooLong
                      : null,
                  onChanged: (v) => _cubit.edit((d) => d.copyWith(title: v)),
                ),
                HSpace.gap4,
                HTextField(
                  controller: _body,
                  label: t.bodyField,
                  hint: t.bodyHint,
                  required: true,
                  minLines: 5,
                  maxLines: 12,
                  textCapitalization: TextCapitalization.sentences,
                  error: problems.contains(DraftProblem.noBody)
                      ? t.needBody
                      : null,
                  onChanged: (v) => _cubit.edit((d) => d.copyWith(body: v)),
                ),
                HSpace.gap6,
                HText(t.importance, style: HTextStyle.labelMd),
                HSpace.gap2,
                HSegmented<String>(
                  segments: [
                    HSegment(value: 'normal', label: t.priorityNormal),
                    HSegment(value: 'high', label: t.priorityHigh),
                    HSegment(value: 'urgent', label: t.priorityUrgent),
                  ],
                  value: s.draft.priority,
                  onChanged: (v) => _cubit.edit((d) => d.copyWith(priority: v)),
                ),
                HSpace.gap2,
                HText(
                  switch (s.draft.priority) {
                    'urgent' => t.urgentHint,
                    'high' => t.highHint,
                    _ => t.normalHint,
                  },
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
                HSpace.gap6,
                AudienceCard(
                  audience: s.draft.audience,
                  missing: problems.contains(DraftProblem.noAudience),
                  onPick: () => unawaited(_pick()),
                  onRemove: (a) {
                    _cubit.edit((d) => d.copyWith(audience: a));
                    _preview(a);
                  },
                ),
                HSpace.gap4,
                HSwitch(
                  value: s.draft.email,
                  label: t.alsoEmail,
                  description: t.alsoEmailHint,
                  onChanged: (v) => _cubit.edit((d) => d.copyWith(email: v)),
                ),
                if (s.failure case final f?) ...[
                  HSpace.gap3,
                  HText(
                    failureMessage(f, tr),
                    style: HTextStyle.bodySm,
                    tone: HTextTone.danger,
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
