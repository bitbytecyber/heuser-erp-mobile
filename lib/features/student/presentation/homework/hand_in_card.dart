import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/files/file_source_sheet.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/detail_cards.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/hand_in_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// The student's work: what they handed in (read only once marked), or the
/// answer box, the files to send and Hand in (again). Reads [HandInCubit].
class HandInCard extends StatefulWidget {
  /// Creates the card.
  const HandInCard({required this.item, super.key});

  /// The piece (detail).
  final HomeworkItem item;

  @override
  State<HandInCard> createState() => _HandInCardState();
}

class _HandInCardState extends State<HandInCard> {
  late final TextEditingController _text;

  @override
  void initState() {
    super.initState();
    _text = TextEditingController(text: context.read<HandInCubit>().state.text);
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final h = t.student.homework;
    final item = widget.item;
    final sub = item.submission;
    final sent = sub?.attachments ?? const <HomeworkFile>[];
    final handedIn = isHandedIn(item);
    return BlocListener<HandInCubit, HandInState>(
      // The cubit seeds or resets the text: mirror it in the box.
      listenWhen: (a, b) =>
          b.text != _text.text && (!b.edited || b.sent != null),
      listener: (context, s) => _text.text = s.text,
      child: HCard(
        elevation: HCardElevation.flat,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HText(
              handedIn ? h.yourWork : h.handInTitle,
              style: HTextStyle.titleMd,
            ),
            if (!canHandIn(item)) ...[
              HSpace.gap2,
              if ((sub?.text ?? '').trim().isNotEmpty)
                HText(sub!.text, style: HTextStyle.bodyLg)
              else if (sent.isEmpty)
                HText(h.nothingHandedIn, tone: HTextTone.secondary),
              ..._sent(sent, h.handedInFiles),
              HSpace.gap3,
              HText(
                h.markedNote,
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
            ] else
              ..._form(context, t, sent, handedIn: handedIn),
          ],
        ),
      ),
    );
  }

  List<Widget> _sent(List<HomeworkFile> files, String label) => [
    if (files.isNotEmpty) ...[
      HSpace.gap3,
      HText(label, style: HTextStyle.labelMd, tone: HTextTone.secondary),
      for (final f in files) FileRow(file: f, inset: 0),
    ],
  ];

  List<Widget> _form(
    BuildContext context,
    Translations t,
    List<HomeworkFile> sent, {
    required bool handedIn,
  }) {
    final h = t.student.homework;
    final cubit = context.read<HandInCubit>();
    final s = context.watch<HandInCubit>().state;
    final problem = switch (s.problem) {
      HandInProblem.empty => h.problemEmpty,
      HandInProblem.tooManyFiles => h.problemTooManyFiles,
      HandInProblem.fileTooLarge => h.problemFileTooLarge,
      null => s.failure == null ? null : serverText(s.failure!, t),
    };
    return [
      if (handedIn) ...[
        HSpace.gap1,
        HText(
          h.replaceNote,
          style: HTextStyle.bodySm,
          tone: HTextTone.secondary,
        ),
      ],
      ..._sent(sent, h.handedInFiles),
      HSpace.gap3,
      HTextField(
        controller: _text,
        label: h.answerLabel,
        hint: h.answerHint,
        minLines: 3,
        maxLines: 10,
        enabled: !s.sending,
        onChanged: cubit.textChanged,
      ),
      for (final (i, f) in s.files.indexed)
        Padding(
          padding: const EdgeInsets.only(top: HSpace.x2),
          child: Row(
            children: [
              _Thumb(path: f.path, name: f.name),
              HSpace.hgap3,
              Expanded(child: HText(f.name, style: HTextStyle.titleSm)),
              HIconButton(
                icon: HIcons.close,
                semanticsLabel: '${t.common.remove} ${f.name}',
                onPressed: s.sending ? null : () => cubit.remove(i),
              ),
            ],
          ),
        ),
      HSpace.gap3,
      HButton.outline(
        label: h.addFile,
        icon: HIcons.camera,
        onPressed: s.sending
            ? null
            : () async {
                final source = await FileSourceSheet.show(
                  context,
                  fileLabel: h.pickDocument,
                );
                if (source != null) await cubit.pick(source);
              },
      ),
      if (problem != null && problem.isNotEmpty) ...[
        HSpace.gap3,
        HText(problem, tone: HTextTone.danger),
      ],
      HSpace.gap3,
      HButton.filled(
        label: handedIn ? h.handInAgain : h.handIn,
        icon: HIcons.upload,
        loading: s.sending,
        onPressed: s.sending ? null : () => unawaited(cubit.submit()),
      ),
    ];
  }
}

/// A picked photo's thumbnail, or a file glyph.
class _Thumb extends StatelessWidget {
  const _Thumb({required this.path, required this.name});
  final String path;
  final String name;

  @override
  Widget build(BuildContext context) {
    final photo = RegExp(r'\.(jpe?g|png|webp|heic)$')
        .hasMatch(name.toLowerCase());
    if (!photo) {
      return const SizedBox.square(
        dimension: HSpace.x10,
        child: Center(child: HIcon(HIcons.file, tone: HTextTone.secondary)),
      );
    }
    return ClipRRect(
      borderRadius: HRadius.smAll,
      child: Image.file(
        File(path),
        width: HSpace.x10,
        height: HSpace.x10,
        fit: BoxFit.cover,
        cacheWidth: 120,
        errorBuilder: (_, _, _) => const HIcon(HIcons.gallery),
      ),
    );
  }
}
