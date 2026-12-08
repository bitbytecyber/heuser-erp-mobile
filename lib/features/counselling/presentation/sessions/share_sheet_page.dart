import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';
import 'package:heuser_erp_mobile/shared/forms/draft_form_cubit.dart';
import 'package:heuser_erp_mobile/shared/forms/form_sheet.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// Who the private note goes to, and the search over staff.
typedef ShareDraft = ({Set<int> departments, Set<int> users, String query});

/// The share form: departments and people picked, sent once.
typedef ShareFormCubit = DraftFormCubit<ShareDraft, CounsellingSession>;

/// "Share the private note", a page sheet: departments (everyone HR placed
/// in it at the campus) and named staff, searchable. Each reader is told;
/// sharing can be stopped later. Closes with the session. Reads
/// `ReadCubit<ShareOptions>` and [ShareFormCubit].
class ShareSheetPage extends StatelessWidget {
  /// Creates the page.
  const ShareSheetPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.counselling;
    final cubit = context.read<ShareFormCubit>();
    return FormSheet<ShareDraft, CounsellingSession>(
      cubit: cubit,
      title: t.shareTitle,
      submitLabel: t.share,
      doneMessage: t.sharedToast,
      lead: HText(
        t.shareLead,
        style: HTextStyle.bodySm,
        tone: HTextTone.secondary,
      ),
      fields: (context, s) {
        final d = s.draft;
        void toggle(
          Set<int> Function(ShareDraft) pick,
          int id,
          ShareDraft Function(ShareDraft, Set<int>) put,
        ) => cubit.edit((x) {
          final next = {...pick(x)};
          next.contains(id) ? next.remove(id) : next.add(id);
          return put(x, next);
        });
        return [
          if (s.checked && d.departments.isEmpty && d.users.isEmpty)
            HText(
              t.shareRequired,
              style: HTextStyle.bodySm,
              tone: HTextTone.danger,
            ),
          BlocBuilder<ReadCubit<ShareOptions>, ReadState<ShareOptions>>(
            builder: (context, o) => switch (o) {
              ReadLoading() => HText(
                t.loadingOptions,
                tone: HTextTone.secondary,
              ),
              ReadFailed(:final failure) => HText(
                failureMessage(failure, tr),
                tone: HTextTone.danger,
              ),
              ReadReady(:final value) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HText(t.departments, style: HTextStyle.labelLg),
                  HSpace.gap1,
                  for (final x in value.departments)
                    HCheckbox(
                      value: d.departments.contains(x.id),
                      label: x.name,
                      onChanged: (_) => toggle(
                        (y) => y.departments,
                        x.id,
                        (y, n) =>
                            (departments: n, users: y.users, query: y.query),
                      ),
                    ),
                  HSpace.gap3,
                  HText(t.people, style: HTextStyle.labelLg),
                  HSpace.gap1,
                  HTextField(
                    initialValue: d.query,
                    label: t.searchStaff,
                    leadingIcon: HIcons.search,
                    onChanged: (v) => cubit.edit(
                      (y) => (
                        departments: y.departments,
                        users: y.users,
                        query: v,
                      ),
                    ),
                  ),
                  for (final x in value.staff)
                    if (d.users.contains(x.id) ||
                        (d.query.trim().length >= 2 &&
                            x.name.toLowerCase().contains(
                              d.query.trim().toLowerCase(),
                            )))
                      HCheckbox(
                        value: d.users.contains(x.id),
                        label: x.name,
                        description: x.roles.join(', '),
                        onChanged: (_) => toggle(
                          (y) => y.users,
                          x.id,
                          (y, n) => (
                            departments: y.departments,
                            users: n,
                            query: y.query,
                          ),
                        ),
                      ),
                ],
              ),
            },
          ),
        ];
      },
    );
  }
}
