import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// A category's words (`behavior` → "Behaviour").
String categoryLabel(BuildContext context, String key) =>
    Translations.of(context).teacher.discipline.cat[key] ?? key;

/// A severity's words.
String severityLabel(BuildContext context, String key) =>
    Translations.of(context).teacher.discipline.sev[key] ?? key;

/// The tone a severity reads in.
HTone severityTone(String key) => switch (key) {
  'severe' || 'major' => HTone.danger,
  'moderate' => HTone.warning,
  _ => HTone.neutral,
};
