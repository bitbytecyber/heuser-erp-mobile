import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_decision.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/staff_portal_repository.dart';
import 'package:mocktail/mocktail.dart';

/// Mocktail [StaffPortalRepository].
class MockStaffPortalRepository extends Mock implements StaffPortalRepository;

/// Mocktail [StudentFinderRepository].
class MockStudentFinderRepository extends Mock
    implements StudentFinderRepository;

/// Fallbacks for `any()`.
void registerStaffPortalFallbacks() {
  registerFallbackValue(const ApprovalItem(kind: ApprovalKind.leave, id: '0'));
  registerFallbackValue(const ApprovalDecision(approve: true));
}
