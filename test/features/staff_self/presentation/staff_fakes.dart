import 'package:heuser_erp_mobile/features/staff_self/domain/complaint_draft.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/leave_draft.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_self_repository.dart';
import 'package:mocktail/mocktail.dart';

/// Mocktail [StaffLeaveRepository].
class MockStaffLeaveRepository extends Mock implements StaffLeaveRepository;

/// Mocktail [StaffHrRepository].
class MockStaffHrRepository extends Mock implements StaffHrRepository;

/// Mocktail [ComplaintsRepository].
class MockComplaintsRepository extends Mock implements ComplaintsRepository;

/// Fallbacks for `any()`.
void registerStaffFallbacks() {
  registerFallbackValue(const LeaveDraft());
  registerFallbackValue(const ComplaintDraft());
}
