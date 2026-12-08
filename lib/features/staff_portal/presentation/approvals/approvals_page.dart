import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_rules.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/approvals/approval_labels.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// Everything waiting on the person, oldest first, in one list; chips
/// narrow it to one kind when more than one is waiting. A row opens the
/// decision sheet; a decided item leaves the list at once and the list is
/// read again. Reads `ReadCubit<ApprovalsInbox>`.
class ApprovalsPage extends StatefulWidget {
  /// Creates the page.
  const ApprovalsPage({required this.onOpen, super.key});

  /// Opens the decision sheet; resolves `true` once it was decided.
  final Future<bool?> Function(ApprovalItem item) onOpen;

  @override
  State<ApprovalsPage> createState() => _ApprovalsPageState();
}

class _ApprovalsPageState extends State<ApprovalsPage> {
  ApprovalKind? _kind;

  Future<void> _open(ApprovalItem item) async {
    final read = context.read<ReadCubit<ApprovalsInbox>>();
    final decided = await widget.onOpen(item);
    if (decided != true || !mounted) return;
    if (read.state case ReadReady(:final value)) {
      read.replace(without(value, item));
    }
    unawaited(read.refresh());
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final a = t.staffPortal.approvals;
    return ReadPage<ApprovalsInbox>(
      title: a.title,
      failedTitle: a.loadFailed,
      showBack: false,
      placeholder: const ApprovalsInbox(
        campus: CampusRef(id: 0),
        kinds: ['leave'],
        items: [
          ApprovalItem(
            kind: ApprovalKind.leave,
            id: '0',
            name: 'Student name',
            startDate: '2026-01-05',
            endDate: '2026-01-06',
            days: 2,
            filedAt: '2026-01-04T10:00:00Z',
          ),
          ApprovalItem(
            kind: ApprovalKind.tutor,
            id: '1',
            name: 'Student name',
            subject: 'Subject',
            filedAt: '2026-01-04T10:00:00Z',
          ),
        ],
      ),
      builder: (context, inbox) {
        if (inbox.kinds.isEmpty) {
          return [_empty(a.noneToDecide, a.noneToDecideBody, HIcons.info)];
        }
        if (inbox.items.isEmpty) {
          return [_empty(a.empty, a.emptyBody, HIcons.checkCircle)];
        }
        final kinds = kindsIn(inbox.items);
        final kind = kinds.contains(_kind) ? _kind : null;
        final shown = ofKind(inbox.items, kind);
        return [
          if (kinds.length > 1) ...[
            Wrap(
              spacing: HSpace.x2,
              runSpacing: HSpace.x2,
              children: [
                HChip(
                  '${a.all} ${inbox.items.length}',
                  selected: kind == null,
                  onTap: () => setState(() => _kind = null),
                ),
                for (final k in kinds)
                  HChip(
                    '${ApprovalLabels.kindName(k, t)} '
                    '${ofKind(inbox.items, k).length}',
                    selected: kind == k,
                    onTap: () => setState(() => _kind = k),
                  ),
              ],
            ),
            HSpace.gap4,
          ],
          HCard(
            elevation: HCardElevation.flat,
            padding: EdgeInsets.zero,
            clip: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, item) in shown.indexed) ...[
                  if (i > 0) const HDivider(),
                  _Row(item: item, onTap: () => unawaited(_open(item))),
                ],
              ],
            ),
          ),
        ];
      },
    );
  }

  Widget _empty(String title, String body, IconData icon) => HCard(
    elevation: HCardElevation.flat,
    child: HEmptyState(compact: true, icon: icon, title: title, message: body),
  );
}

class _Row extends StatelessWidget {
  const _Row({required this.item, required this.onTap});

  final ApprovalItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return WorkRow(
      title: item.name,
      line: [
        ApprovalLabels.rowName(item.kind, t),
        item.line(t),
      ].where((s) => s.isNotEmpty).join(' · '),
      detail: item.asked(t),
      pill: item.coversAssessment
          ? (
              label: t.staffPortal.approvals.missedAssessment,
              tone: HTone.warning,
            )
          : item.held
          ? (label: t.staffPortal.approvals.onHold, tone: HTone.warning)
          : null,
      onTap: onTap,
    );
  }
}
