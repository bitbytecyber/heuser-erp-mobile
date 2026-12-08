import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/overview_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/overview_parts.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';
import 'package:intl/intl.dart';

/// The student's overview, as the web portal's home and "My subjects" show
/// it: who they are, this year's programme, subjects with their teachers
/// and lab groups, and the contact details on their profile. It stays
/// readable under a Restriction, which it names at the top (with Appeals
/// while suspended). Reads [OverviewBloc].
class OverviewPage extends StatelessWidget {
  /// Creates the page.
  const OverviewPage({
    this.onSubject,
    this.onChanges,
    this.onAppeals,
    this.onEditContact,
    super.key,
  });

  /// Opens "Edit your details"; completes with the saved details (not
  /// under a Restriction, as the rest of the portal).
  final Future<ProfileContact?> Function(ProfileContact contact)? onEditContact;

  /// Opens a subject's attendance (not under a Restriction).
  final ValueChanged<OverviewSubject>? onSubject;

  /// Opens Subject changes (not under a Restriction).
  final VoidCallback? onChanges;

  /// Opens Appeals (offered while suspended).
  final VoidCallback? onAppeals;

  static const _placeholder = OverviewBundle(
    overview: StudentOverview(
      student: OverviewStudent(name: 'Student Name', stdId: '0000000000'),
      campus: 'Campus',
      year: '2026-27',
      program: 'Programme',
      subjects: [
        OverviewSubject(course: 1, name: 'Subject', section: 'S – Teacher'),
        OverviewSubject(course: 2, name: 'Subject', section: 'S – Teacher'),
        OverviewSubject(course: 3, name: 'Subject', section: 'S – Teacher'),
      ],
    ),
    contact: ProfileContact(
      email: 'name@college.test',
      phone: '+920000000000',
      address: 'Street, City',
      emergencyContact: '+920000000000',
    ),
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<OverviewBloc>();
    return BlocBuilder<OverviewBloc, OverviewState>(
      builder: (context, state) => HLargeTitleScaffold(
        title: t.student.overview.title,
        refreshLabel: t.common.loading,
        onRefresh: () async {
          bloc.add(const OverviewEvent.refreshed());
          await bloc.stream
              .firstWhere((s) => s is! OverviewReady || !s.refreshing)
              .timeout(
                const Duration(seconds: 15),
                onTimeout: () => bloc.state,
              );
        },
        children: switch (state) {
          OverviewLoading() => [
            HSkeleton(enabled: true, child: _body(context, _placeholder)),
          ],
          OverviewFailed(:final failure) => [
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.warning,
                tone: HTone.warning,
                title: t.student.overview.loadFailedTitle,
                message: failureMessage(failure, t),
                actionLabel: t.common.retry,
                onAction: () => bloc.add(const OverviewEvent.refreshed()),
              ),
            ),
          ],
          OverviewReady(:final bundle) => [_body(context, bundle)],
        },
      ),
    );
  }

  Widget _body(BuildContext context, OverviewBundle b) {
    final t = Translations.of(context).student.overview;
    final o = b.overview;
    final restriction = restrictionOf(o);
    final open = restriction == null;
    final contact = b.contact;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (restriction != null) ...[
          _RestrictionNotice(restriction: restriction, onAppeals: onAppeals),
          HSpace.gap4,
        ],
        OverviewHeader(overview: o),
        HSpace.gap4,
        OverviewSubjects(overview: o, onOpen: open ? onSubject : null),
        if (o.subjects.isNotEmpty) ...[
          HSpace.gap2,
          HText(
            t.subjectsNote,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
        ],
        if (open && onChanges != null) ...[
          HSpace.gap3,
          // A list row, not a button: the label wraps at large text.
          HCard(
            elevation: HCardElevation.flat,
            padding: EdgeInsets.zero,
            clip: true,
            child: HListTile(
              icon: HIcons.studies,
              title: t.askChange,
              onTap: onChanges,
            ),
          ),
        ],
        if (contact != null) ...[
          HSpace.gap4,
          ContactCard(
            contact: contact,
            onEdit: open && onEditContact != null
                ? () async {
                    final saved = await onEditContact!(contact);
                    if (saved != null && context.mounted) {
                      context.read<OverviewBloc>().add(
                        OverviewEvent.contactChanged(saved),
                      );
                    }
                  }
                : null,
          ),
        ],
      ],
    );
  }
}

/// The Restriction in force, compact, over the overview.
class _RestrictionNotice extends StatelessWidget {
  const _RestrictionNotice({required this.restriction, this.onAppeals});
  final Restriction restriction;
  final VoidCallback? onAppeals;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.student.restriction;
    final r = restriction;
    final c = context.h.colors;
    final title = switch (r.code) {
      RestrictionCode.calledToOffice => t.calledToOffice,
      RestrictionCode.suspended => t.suspended,
      RestrictionCode.portalFrozen => t.portalFrozen,
      RestrictionCode.crpBlocked => t.crpBlocked,
      RestrictionCode.unknown => t.unknown,
    };
    final since = r.since;
    final facts = [
      if (r.office != null) '${t.office}: ${r.office}',
      if (r.reason != null) r.reason!,
      if (since != null) '${t.since} ${DateFormat('d MMM yyyy').format(since)}',
    ];
    return HCard(
      elevation: HCardElevation.flat,
      color: c.dangerSoft,
      borderColor: c.dangerSoft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const HIcon(HIcons.lock, tone: HTextTone.danger),
              HSpace.hgap2,
              Expanded(
                child: HText(
                  title,
                  style: HTextStyle.titleMd,
                  tone: HTextTone.danger,
                ),
              ),
            ],
          ),
          for (final f in facts) ...[HSpace.gap1, HText(f)],
          HSpace.gap2,
          HText(
            tr.student.overview.restrictedNote,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          if (onAppeals != null && r.code == RestrictionCode.suspended) ...[
            HSpace.gap3,
            HButton.filled(
              label: tr.student.overview.openAppeals,
              icon: HIcons.review,
              onPressed: onAppeals,
            ),
          ],
        ],
      ),
    );
  }
}
