import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_card.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/widgets/id_card_face_view.dart';

/// My staff card: the same card face the student card uses (name, staff
/// code, designation, department, campus, barcode), large enough to scan
/// at the gate, kept on the phone for when there is no signal. Reads
/// `ReadCubit<StaffCardBundle>`.
class StaffCardPage extends StatelessWidget {
  /// Creates the page.
  const StaffCardPage({required this.campus, super.key});

  /// The campus name (from branding).
  final String campus;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staff.card;
    return ReadPage<StaffCardBundle>(
      title: t.title,
      failedTitle: t.loadFailed,
      placeholder: const StaffCardBundle(
        card: StaffCard(fullName: 'Full name', designation: 'Designation'),
      ),
      builder: (context, b) {
        final c = b.card;
        return [
          IdCardFaceView(
            name: c.fullName,
            idLine: c.employeeCode.isEmpty
                ? t.staff
                : t.code(code: c.employeeCode),
            lines: [c.designation, c.department, campus],
            code: c.code,
            photoUrl: c.photoUrl,
            barcodeSvg: b.barcodeSvg,
            barcodeMissing: t.barcodeMissing,
            large: true,
          ),
          HSpace.gap4,
          HText(
            t.gateNote,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          if (c.photoUrl == null) ...[
            HSpace.gap2,
            HText(
              t.noPhoto,
              style: HTextStyle.bodySm,
              tone: HTextTone.tertiary,
            ),
          ],
        ];
      },
    );
  }
}
