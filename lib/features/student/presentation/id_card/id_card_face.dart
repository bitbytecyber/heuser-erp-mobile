import 'package:flutter/widgets.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/id_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/id_card_face_view.dart';

/// The digital ID card in the band language: a `brandFill` card with the
/// photo (or initials), name, student ID, class and campus, and the barcode
/// on its white scanning panel. [large] is the "Show at the gate" size.
class IdCardFace extends StatelessWidget {
  /// Creates the card.
  const IdCardFace({
    required this.bundle,
    required this.campus,
    this.large = false,
    this.onTap,
    super.key,
  });

  /// The card and its barcode.
  final IdCardBundle bundle;

  /// The campus name (from branding).
  final String campus;

  /// The full-screen size.
  final bool large;

  /// Opens the gate view.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.idCard;
    final card = bundle.card;
    final klass = [
      card.classLabel,
      card.section,
    ].where((s) => s.trim().isNotEmpty).join(' · ');
    return IdCardFaceView(
      name: card.fullName,
      idLine: t.stdId(id: card.stdId),
      lines: [klass, campus],
      code: card.code,
      barcodeSvg: bundle.barcodeSvg,
      photoUrl: card.photoUrl,
      // No code means the office hasn't issued a card; otherwise the SVG is
      // just not fetched yet (offline).
      barcodeMissing: card.code.isEmpty ? t.noCardYet : t.barcodeMissing,
      large: large,
      onTap: onTap,
      semanticsLabel: t.open,
    );
  }
}
