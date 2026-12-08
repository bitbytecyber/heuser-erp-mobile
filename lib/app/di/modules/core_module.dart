import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/app/theme/theme_preference_store.dart';
import 'package:heuser_erp_mobile/core/auth/auth_signals.dart';
import 'package:heuser_erp_mobile/core/auth/session_token_store.dart';
import 'package:heuser_erp_mobile/core/connectivity/connectivity_service.dart';
import 'package:heuser_erp_mobile/core/env/app_env.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/dio_factory.dart';
import 'package:heuser_erp_mobile/core/realtime/notifications_socket.dart';
import 'package:heuser_erp_mobile/core/security/app_lock_service.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/applications/data/datasources/booking_api.dart';
import 'package:heuser_erp_mobile/features/applications/data/datasources/intake_api.dart';
import 'package:heuser_erp_mobile/features/applications/data/datasources/offer_api.dart';
import 'package:heuser_erp_mobile/features/applications/data/repositories/intake_repository_impl.dart';
import 'package:heuser_erp_mobile/features/applications/domain/intake_repository.dart';
import 'package:heuser_erp_mobile/features/auth/data/datasources/allauth_api.dart';
import 'package:heuser_erp_mobile/features/auth/data/datasources/apple_auth_service.dart';
import 'package:heuser_erp_mobile/features/auth/data/datasources/google_auth_service.dart';
import 'package:heuser_erp_mobile/features/auth/data/datasources/social_auth_api.dart';
import 'package:heuser_erp_mobile/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:heuser_erp_mobile/features/auth/data/repositories/session_snapshot_store.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_repository.dart';
import 'package:heuser_erp_mobile/features/branding/data/branding_repository.dart';
import 'package:heuser_erp_mobile/features/branding/data/site_branding_api.dart';
import 'package:heuser_erp_mobile/features/me/data/me_api.dart';
import 'package:heuser_erp_mobile/features/notifications/data/datasources/notifications_api.dart';
import 'package:heuser_erp_mobile/features/notifications/data/repositories/notifications_repository_impl.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/notifications_repository.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/crp_api.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/peer_learning_api.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/attendance_repository_impl.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/crp_repository_impl.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/peer_repository_impl.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/student_repository_impl.dart';
import 'package:heuser_erp_mobile/features/student/domain/crp_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/attendance_api.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Third-party and core singletons. `AppEnv` is registered by hand before
/// `getIt.init()` (see `injection.dart`). Blocs are never registered here.
@module
abstract class CoreModule {
  /// Async-first shared preferences.
  @lazySingleton
  SharedPreferencesAsync prefs() => SharedPreferencesAsync();

  /// Session token (secure storage).
  @lazySingleton
  SessionTokenStore tokenStore() => SessionTokenStore();

  /// Dio ↔ auth repository hub.
  @lazySingleton
  AuthSignals authSignals() => AuthSignals();

  /// Connectivity (initialised in bootstrap).
  @lazySingleton
  ConnectivityService connectivity() => ConnectivityService();

  /// The one Dio. Interceptor order lives in [DioFactory].
  @lazySingleton
  Dio dio(
    AppEnv env,
    SessionTokenStore tokens,
    ConnectivityService connectivity,
    AuthSignals signals,
  ) => DioFactory.create(
    env: env,
    tokenStore: tokens,
    connectivity: connectivity,
    onSessionRejected: (uri, code) =>
        signals.onSessionRejected?.call(uri, code),
    credentialSwap: () => signals.credentialSwap,
  );

  /// Google provider.
  @lazySingleton
  GoogleAuthService google(AppEnv env) =>
      GoogleAuthService(serverClientId: env.googleWebClientId);

  /// Apple provider.
  @lazySingleton
  AppleAuthService apple() => const AppleAuthService();

  /// Theme persistence.
  @LazySingleton(as: ThemePreferenceStore)
  SharedPrefsThemeStore themeStore(SharedPreferencesAsync prefs) =>
      SharedPrefsThemeStore(prefs);

  /// allauth app client.
  @lazySingleton
  AllauthApi allauthApi(Dio dio) => AllauthApi(dio);

  /// Backend social endpoints.
  @lazySingleton
  SocialAuthApi socialAuthApi(Dio dio) => SocialAuthApi(dio);

  /// `/me/*`.
  @lazySingleton
  MeApi meApi(Dio dio) => MeApi(dio);

  /// Public branding.
  @lazySingleton
  SiteBrandingApi siteBrandingApi(Dio dio) => SiteBrandingApi(dio);

  /// Session snapshot.
  @lazySingleton
  SessionSnapshotStore snapshotStore(SharedPreferencesAsync prefs) =>
      SessionSnapshotStore(prefs);

  /// Branding with cache.
  @lazySingleton
  BrandingRepository brandingRepository(
    SiteBrandingApi api,
    SharedPreferencesAsync prefs,
  ) => BrandingRepository(api, prefs);

  /// The auth repository.
  @LazySingleton(as: AuthRepository)
  AuthRepositoryImpl authRepository(
    AllauthApi allauth,
    SocialAuthApi social,
    MeApi me,
    SessionTokenStore tokens,
    SessionSnapshotStore snapshots,
    AuthSignals signals,
    AppEnv env,
    GoogleAuthService google,
    AppleAuthService apple,
    @Named('drafts') JsonFileCache drafts,
    @Named('student') JsonFileCache student,
  ) => AuthRepositoryImpl(
    allauth: allauth,
    social: social,
    me: me,
    tokens: tokens,
    snapshots: snapshots,
    signals: signals,
    env: env,
    google: google,
    apple: apple,
    onUserSignOut: [drafts.clearAll, student.clearAll],
  );

  /// Applicant intake endpoints.
  @lazySingleton
  IntakeApi intakeApi(Dio dio) => IntakeApi(dio);

  /// Intake with option / country caches.
  @LazySingleton(as: IntakeRepository)
  IntakeRepositoryImpl intakeRepository(
    IntakeApi api,
    BookingApi booking,
    OfferApi offers,
  ) => IntakeRepositoryImpl(api, booking, offers);

  /// Offer, PDFs and proof of payment.
  @lazySingleton
  OfferApi offerApi(Dio dio) => OfferApi(dio);

  /// Opens downloaded PDFs.
  @lazySingleton
  DocumentOpener documentOpener() => DocumentOpener();

  /// Interview / trial booking endpoints.
  @lazySingleton
  BookingApi bookingApi(Dio dio) => BookingApi(dio);

  /// Unsaved form drafts, one JSON file per application.
  @Named('drafts')
  @lazySingleton
  JsonFileCache draftCache() => JsonFileCache('drafts');

  /// The Student portal's cache-first payloads (Today), one file per user.
  @Named('student')
  @lazySingleton
  JsonFileCache studentCache() => JsonFileCache('student');

  /// Student portal endpoints.
  @lazySingleton
  StudentApi studentApi(Dio dio) => StudentApi(dio);

  /// The Student portal, cache first.
  @LazySingleton(as: StudentRepository)
  StudentRepositoryImpl studentRepository(
    StudentApi api,
    @Named('student') JsonFileCache cache,
  ) => StudentRepositoryImpl(api, cache);

  /// The student's attendance endpoints.
  @lazySingleton
  AttendanceApi attendanceApi(Dio dio) => AttendanceApi(dio);

  /// The student's attendance, cache first.
  @LazySingleton(as: AttendanceRepository)
  AttendanceRepositoryImpl attendanceRepository(
    AttendanceApi api,
    @Named('student') JsonFileCache cache,
  ) => AttendanceRepositoryImpl(api, cache);

  /// Career Readiness Program endpoints.
  @lazySingleton
  CrpApi crpApi(Dio dio) => CrpApi(dio);

  /// The student's CRP page, cache first.
  @LazySingleton(as: CrpRepository)
  CrpRepositoryImpl crpRepository(
    CrpApi api,
    @Named('student') JsonFileCache cache,
  ) => CrpRepositoryImpl(api, cache);

  /// Peer Learning endpoints.
  @lazySingleton
  PeerLearningApi peerLearningApi(Dio dio) => PeerLearningApi(dio);

  /// The student's Peer Learning page, cache first.
  @LazySingleton(as: PeerRepository)
  PeerRepositoryImpl peerRepository(
    PeerLearningApi api,
    @Named('student') JsonFileCache cache,
  ) => PeerRepositoryImpl(api, cache);

  /// Camera / gallery / document picking with compression.
  @lazySingleton
  FilePickService filePickService() => FilePickService();

  /// Inbox, unread count and push devices.
  @lazySingleton
  NotificationsApi notificationsApi(Dio dio) => NotificationsApi(dio);

  /// The inbox.
  @LazySingleton(as: NotificationsRepository)
  NotificationsRepositoryImpl notificationsRepository(NotificationsApi api) =>
      NotificationsRepositoryImpl(api);

  /// The notifications WebSocket (started and stopped by the shell).
  @lazySingleton
  NotificationsSocket notificationsSocket(
    AppEnv env,
    SessionTokenStore tokens,
  ) => NotificationsSocket(
    uri: env.notificationsSocket,
    origin: env.apiBaseUrl,
    token: tokens.read,
  );

  /// Optional fingerprint / face lock.
  @lazySingleton
  AppLockService appLockService(SharedPreferencesAsync prefs) =>
      AppLockService(prefs);
}
