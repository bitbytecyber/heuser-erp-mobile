import 'package:heuser_erp_mobile/core/network/result.dart';

/// The deployment's waffle flags and switches as the signed-in user sees
/// them (`GET me/feature-flags/`), cache first.
abstract interface class FeatureFlagsRepository {
  /// The cached flags, or `null`.
  Future<Map<String, bool>?> cached({required int userId});

  /// The flags; a success is cached.
  Future<Result<Map<String, bool>>> fetch({required int userId});
}
