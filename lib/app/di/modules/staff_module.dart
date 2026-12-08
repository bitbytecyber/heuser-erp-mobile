import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/app/di/portal_campus_source.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/datasources/admissions_api.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/repositories/admissions_repository_impl.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_repository.dart';
import 'package:heuser_erp_mobile/features/announcements/data/datasources/announcements_api.dart';
import 'package:heuser_erp_mobile/features/announcements/data/repositories/announcements_repository_impl.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/announcements_repository.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_repository.dart';
import 'package:heuser_erp_mobile/features/counselling/data/datasources/counselling_api.dart';
import 'package:heuser_erp_mobile/features/counselling/data/repositories/counselling_repository_impl.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/counselling_repository.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/datasources/staff_portal_api.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/repositories/staff_portal_repository_impl.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/staff_portal_repository.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/datasources/staff_self_api.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/repositories/staff_self_repositories.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_self_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/shared/campus/campus_source.dart';
import 'package:injectable/injectable.dart';

/// What the staff portals compose: counselling (for the counsellor role) and
/// the staff member's own HR area, plus the Staff portal's own reads. Reads
/// are cached in the per-user cache, wiped on sign-out. The campus comes
/// from [CampusSource]: a teacher's teaching year, else the campus of the
/// account's role ([PortalCampusSource]).
@module
abstract class StaffModule {
  /// The campus for staff features.
  @lazySingleton
  CampusSource campusSource(
    AuthRepository auth,
    TeachingContextStore context,
  ) => PortalCampusSource(auth, context);

  /// `staff-portal/…`, the decide endpoints, the student search.
  @lazySingleton
  StaffPortalApi staffPortalApi(Dio dio) => StaffPortalApi(dio);

  /// The Staff portal's today, board and approvals.
  @LazySingleton(as: StaffPortalRepository)
  StaffPortalRepositoryImpl staffPortalRepository(
    StaffPortalApi api,
    @Named('student') JsonFileCache cache,
  ) => StaffPortalRepositoryImpl(api, CachedReads(cache));

  /// Find a student (office staff).
  @LazySingleton(as: StudentFinderRepository)
  StudentFinderRepositoryImpl studentFinderRepository(
    StaffPortalApi api,
    @Named('student') JsonFileCache cache,
  ) => StudentFinderRepositoryImpl(api, CachedReads(cache));

  /// `subject-change/counselling/…`.
  @lazySingleton
  CounsellingApi counsellingApi(Dio dio) => CounsellingApi(dio);

  /// Counselling.
  @LazySingleton(as: CounsellingRepository)
  CounsellingRepositoryImpl counsellingRepository(
    CounsellingApi api,
    CampusSource campus,
    @Named('student') JsonFileCache cache,
  ) => CounsellingRepositoryImpl(api, campus, CachedReads(cache));

  /// `me/leave-*`, `payroll/me/payslips/`, `hr/me/`, `id-cards/me/`, `hr/complaints/`.
  @lazySingleton
  StaffSelfApi staffSelfApi(Dio dio) => StaffSelfApi(dio);

  /// My leave.
  @LazySingleton(as: StaffLeaveRepository)
  StaffLeaveRepositoryImpl staffLeaveRepository(
    StaffSelfApi api,
    CampusSource campus,
    @Named('student') JsonFileCache cache,
  ) => StaffLeaveRepositoryImpl(api, campus, CachedReads(cache));

  /// My payslips.
  @LazySingleton(as: PayslipsRepository)
  PayslipsRepositoryImpl payslipsRepository(
    StaffSelfApi api,
    @Named('student') JsonFileCache cache,
  ) => PayslipsRepositoryImpl(api, CachedReads(cache));

  /// My attendance with HR and my card.
  @LazySingleton(as: StaffHrRepository)
  StaffHrRepositoryImpl staffHrRepository(
    StaffSelfApi api,
    @Named('student') JsonFileCache cache,
  ) => StaffHrRepositoryImpl(api, CachedReads(cache));

  /// Staff complaints (HR).
  @LazySingleton(as: ComplaintsRepository)
  ComplaintsRepositoryImpl complaintsRepository(
    StaffSelfApi api,
    CampusSource campus,
    @Named('student') JsonFileCache cache,
  ) => ComplaintsRepositoryImpl(api, campus, CachedReads(cache));

  /// `announcements/…`, the audience preview and pickers.
  @lazySingleton
  AnnouncementsApi announcementsApi(Dio dio) => AnnouncementsApi(dio);

  /// Announcements for office staff.
  @LazySingleton(as: AnnouncementsRepository)
  AnnouncementsRepositoryImpl announcementsRepository(
    AnnouncementsApi api,
    @Named('student') JsonFileCache cache,
  ) => AnnouncementsRepositoryImpl(api, CachedReads(cache));

  /// `intake/office/sessions/`, `applications/…`, `interviews/{id}/state/`.
  @lazySingleton
  AdmissionsApi admissionsApi(Dio dio) => AdmissionsApi(dio);

  /// The admissions office lite.
  @LazySingleton(as: AdmissionsRepository)
  AdmissionsRepositoryImpl admissionsRepository(
    AdmissionsApi api,
    @Named('student') JsonFileCache cache,
  ) => AdmissionsRepositoryImpl(api, CachedReads(cache));
}
