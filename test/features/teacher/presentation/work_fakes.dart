import 'dart:async';

import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/my_sitting.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/quiz_options.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/discipline_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/exemptions_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/meetings_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/outbox_flush.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/quiz_draft.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/subject_change_repository.dart';
import 'package:mocktail/mocktail.dart';

/// An in-memory [MarksRepository]: a sitting to read, scripted send
/// results, and a real outbox.
class FakeMarksRepository implements MarksRepository {
  /// Creates the fake.
  FakeMarksRepository({this.sitting, this.cached});

  /// What a read returns (a failure when `null`).
  SittingDetail? sitting;

  /// The cached copy.
  SittingDetail? cached;

  /// Failure for a read.
  Failure readFailure = const Failure.noConnection();

  /// Results for successive sends; the last repeats.
  final List<Result<ScoresSaved>> sends = [ok((entered: 1, changed: 0))];

  /// Every submission sent.
  final List<PendingScores> sent = [];

  /// The outbox.
  final Map<int, PendingScores> outbox = {};

  /// Result of a section submit.
  Result<void> submitResult = ok(null);

  /// Sections submitted.
  final List<int> submitted = [];

  /// When set, sends wait for it.
  Completer<void>? gate;

  @override
  Future<MySittings?> cachedSittings({required int userId}) async => null;

  @override
  Future<Result<MySittings>> fetchSittings({required int userId}) async =>
      ok(const MySittings());

  @override
  Future<SittingDetail?> cachedSitting(int id, {required int userId}) async =>
      cached;

  @override
  Future<Result<SittingDetail>> fetchSitting(
    int id, {
    required int userId,
  }) async => sitting == null ? fail(readFailure) : ok(sitting!);

  @override
  Future<Result<ScoresSaved>> send(PendingScores scores) async {
    sent.add(scores);
    await gate?.future;
    return sends.length > 1 ? sends.removeAt(0) : sends.first;
  }

  @override
  Future<Result<void>> submitSection(int sitting, int group) async {
    submitted.add(group);
    return submitResult;
  }

  @override
  Future<PendingScores?> pending(int sitting, {required int userId}) async =>
      outbox[sitting];

  @override
  Future<List<PendingScores>> allPending({required int userId}) async =>
      outbox.values.toList();

  @override
  Future<void> keepPending(PendingScores s, {required int userId}) async =>
      outbox[s.assessment] = s;

  @override
  Future<void> clearPending(int sitting, {required int userId}) async =>
      outbox.remove(sitting);

  @override
  Future<FlushResult> flushPending({required int userId}) async {
    var sent = 0;
    for (final p in [...outbox.values]) {
      if ((await send(p)).isRight()) {
        outbox.remove(p.assessment);
        sent++;
      }
    }
    return (sent: sent, left: outbox.length);
  }

  @override
  Future<QuizOptions?> cachedQuizOptions({required int userId}) async => null;

  @override
  Future<Result<QuizOptions>> fetchQuizOptions({required int userId}) async =>
      ok(const QuizOptions());

  @override
  Future<Result<int>> declareQuiz(QuizDraft quiz) async => ok(99);
}

/// A mocktail [DisciplineCasesRepository].
class MockDisciplineRepository extends Mock
    implements DisciplineCasesRepository;

/// A mocktail [MeetingsRepository].
class MockMeetingsRepository extends Mock implements MeetingsRepository;

/// A mocktail [ChangeRequestsRepository].
class MockChangesRepository extends Mock implements ChangeRequestsRepository;

/// A mocktail [PeerDecisionsRepository].
class MockPeerRepository extends Mock implements PeerDecisionsRepository;

/// A mocktail [ExemptionsRepository].
class MockExemptionsRepository extends Mock implements ExemptionsRepository;
