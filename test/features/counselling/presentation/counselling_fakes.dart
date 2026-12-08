import 'package:heuser_erp_mobile/features/counselling/domain/counselling_repository.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/session_draft.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/small_drafts.dart';
import 'package:mocktail/mocktail.dart';

/// Mocktail [CounsellingRepository].
class MockCounsellingRepository extends Mock implements CounsellingRepository;

/// Fallbacks for `any()` on the drafts.
void registerCounsellingFallbacks() {
  registerFallbackValue(const SessionDraft(mode: SessionMode.log));
  registerFallbackValue(const CommitmentDraft());
  registerFallbackValue(const FreezeDraft());
  registerFallbackValue(const RecommendDraft());
  registerFallbackValue(DateTime(2026));
}
