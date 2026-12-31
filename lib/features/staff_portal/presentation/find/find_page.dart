import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// Find a student: a search field (searched 350 ms after typing stops; a
/// newer search wins over an older one still on its way), then the
/// matches by name; a row opens the student. Students outside the
/// person's campus never come back (the server scopes the search). Reads
/// `LookupCubit<String, List<FoundStudent>>`; [allowed] false says Find is
/// not part of the role instead.
class FindPage extends StatefulWidget {
  /// Creates the page.
  const FindPage({required this.onOpen, this.allowed = true, super.key});

  /// Opens a student.
  final ValueChanged<FoundStudent> onOpen;

  /// Whether the person may look students up (`student.view`).
  final bool allowed;

  @override
  State<FindPage> createState() => _FindPageState();
}

class _FindPageState extends State<FindPage> {
  /// How long typing must stop before a search goes (not an animation, so
  /// not a motion token).
  static const _pause = Duration(milliseconds: 350);

  Timer? _debounce;
  String _query = '';

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _changed(String q) {
    _debounce?.cancel();
    _query = q.trim();
    final cubit = context.read<LookupCubit<String, List<FoundStudent>>>();
    if (_query.isEmpty) {
      unawaited(cubit.load(null));
      return;
    }
    _debounce = Timer(_pause, () => unawaited(cubit.load(_query)));
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final f = t.staffPortal.find;
    final cubit = context.watch<LookupCubit<String, List<FoundStudent>>>();
    Widget note(String text, IconData icon) => HCard(
      elevation: HCardElevation.flat,
      child: HEmptyState(compact: true, icon: icon, title: text),
    );
    return HLargeTitleScaffold(
      title: f.title,
      showBack: false,
      children: [
        if (!widget.allowed)
          note(f.notAllowed, HIcons.lock)
        else ...[
          HTextField(
            hint: f.searchHint,
            leadingIcon: HIcons.search,
            textInputAction: TextInputAction.search,
            autocorrect: false,
            enableSuggestions: false,
            onChanged: _changed,
          ),
          HSpace.gap4,
          ...switch (cubit.state) {
            null => [note(f.prompt, HIcons.search)],
            ReadLoading() => [
              HSkeleton(
                enabled: true,
                child: Column(
                  children: [
                    for (var i = 0; i < 4; i++)
                      const WorkRow(title: 'Student name', line: '2026000000'),
                  ],
                ),
              ),
            ],
            ReadFailed(:final failure) => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: f.failed,
                  message: failureMessage(failure, t),
                  actionLabel: t.common.retry,
                  onAction: () => cubit.load(_query),
                ),
              ),
            ],
            ReadReady(:final value) when value.isEmpty => [
              note(f.noResults(query: _query), HIcons.search),
            ],
            ReadReady(:final value) => [
              HCard(
                elevation: HCardElevation.flat,
                padding: EdgeInsets.zero,
                clip: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (i, s) in value.indexed) ...[
                      if (i > 0) const HDivider(),
                      WorkRow(
                        title: s.fullName,
                        line: [
                          s.stdId,
                          if (s.status.isNotEmpty) s.status,
                        ].join(' · '),
                        pill: s.frozen
                            ? (
                                label: t.counselling.frozenPill,
                                tone: HTone.danger,
                              )
                            : s.flagged
                            ? (
                                label: t.counselling.flaggedPill,
                                tone: HTone.warning,
                              )
                            : null,
                        onTap: () => widget.onOpen(s),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          },
        ],
      ],
    );
  }
}
