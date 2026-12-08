import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';

/// A mark's label on the register.
String markLabel(Translations t, MarkState m) {
  final r = t.teacher.register;
  return switch (m) {
    MarkState.present => r.markPresent,
    MarkState.late => r.markLate,
    MarkState.bunk => r.markBunk,
    MarkState.absent => r.markAbsent,
    MarkState.excused => r.markExcused,
    MarkState.suspended => r.markSuspended,
    MarkState.held || MarkState.unknown => r.markHeld,
  };
}

/// A chosen mark's fill and ink: success for present, danger for a bunk or
/// not in college, info for excused, neutral for late and the rest (the
/// warning tone is kept for ladder steps).
(Color fill, Color ink) markColors(HColorScheme c, MarkState m) => switch (m) {
  MarkState.present => (c.successSoft, c.success),
  MarkState.bunk || MarkState.absent => (c.dangerSoft, c.danger),
  MarkState.excused => (c.infoSoft, c.info),
  _ => (c.surfaceAlt, c.textPrimary),
};

/// The same as a pill tone.
HTone markTone(MarkState m) => switch (m) {
  MarkState.present => HTone.success,
  MarkState.bunk || MarkState.absent => HTone.danger,
  MarkState.excused || MarkState.held => HTone.info,
  _ => HTone.neutral,
};
