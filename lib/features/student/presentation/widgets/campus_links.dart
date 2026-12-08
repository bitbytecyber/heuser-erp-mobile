import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// The Me tab's "Around college" rows: Library, Gallery and Discipline,
/// each only while the college has its module on and the student holds
/// its capability. Nothing at all when none is.
class CampusLinks extends StatelessWidget {
  /// Creates the section.
  const CampusLinks({
    required this.onLibrary,
    required this.onGallery,
    required this.onDiscipline,
    super.key,
  });

  /// Opens Library (`null`: hidden).
  final VoidCallback? onLibrary;

  /// Opens Gallery (`null`: hidden).
  final VoidCallback? onGallery;

  /// Opens Discipline (`null`: hidden).
  final VoidCallback? onDiscipline;

  /// Which rows show, from the module switches ([flags], from
  /// `me/feature-flags/`) and capabilities ([can]). Library and Discipline
  /// are served by the portal API, so `portal` must be on too.
  static ({bool library, bool gallery, bool discipline}) visible(
    Map<String, bool> flags,
    bool Function(String capability) can,
  ) {
    bool on(String f) => flags[f] ?? false;
    return (
      library: on('library') && on('portal') && can('library.view'),
      gallery: on('gallery') && can('gallery.view'),
      discipline:
          on('discipline') && on('portal') && can('discipline_record.view'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    final rows = [
      if (onLibrary != null)
        HListTile(icon: HIcons.library, title: t.library.row, onTap: onLibrary),
      if (onGallery != null)
        HListTile(
          icon: HIcons.gallery,
          tone: HTone.info,
          title: Translations.of(context).gallery.row,
          onTap: onGallery,
        ),
      if (onDiscipline != null)
        HListTile(
          icon: HIcons.conduct,
          tone: HTone.neutral,
          title: t.discipline.row,
          onTap: onDiscipline,
        ),
    ];
    if (rows.isEmpty) return const SizedBox.shrink();
    return HListSection(header: t.aroundCollege, children: rows);
  }
}
