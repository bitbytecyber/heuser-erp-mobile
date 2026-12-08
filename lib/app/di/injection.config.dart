// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:heuser_erp_mobile/app/di/modules/account_module.dart' as _i684;
import 'package:heuser_erp_mobile/app/di/modules/campus_module.dart' as _i381;
import 'package:heuser_erp_mobile/app/di/modules/core_module.dart' as _i708;
import 'package:heuser_erp_mobile/app/di/modules/parent_module.dart' as _i96;
import 'package:heuser_erp_mobile/app/di/modules/records_module.dart' as _i517;
import 'package:heuser_erp_mobile/app/di/modules/shared_module.dart' as _i265;
import 'package:heuser_erp_mobile/app/di/modules/staff_module.dart' as _i416;
import 'package:heuser_erp_mobile/app/di/modules/study_module.dart' as _i988;
import 'package:heuser_erp_mobile/app/di/modules/teacher_module.dart' as _i273;
import 'package:heuser_erp_mobile/app/di/modules/teacher_work_module.dart'
    as _i11;
import 'package:heuser_erp_mobile/app/theme/theme_preference_store.dart'
    as _i850;
import 'package:heuser_erp_mobile/core/auth/auth_signals.dart' as _i608;
import 'package:heuser_erp_mobile/core/auth/session_token_store.dart' as _i725;
import 'package:heuser_erp_mobile/core/connectivity/connectivity_service.dart'
    as _i800;
import 'package:heuser_erp_mobile/core/env/app_env.dart' as _i1035;
import 'package:heuser_erp_mobile/core/files/document_opener.dart' as _i851;
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart' as _i685;
import 'package:heuser_erp_mobile/core/realtime/notifications_socket.dart'
    as _i722;
import 'package:heuser_erp_mobile/core/security/app_lock_service.dart' as _i952;
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart' as _i675;
import 'package:heuser_erp_mobile/features/account/data/datasources/account_security_api.dart'
    as _i491;
import 'package:heuser_erp_mobile/features/account/domain/account_security_repository.dart'
    as _i654;
import 'package:heuser_erp_mobile/features/admissions_office/data/datasources/admissions_api.dart'
    as _i47;
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_repository.dart'
    as _i512;
import 'package:heuser_erp_mobile/features/announcements/data/datasources/announcements_api.dart'
    as _i969;
import 'package:heuser_erp_mobile/features/announcements/domain/announcements_repository.dart'
    as _i950;
import 'package:heuser_erp_mobile/features/applications/data/datasources/booking_api.dart'
    as _i328;
import 'package:heuser_erp_mobile/features/applications/data/datasources/intake_api.dart'
    as _i269;
import 'package:heuser_erp_mobile/features/applications/data/datasources/offer_api.dart'
    as _i210;
import 'package:heuser_erp_mobile/features/applications/domain/intake_repository.dart'
    as _i927;
import 'package:heuser_erp_mobile/features/auth/data/datasources/allauth_api.dart'
    as _i55;
import 'package:heuser_erp_mobile/features/auth/data/datasources/apple_auth_service.dart'
    as _i142;
import 'package:heuser_erp_mobile/features/auth/data/datasources/google_auth_service.dart'
    as _i811;
import 'package:heuser_erp_mobile/features/auth/data/datasources/social_auth_api.dart'
    as _i360;
import 'package:heuser_erp_mobile/features/auth/data/repositories/session_snapshot_store.dart'
    as _i256;
import 'package:heuser_erp_mobile/features/auth/domain/auth_repository.dart'
    as _i6;
import 'package:heuser_erp_mobile/features/auth/domain/portal_choice_store.dart'
    as _i892;
import 'package:heuser_erp_mobile/features/branding/data/branding_repository.dart'
    as _i1064;
import 'package:heuser_erp_mobile/features/branding/data/site_branding_api.dart'
    as _i712;
import 'package:heuser_erp_mobile/features/counselling/data/datasources/counselling_api.dart'
    as _i106;
import 'package:heuser_erp_mobile/features/counselling/domain/counselling_repository.dart'
    as _i339;
import 'package:heuser_erp_mobile/features/gallery/data/gallery_api.dart'
    as _i159;
import 'package:heuser_erp_mobile/features/gallery/domain/gallery_repository.dart'
    as _i908;
import 'package:heuser_erp_mobile/features/me/data/me_api.dart' as _i994;
import 'package:heuser_erp_mobile/features/me/domain/feature_flags_repository.dart'
    as _i1001;
import 'package:heuser_erp_mobile/features/notifications/data/datasources/notification_prefs_api.dart'
    as _i134;
import 'package:heuser_erp_mobile/features/notifications/data/datasources/notifications_api.dart'
    as _i547;
import 'package:heuser_erp_mobile/features/notifications/domain/notification_prefs_repository.dart'
    as _i616;
import 'package:heuser_erp_mobile/features/notifications/domain/notifications_repository.dart'
    as _i17;
import 'package:heuser_erp_mobile/features/parent/data/datasources/parent_api.dart'
    as _i809;
import 'package:heuser_erp_mobile/features/parent/data/datasources/ward_extras_api.dart'
    as _i946;
import 'package:heuser_erp_mobile/features/parent/domain/wards_repository.dart'
    as _i294;
import 'package:heuser_erp_mobile/features/staff_portal/data/datasources/staff_portal_api.dart'
    as _i714;
import 'package:heuser_erp_mobile/features/staff_portal/domain/staff_portal_repository.dart'
    as _i480;
import 'package:heuser_erp_mobile/features/staff_self/data/datasources/staff_self_api.dart'
    as _i472;
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_self_repository.dart'
    as _i713;
import 'package:heuser_erp_mobile/features/student/data/datasources/appeals_api.dart'
    as _i806;
import 'package:heuser_erp_mobile/features/student/data/datasources/campus_life_api.dart'
    as _i128;
import 'package:heuser_erp_mobile/features/student/data/datasources/crp_api.dart'
    as _i796;
import 'package:heuser_erp_mobile/features/student/data/datasources/homework_api.dart'
    as _i226;
import 'package:heuser_erp_mobile/features/student/data/datasources/overview_api.dart'
    as _i548;
import 'package:heuser_erp_mobile/features/student/data/datasources/peer_learning_api.dart'
    as _i995;
import 'package:heuser_erp_mobile/features/student/data/datasources/subject_change_api.dart'
    as _i274;
import 'package:heuser_erp_mobile/features/student/domain/campus_life_repositories.dart'
    as _i1067;
import 'package:heuser_erp_mobile/features/student/domain/crp_repository.dart'
    as _i200;
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart'
    as _i18;
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart'
    as _i738;
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart'
    as _i464;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart'
    as _i519;
import 'package:heuser_erp_mobile/features/support/data/datasources/support_api.dart'
    as _i790;
import 'package:heuser_erp_mobile/features/support/domain/support_repository.dart'
    as _i956;
import 'package:heuser_erp_mobile/features/teacher/data/datasources/discipline_api.dart'
    as _i238;
import 'package:heuser_erp_mobile/features/teacher/data/datasources/exemptions_api.dart'
    as _i637;
import 'package:heuser_erp_mobile/features/teacher/data/datasources/marks_api.dart'
    as _i874;
import 'package:heuser_erp_mobile/features/teacher/data/datasources/peer_api.dart'
    as _i484;
import 'package:heuser_erp_mobile/features/teacher/data/datasources/ptm_api.dart'
    as _i1059;
import 'package:heuser_erp_mobile/features/teacher/data/datasources/register_api.dart'
    as _i451;
import 'package:heuser_erp_mobile/features/teacher/data/datasources/subject_change_api.dart'
    as _i760;
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teacher_homework_api.dart'
    as _i992;
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teacher_students_api.dart'
    as _i1048;
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teaching_api.dart'
    as _i351;
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart'
    as _i406;
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_repository.dart'
    as _i399;
import 'package:heuser_erp_mobile/features/teacher/domain/exemptions_repository.dart'
    as _i120;
import 'package:heuser_erp_mobile/features/teacher/domain/marks_repository.dart'
    as _i439;
import 'package:heuser_erp_mobile/features/teacher/domain/meetings_repository.dart'
    as _i627;
import 'package:heuser_erp_mobile/features/teacher/domain/peer_repository.dart'
    as _i884;
import 'package:heuser_erp_mobile/features/teacher/domain/register_repository.dart'
    as _i287;
import 'package:heuser_erp_mobile/features/teacher/domain/subject_change_repository.dart'
    as _i413;
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_homework_repository.dart'
    as _i562;
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_students_repository.dart'
    as _i931;
import 'package:heuser_erp_mobile/features/teacher/domain/teaching_repository.dart'
    as _i541;
import 'package:heuser_erp_mobile/shared/campus/campus_source.dart' as _i932;
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question_api.dart'
    as _i1042;
import 'package:heuser_erp_mobile/shared/notices/data/notices_api.dart'
    as _i1071;
import 'package:heuser_erp_mobile/shared/notices/domain/notices_repository.dart'
    as _i698;
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/attendance_api.dart'
    as _i107;
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart'
    as _i340;
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_repository.dart'
    as _i810;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final coreModule = _$CoreModule();
    final parentModule = _$ParentModule();
    final accountModule = _$AccountModule();
    final campusModule = _$CampusModule();
    final recordsModule = _$RecordsModule();
    final sharedModule = _$SharedModule();
    final staffModule = _$StaffModule();
    final studyModule = _$StudyModule();
    final teacherModule = _$TeacherModule();
    final teacherWorkModule = _$TeacherWorkModule();
    gh.lazySingleton<_i460.SharedPreferencesAsync>(() => coreModule.prefs());
    gh.lazySingleton<_i725.SessionTokenStore>(() => coreModule.tokenStore());
    gh.lazySingleton<_i608.AuthSignals>(() => coreModule.authSignals());
    gh.lazySingleton<_i800.ConnectivityService>(
      () => coreModule.connectivity(),
    );
    gh.lazySingleton<_i142.AppleAuthService>(() => coreModule.apple());
    gh.lazySingleton<_i851.DocumentOpener>(() => coreModule.documentOpener());
    gh.lazySingleton<_i685.FilePickService>(() => coreModule.filePickService());
    gh.lazySingleton<_i811.GoogleAuthService>(
      () => coreModule.google(gh<_i1035.AppEnv>()),
    );
    gh.lazySingleton<_i675.JsonFileCache>(
      () => coreModule.draftCache(),
      instanceName: 'drafts',
    );
    gh.lazySingleton<_i256.SessionSnapshotStore>(
      () => coreModule.snapshotStore(gh<_i460.SharedPreferencesAsync>()),
    );
    gh.lazySingleton<_i952.AppLockService>(
      () => coreModule.appLockService(gh<_i460.SharedPreferencesAsync>()),
    );
    gh.lazySingleton<_i850.ThemePreferenceStore>(
      () => coreModule.themeStore(gh<_i460.SharedPreferencesAsync>()),
    );
    gh.lazySingleton<_i675.JsonFileCache>(
      () => coreModule.studentCache(),
      instanceName: 'student',
    );
    gh.lazySingleton<_i361.Dio>(
      () => coreModule.dio(
        gh<_i1035.AppEnv>(),
        gh<_i725.SessionTokenStore>(),
        gh<_i800.ConnectivityService>(),
        gh<_i608.AuthSignals>(),
      ),
    );
    gh.lazySingleton<_i892.PortalChoiceStore>(
      () => parentModule.portalChoices(
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i722.NotificationsSocket>(
      () => coreModule.notificationsSocket(
        gh<_i1035.AppEnv>(),
        gh<_i725.SessionTokenStore>(),
      ),
    );
    gh.lazySingleton<_i134.NotificationPrefsApi>(
      () => accountModule.notificationPrefsApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i491.AccountSecurityApi>(
      () => accountModule.accountSecurityApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i790.SupportApi>(
      () => accountModule.supportApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i128.CampusLifeApi>(
      () => campusModule.campusLifeApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i159.GalleryApi>(
      () => campusModule.galleryApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i55.AllauthApi>(
      () => coreModule.allauthApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i360.SocialAuthApi>(
      () => coreModule.socialAuthApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i994.MeApi>(() => coreModule.meApi(gh<_i361.Dio>()));
    gh.lazySingleton<_i712.SiteBrandingApi>(
      () => coreModule.siteBrandingApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i269.IntakeApi>(
      () => coreModule.intakeApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i210.OfferApi>(
      () => coreModule.offerApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i328.BookingApi>(
      () => coreModule.bookingApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i340.StudentApi>(
      () => coreModule.studentApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i107.AttendanceApi>(
      () => coreModule.attendanceApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i796.CrpApi>(() => coreModule.crpApi(gh<_i361.Dio>()));
    gh.lazySingleton<_i995.PeerLearningApi>(
      () => coreModule.peerLearningApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i547.NotificationsApi>(
      () => coreModule.notificationsApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i809.ParentApi>(
      () => parentModule.parentApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i946.WardExtrasApi>(
      () => parentModule.wardExtrasApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i548.OverviewApi>(
      () => recordsModule.overviewApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i806.AppealsApi>(
      () => recordsModule.appealsApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i274.SubjectChangeApi>(
      () => recordsModule.subjectChangeApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i1071.NoticesApi>(
      () => sharedModule.noticesApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i1042.HomeworkQuestionApi>(
      () => sharedModule.homeworkQuestionApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i714.StaffPortalApi>(
      () => staffModule.staffPortalApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i106.CounsellingApi>(
      () => staffModule.counsellingApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i472.StaffSelfApi>(
      () => staffModule.staffSelfApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i969.AnnouncementsApi>(
      () => staffModule.announcementsApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i47.AdmissionsApi>(
      () => staffModule.admissionsApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i226.HomeworkApi>(
      () => studyModule.homeworkApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i351.TeachingApi>(
      () => teacherModule.teachingApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i451.RegisterApi>(
      () => teacherModule.registerApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i992.TeacherHomeworkApi>(
      () => teacherModule.teacherHomeworkApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i1048.TeacherStudentsApi>(
      () => teacherModule.teacherStudentsApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i874.MarksApi>(
      () => teacherWorkModule.marksApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i238.DisciplineApi>(
      () => teacherWorkModule.disciplineApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i1059.PtmApi>(
      () => teacherWorkModule.ptmApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i760.SubjectChangeApi>(
      () => teacherWorkModule.subjectChangeApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i484.PeerApi>(
      () => teacherWorkModule.peerApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i637.ExemptionsApi>(
      () => teacherWorkModule.exemptionsApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i519.StudentRepository>(
      () => coreModule.studentRepository(
        gh<_i340.StudentApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i1067.LibraryRepository>(
      () => campusModule.libraryRepository(
        gh<_i128.CampusLifeApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i738.PeerRepository>(
      () => coreModule.peerRepository(
        gh<_i995.PeerLearningApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i950.AnnouncementsRepository>(
      () => staffModule.announcementsRepository(
        gh<_i969.AnnouncementsApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i927.IntakeRepository>(
      () => coreModule.intakeRepository(
        gh<_i269.IntakeApi>(),
        gh<_i328.BookingApi>(),
        gh<_i210.OfferApi>(),
      ),
    );
    gh.lazySingleton<_i1001.FeatureFlagsRepository>(
      () => accountModule.featureFlagsRepository(
        gh<_i994.MeApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i810.AttendanceRepository>(
      () => coreModule.attendanceRepository(
        gh<_i107.AttendanceApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i713.StaffHrRepository>(
      () => staffModule.staffHrRepository(
        gh<_i472.StaffSelfApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i294.WardsRepository>(
      () => parentModule.wardsRepository(
        gh<_i809.ParentApi>(),
        gh<_i946.WardExtrasApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i464.SubjectChangeRepository>(
      () => recordsModule.subjectChangeRepository(
        gh<_i274.SubjectChangeApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i512.AdmissionsRepository>(
      () => staffModule.admissionsRepository(
        gh<_i47.AdmissionsApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i713.PayslipsRepository>(
      () => staffModule.payslipsRepository(
        gh<_i472.StaffSelfApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i1064.BrandingRepository>(
      () => coreModule.brandingRepository(
        gh<_i712.SiteBrandingApi>(),
        gh<_i460.SharedPreferencesAsync>(),
      ),
    );
    gh.lazySingleton<_i480.StudentFinderRepository>(
      () => staffModule.studentFinderRepository(
        gh<_i714.StaffPortalApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i6.AuthRepository>(
      () => coreModule.authRepository(
        gh<_i55.AllauthApi>(),
        gh<_i360.SocialAuthApi>(),
        gh<_i994.MeApi>(),
        gh<_i725.SessionTokenStore>(),
        gh<_i256.SessionSnapshotStore>(),
        gh<_i608.AuthSignals>(),
        gh<_i1035.AppEnv>(),
        gh<_i811.GoogleAuthService>(),
        gh<_i142.AppleAuthService>(),
        gh<_i675.JsonFileCache>(instanceName: 'drafts'),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i908.GalleryRepository>(
      () => campusModule.galleryRepository(
        gh<_i159.GalleryApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i480.StaffPortalRepository>(
      () => staffModule.staffPortalRepository(
        gh<_i714.StaffPortalApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i287.RegisterRepository>(
      () => teacherModule.registerRepository(
        gh<_i451.RegisterApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
        gh<_i675.JsonFileCache>(instanceName: 'drafts'),
      ),
    );
    gh.lazySingleton<_i17.NotificationsRepository>(
      () => coreModule.notificationsRepository(gh<_i547.NotificationsApi>()),
    );
    gh.lazySingleton<_i1067.DisciplineRepository>(
      () => campusModule.disciplineRepository(
        gh<_i128.CampusLifeApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i464.AppealsRepository>(
      () => recordsModule.appealsRepository(
        gh<_i806.AppealsApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i406.TeachingContextStore>(
      () => teacherModule.teachingContext(
        gh<_i351.TeachingApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i698.NoticesRepository>(
      () => sharedModule.noticesRepository(
        gh<_i1071.NoticesApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i956.SupportRepository>(
      () => accountModule.supportRepository(
        gh<_i790.SupportApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i200.CrpRepository>(
      () => coreModule.crpRepository(
        gh<_i796.CrpApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i654.AccountSecurityRepository>(
      () => accountModule.accountSecurityRepository(
        gh<_i491.AccountSecurityApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
        gh<_i608.AuthSignals>(),
      ),
    );
    gh.lazySingleton<_i932.CampusSource>(
      () => staffModule.campusSource(
        gh<_i6.AuthRepository>(),
        gh<_i406.TeachingContextStore>(),
      ),
    );
    gh.lazySingleton<_i616.NotificationPrefsRepository>(
      () => accountModule.notificationPrefsRepository(
        gh<_i134.NotificationPrefsApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i884.PeerDecisionsRepository>(
      () => teacherWorkModule.peerDecisionsRepository(
        gh<_i484.PeerApi>(),
        gh<_i406.TeachingContextStore>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i464.OverviewRepository>(
      () => recordsModule.overviewRepository(
        gh<_i548.OverviewApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i439.MarksRepository>(
      () => teacherWorkModule.marksRepository(
        gh<_i874.MarksApi>(),
        gh<_i406.TeachingContextStore>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
        gh<_i675.JsonFileCache>(instanceName: 'drafts'),
      ),
    );
    gh.lazySingleton<_i18.HomeworkRepository>(
      () => studyModule.homeworkRepository(
        gh<_i226.HomeworkApi>(),
        gh<_i1042.HomeworkQuestionApi>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i713.StaffLeaveRepository>(
      () => staffModule.staffLeaveRepository(
        gh<_i472.StaffSelfApi>(),
        gh<_i932.CampusSource>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i399.DisciplineCasesRepository>(
      () => teacherWorkModule.disciplineCasesRepository(
        gh<_i238.DisciplineApi>(),
        gh<_i406.TeachingContextStore>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i713.ComplaintsRepository>(
      () => staffModule.complaintsRepository(
        gh<_i472.StaffSelfApi>(),
        gh<_i932.CampusSource>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i931.TeacherStudentsRepository>(
      () => teacherModule.teacherStudentsRepository(
        gh<_i1048.TeacherStudentsApi>(),
        gh<_i406.TeachingContextStore>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i120.ExemptionsRepository>(
      () => teacherWorkModule.exemptionsRepository(
        gh<_i637.ExemptionsApi>(),
        gh<_i406.TeachingContextStore>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i562.TeacherHomeworkRepository>(
      () => teacherModule.teacherHomeworkRepository(
        gh<_i992.TeacherHomeworkApi>(),
        gh<_i1042.HomeworkQuestionApi>(),
        gh<_i406.TeachingContextStore>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i339.CounsellingRepository>(
      () => staffModule.counsellingRepository(
        gh<_i106.CounsellingApi>(),
        gh<_i932.CampusSource>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i627.MeetingsRepository>(
      () => teacherWorkModule.meetingsRepository(
        gh<_i1059.PtmApi>(),
        gh<_i238.DisciplineApi>(),
        gh<_i406.TeachingContextStore>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i413.ChangeRequestsRepository>(
      () => teacherWorkModule.changeRequestsRepository(
        gh<_i760.SubjectChangeApi>(),
        gh<_i406.TeachingContextStore>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    gh.lazySingleton<_i541.TeachingRepository>(
      () => teacherModule.teachingRepository(
        gh<_i351.TeachingApi>(),
        gh<_i406.TeachingContextStore>(),
        gh<_i675.JsonFileCache>(instanceName: 'student'),
      ),
    );
    return this;
  }
}

class _$CoreModule extends _i708.CoreModule {}

class _$ParentModule extends _i96.ParentModule {}

class _$AccountModule extends _i684.AccountModule {}

class _$CampusModule extends _i381.CampusModule {}

class _$RecordsModule extends _i517.RecordsModule {}

class _$SharedModule extends _i265.SharedModule {}

class _$StaffModule extends _i416.StaffModule {}

class _$StudyModule extends _i988.StudyModule {}

class _$TeacherModule extends _i273.TeacherModule {}

class _$TeacherWorkModule extends _i11.TeacherWorkModule {}
