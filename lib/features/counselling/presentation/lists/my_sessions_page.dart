import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/sessions/session_row.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// My sessions: the ones proposed and still to happen (soonest first),
/// then the rest, newest first. Reads `ReadCubit<SessionList>`.
class MySessionsPage extends StatelessWidget {
  /// Creates the page.
  const MySessionsPage({required this.onOpen, super.key});

  /// Opens a session.
  final void Function(CounsellingSession s) onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    return ReadPage<SessionList>(
      title: t.mySessions,
      failedTitle: t.historyFailed,
      placeholder: const SessionList(
        sessions: [
          CounsellingSession(
            id: 0,
            studentName: 'Student name',
            scheduledAt: '2026-12-03T09:00:00Z',
          ),
          CounsellingSession(
            id: 1,
            studentName: 'Student name',
            heldOn: '2026-11-30',
            status: 'held',
          ),
        ],
      ),
      builder: (context, list) {
        final coming = [
          for (final s in list.sessions)
            if (s.isProposed) s,
        ]..sort((a, b) => (a.scheduledAt ?? '').compareTo(b.scheduledAt ?? ''));
        final past = [
          for (final s in list.sessions)
            if (!s.isProposed) s,
        ]..sort((a, b) => (b.when ?? '').compareTo(a.when ?? ''));
        Widget row(CounsellingSession s) =>
            SessionRow(session: s, withStudent: true, onTap: () => onOpen(s));
        return [
          SectionCard(
            title: t.upcoming,
            empty: t.noUpcoming,
            rows: [for (final s in coming) row(s)],
          ),
          HSpace.gap4,
          SectionCard(
            title: t.past,
            empty: t.noPast,
            rows: [for (final s in past) row(s)],
          ),
        ];
      },
    );
  }
}
