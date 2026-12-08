import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';

/// The sign-out warning for [registers] registers and [sheets] sheets of
/// marks still on the phone (signing out deletes them), or `null` when
/// nothing waits.
String? unsentLine(
  Translations tr, {
  required int registers,
  required int sheets,
}) {
  final t = tr.teacher.sync;
  if (registers == 0 && sheets == 0) return null;
  if (registers > 0 && sheets > 0) {
    return t.signOutBoth(
      registers: t.signOutRegisters(n: registers),
      sheets: t.signOutSheets(n: sheets),
    );
  }
  final what = registers > 0
      ? t.signOutRegisters(n: registers)
      : t.signOutSheets(n: sheets);
  return registers + sheets == 1
      ? t.signOutOne(what: what)
      : t.signOutOnePlural(what: what);
}
