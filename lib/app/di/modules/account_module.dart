import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/auth/auth_signals.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/account/data/datasources/account_security_api.dart';
import 'package:heuser_erp_mobile/features/account/data/repositories/account_security_repository_impl.dart';
import 'package:heuser_erp_mobile/features/account/domain/account_security_repository.dart';
import 'package:heuser_erp_mobile/features/me/data/feature_flags_repository_impl.dart';
import 'package:heuser_erp_mobile/features/me/data/me_api.dart';
import 'package:heuser_erp_mobile/features/me/domain/feature_flags_repository.dart';
import 'package:heuser_erp_mobile/features/notifications/data/datasources/notification_prefs_api.dart';
import 'package:heuser_erp_mobile/features/notifications/data/repositories/notification_prefs_repository_impl.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/notification_prefs_repository.dart';
import 'package:heuser_erp_mobile/features/support/data/datasources/support_api.dart';
import 'package:heuser_erp_mobile/features/support/data/repositories/support_repository_impl.dart';
import 'package:heuser_erp_mobile/features/support/domain/support_repository.dart';
import 'package:injectable/injectable.dart';

/// Help & account: notification preferences, account security, Helpdesk
/// and feature flags. Every cache is the per-user student cache, wiped on
/// sign-out.
@module
abstract class AccountModule {
  /// Categories, preferences and delivery settings.
  @lazySingleton
  NotificationPrefsApi notificationPrefsApi(Dio dio) =>
      NotificationPrefsApi(dio);

  /// Notification preferences, cache first.
  @LazySingleton(as: NotificationPrefsRepository)
  NotificationPrefsRepositoryImpl notificationPrefsRepository(
    NotificationPrefsApi api,
    @Named('student') JsonFileCache cache,
  ) => NotificationPrefsRepositoryImpl(api, cache);

  /// allauth account security.
  @lazySingleton
  AccountSecurityApi accountSecurityApi(Dio dio) => AccountSecurityApi(dio);

  /// Password, two-step verification, devices.
  @LazySingleton(as: AccountSecurityRepository)
  AccountSecurityRepositoryImpl accountSecurityRepository(
    AccountSecurityApi api,
    @Named('student') JsonFileCache cache,
    AuthSignals signals,
  ) => AccountSecurityRepositoryImpl(api, cache, signals);

  /// Helpdesk tickets.
  @lazySingleton
  SupportApi supportApi(Dio dio) => SupportApi(dio);

  /// Helpdesk, cache first.
  @LazySingleton(as: SupportRepository)
  SupportRepositoryImpl supportRepository(
    SupportApi api,
    @Named('student') JsonFileCache cache,
  ) => SupportRepositoryImpl(api, cache);

  /// Feature flags, cache first.
  @LazySingleton(as: FeatureFlagsRepository)
  FeatureFlagsRepositoryImpl featureFlagsRepository(
    MeApi api,
    @Named('student') JsonFileCache cache,
  ) => FeatureFlagsRepositoryImpl(api, cache);
}
