import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/discipline_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/exemptions_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/marks_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/peer_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/ptm_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/subject_change_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/discipline_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/exemptions_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/marks_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/meetings_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/peer_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/subject_change_repository_impl.dart';
import 'package:heuser_erp_mobile/features/teacher/data/repositories/teaching_context_store.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemptions_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meetings_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/subject_change_repository.dart';
import 'package:injectable/injectable.dart';

/// The rest of the teaching work: marks and quizzes (with an outbox beside
/// the register's), discipline, subject changes, parent meetings, peer
/// learning and exemptions. Reads are cached in the per-user student cache;
/// both caches are wiped on sign-out.
@module
abstract class TeacherWorkModule {
  /// `my-teaching/assessments/`, `assessment-ops/…`.
  @lazySingleton
  MarksApi marksApi(Dio dio) => MarksApi(dio);

  /// `discipline-records/`, `students/summary/`.
  @lazySingleton
  DisciplineApi disciplineApi(Dio dio) => DisciplineApi(dio);

  /// `ptm-requests/`.
  @lazySingleton
  PtmApi ptmApi(Dio dio) => PtmApi(dio);

  /// `subject-change/`.
  @lazySingleton
  SubjectChangeApi subjectChangeApi(Dio dio) => SubjectChangeApi(dio);

  /// `peer-learning/`.
  @lazySingleton
  PeerApi peerApi(Dio dio) => PeerApi(dio);

  /// `academic-ops/exemptions/`.
  @lazySingleton
  ExemptionsApi exemptionsApi(Dio dio) => ExemptionsApi(dio);

  /// Marks, quizzes and the marks outbox.
  @LazySingleton(as: MarksRepository)
  MarksRepositoryImpl marksRepository(
    MarksApi api,
    TeachingContextStore context,
    @Named('student') JsonFileCache cache,
    @Named('drafts') JsonFileCache outbox,
  ) => MarksRepositoryImpl(api, context, CachedReads(cache), outbox);

  /// Discipline records.
  @LazySingleton(as: DisciplineCasesRepository)
  DisciplineCasesRepositoryImpl disciplineCasesRepository(
    DisciplineApi api,
    TeachingContextStore context,
    @Named('student') JsonFileCache cache,
  ) => DisciplineCasesRepositoryImpl(api, context, CachedReads(cache));

  /// Parent meetings.
  @LazySingleton(as: MeetingsRepository)
  MeetingsRepositoryImpl meetingsRepository(
    PtmApi api,
    DisciplineApi students,
    TeachingContextStore context,
    @Named('student') JsonFileCache cache,
  ) => MeetingsRepositoryImpl(api, students, context, CachedReads(cache));

  /// Subject changes.
  @LazySingleton(as: ChangeRequestsRepository)
  ChangeRequestsRepositoryImpl changeRequestsRepository(
    SubjectChangeApi api,
    TeachingContextStore context,
    @Named('student') JsonFileCache cache,
  ) => ChangeRequestsRepositoryImpl(api, context, CachedReads(cache));

  /// Peer learning.
  @LazySingleton(as: PeerDecisionsRepository)
  PeerDecisionsRepositoryImpl peerDecisionsRepository(
    PeerApi api,
    TeachingContextStore context,
    @Named('student') JsonFileCache cache,
  ) => PeerDecisionsRepositoryImpl(api, context, CachedReads(cache));

  /// Exemptions.
  @LazySingleton(as: ExemptionsRepository)
  ExemptionsRepositoryImpl exemptionsRepository(
    ExemptionsApi api,
    TeachingContextStore context,
    @Named('student') JsonFileCache cache,
  ) => ExemptionsRepositoryImpl(api, context, CachedReads(cache));
}
