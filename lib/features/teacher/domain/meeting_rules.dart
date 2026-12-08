import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';

/// A request a guardian made that still waits for the teacher's answer
/// (the teacher's own invitations wait on the guardians, not on them).
bool awaitsAnswer(PtmRequest r) =>
    r.status == 'pending' && (r.guardianName ?? '').isNotEmpty;
