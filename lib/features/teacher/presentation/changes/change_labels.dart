import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/change_request.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// Where a request stands, in the server's own words: the outcome once
/// decided, else the stage.
RowPill changePill(ChangeRequest r) {
  if (r.stage == 'withdrawn') {
    return (label: r.stageLabel, tone: HTone.neutral);
  }
  return switch (r.outcome) {
    'approved' => (label: r.outcomeLabel, tone: HTone.success),
    'refused' => (label: r.outcomeLabel, tone: HTone.danger),
    _ => (label: r.stageLabel, tone: HTone.info),
  };
}
