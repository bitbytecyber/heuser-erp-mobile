import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_row.dart';

/// The register's students as slivers (built lazily, a class can hold a
/// hundred): first those the caller can mark, in the roster's order, then
/// those not in class (no gate entry, on leave, suspended, called to an
/// office). Which group a row is in never changes while marking, so rows
/// never jump.
List<Widget> registerList({
  required SessionRegister register,
  required Map<int, MarkState> draft,
  required void Function(int student, MarkState mark)? onMark,
}) {
  final open = [
    for (final s in register.students)
      if (isOpen(s, register)) s,
  ];
  final rest = [
    for (final s in register.students)
      if (!isOpen(s, register)) s,
  ];
  if (register.students.isEmpty) {
    return [const _Pad(child: _Empty())];
  }
  return [
    if (open.isNotEmpty) ...[
      _Pad(child: _Heading((t) => t.toMarkSection, open.length)),
      _Group(rows: open, register: register, draft: draft, onMark: onMark),
    ],
    if (rest.isNotEmpty) ...[
      _Pad(child: _Heading((t) => t.notInClassSection, rest.length)),
      _Group(rows: rest, register: register, draft: draft, onMark: onMark),
    ],
  ];
}

class _Pad extends StatelessWidget {
  const _Pad({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: const EdgeInsets.fromLTRB(
      HSpace.gutter,
      HSpace.x5,
      HSpace.gutter,
      HSpace.x2,
    ),
    sliver: SliverToBoxAdapter(child: child),
  );
}

class _Heading extends StatelessWidget {
  const _Heading(this.title, this.count);
  final String Function(Translations$teacher$register$en t) title;
  final int count;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Row(
      children: [
        Expanded(
          child: HText(
            title(Translations.of(context).teacher.register),
            style: HTextStyle.titleMd,
          ),
        ),
        HText(
          '$count',
          style: HTextStyle.figure,
          tone: HTextTone.secondary,
          tabular: true,
        ),
      ],
    ),
  );
}

/// One flat hairline card of rows.
class _Group extends StatelessWidget {
  const _Group({
    required this.rows,
    required this.register,
    required this.draft,
    required this.onMark,
  });

  final List<RegisterStudent> rows;
  final SessionRegister register;
  final Map<int, MarkState> draft;
  final void Function(int student, MarkState mark)? onMark;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: HSpace.gutter),
      sliver: DecoratedSliver(
        decoration: BoxDecoration(
          color: c.surfaceRaised,
          borderRadius: BorderRadius.circular(HRadius.lg),
          border: Border.all(color: c.outlineSoft),
        ),
        sliver: SliverList.builder(
          itemCount: rows.length,
          itemBuilder: (context, i) {
            final s = rows[i];
            return DecoratedBox(
              decoration: BoxDecoration(
                border: i == 0
                    ? null
                    : Border(top: BorderSide(color: c.divider)),
              ),
              child: RegisterRow(
                key: ValueKey(s.student),
                row: s,
                register: register,
                mark: draft[s.student],
                onMark: onMark == null ? null : (m) => onMark!(s.student, m),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) => HCard(
    elevation: HCardElevation.flat,
    child: HEmptyState(
      compact: true,
      icon: HIcons.person,
      title: Translations.of(context).teacher.register.empty,
    ),
  );
}
