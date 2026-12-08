import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/my_hr.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// HR notices and meetings: the HR meetings you are in that are still to
/// come (when, where, what to bring; "sitting in" when you are not the
/// one it is about), then the notices HR sent you, newest first, each
/// opening to its full text. Reads `ReadCubit<MyHr>`.
class HrNoticesPage extends StatelessWidget {
  /// Creates the page.
  const HrNoticesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staff.hr;
    return ReadPage<MyHr>(
      title: t.title,
      failedTitle: t.loadFailed,
      placeholder: const MyHr(
        employee: true,
        notices: [HrNotice(id: 0, title: 'Notice title', body: 'Body')],
      ),
      builder: (context, hr) => [
        SectionCard(
          title: t.meetings,
          empty: t.noMeetings,
          rows: [
            for (final m in hr.meetings)
              WorkRow(
                title: m.kind == 'call_in' ? t.callIn : m.purpose,
                line: [
                  isoDateLabel(m.scheduledAt, 'EEE d MMM, HH:mm'),
                  if (m.place.isNotEmpty) m.place,
                  if (m.myRole == 'other') t.sittingIn,
                ].join(' · '),
                detail: m.participantNote,
              ),
          ],
        ),
        HSpace.gap4,
        SectionCard(
          title: t.notices,
          empty: t.noNotices,
          rows: [
            for (final n in hr.notices)
              WorkRow(
                title: n.title,
                line: isoDateLabel(n.sentAt, 'd MMM y'),
                onTap: () => HBottomSheet.show<void>(
                  context,
                  builder: (_) => HBottomSheet(
                    title: n.title,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        HText(
                          t.sentOn(
                            date: isoDateLabel(n.sentAt, 'EEEE d MMMM y'),
                          ),
                          style: HTextStyle.bodySm,
                          tone: HTextTone.secondary,
                        ),
                        HSpace.gap3,
                        HText(n.body),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
