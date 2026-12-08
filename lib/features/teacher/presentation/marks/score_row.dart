import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_rules.dart';

/// One student on the marks sheet: name and ID, and the mark as it stands
/// on the phone (typed here, else the server's) in the figure face, or
/// Absent / Excused / not entered. The row the pad types into is ringed in
/// the brand; a row the server refused is ringed in danger.
class ScoreRow extends StatelessWidget {
  /// Creates the row.
  const ScoreRow({
    required this.candidate,
    required this.entry,
    required this.max,
    required this.editable,
    required this.selected,
    required this.unsent,
    this.refused = false,
    this.onTap,
    super.key,
  });

  /// The student.
  final Candidate candidate;

  /// The mark on screen.
  final ScoreEntry? entry;

  /// The sitting's maximum.
  final double max;

  /// The caller may change it.
  final bool editable;

  /// The pad types into this row.
  final bool selected;

  /// Typed here and not yet taken by the server.
  final bool unsent;

  /// The server refused this row.
  final bool refused;

  /// Picks the row.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.marks;
    final c = context.h.colors;
    final e = entry;
    final (String value, HTextTone tone) = switch (e) {
      null => (t.notEntered, HTextTone.tertiary),
      (state: Score.zero, text: _) => (t.absent, HTextTone.danger),
      (state: Score.excused, text: _) => (t.excused, HTextTone.secondary),
      (state: _, :final text) when text.isEmpty => (
        t.notEntered,
        HTextTone.tertiary,
      ),
      (state: _, :final text) => (text, HTextTone.primary),
    };
    final figure = e != null && e.state == Score.sat && e.text.isNotEmpty;
    final ring = refused ? c.danger : (selected ? c.brand : null);
    final big = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final name = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HText(candidate.fullName, style: HTextStyle.titleSm),
        HText(
          candidate.stdId,
          style: HTextStyle.bodySm,
          tone: HTextTone.tertiary,
        ),
      ],
    );
    return _Reveal(
      selected: selected,
      child: HPressable(
        onPressed: editable ? onTap : null,
        pressedScale: 1,
        semanticsLabel:
            '${candidate.fullName}, ${candidate.stdId}. $value'
            '${figure ? ' ${t.outOf(max: formatMarks(max))}' : ''}',
        excludeChildSemantics: true,
        builder: (context, _) => AnimatedContainer(
          duration: context.h.motion.of(context.h.motion.fast),
          margin: const EdgeInsets.symmetric(vertical: HSpace.x1 / 2),
          padding: const EdgeInsets.symmetric(
            horizontal: HSpace.x3,
            vertical: HSpace.x2,
          ),
          decoration: BoxDecoration(
            color: selected ? c.brandSoft : c.surfaceRaised,
            borderRadius: HRadius.mdAll,
            border: Border.all(
              color: ring ?? c.divider,
              width: ring == null ? 1 : 2,
            ),
          ),
          child: Flex(
            // Name and mark side by side; the mark under the name at
            // large text, so neither is squeezed.
            direction: big ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: big
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              if (big) name else Expanded(child: name),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (unsent) ...[
                    const HIcon(
                      HIcons.dot,
                      size: HIconSize.sm,
                      tone: HTextTone.brand,
                    ),
                    HSpace.hgap1,
                  ],
                  HText(
                    value,
                    style: figure ? HTextStyle.figure : HTextStyle.labelLg,
                    tone: tone,
                  ),
                  if (!editable) ...[
                    HSpace.hgap2,
                    const HIcon(
                      HIcons.lock,
                      size: HIconSize.sm,
                      tone: HTextTone.tertiary,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Scrolls the row into view above the pad when it becomes the one typed
/// into (Next moved to it, or the server refused it).
class _Reveal extends StatefulWidget {
  const _Reveal({required this.selected, required this.child});

  final bool selected;
  final Widget child;

  @override
  State<_Reveal> createState() => _RevealState();
}

class _RevealState extends State<_Reveal> {
  @override
  void didUpdateWidget(_Reveal old) {
    super.didUpdateWidget(old);
    if (widget.selected && !old.selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        Scrollable.ensureVisible(
          context,
          alignment: 0.4,
          duration: context.h.motion.of(context.h.motion.standard),
        ).ignore();
      });
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
