part of 'ward_repository_impl.dart';

/// The Ward's read-only records and the parent-only actions (CRP appeal,
/// absence documents), each cached under its own key.
mixin _RecordReads on _WardBase {
  @override
  Future<WardOverview?> cachedProfile({required int userId}) =>
      _read(userId, 'profile', WardOverview.fromJson);

  @override
  Future<Result<WardOverview>> fetchProfile({required int userId}) => _fetch(
    userId,
    'profile',
    () => _api.fetchOverview(wardId),
    (o) => o.toJson(),
  );

  @override
  Future<WardMeetings?> cachedMeetings({required int userId}) =>
      _read(userId, 'meetings', WardMeetings.fromJson);

  @override
  Future<Result<WardMeetings>> fetchMeetings({required int userId}) => _fetch(
    userId,
    'meetings',
    () => _api.fetchMeetings(wardId),
    (m) => m.toJson(),
  );

  @override
  Future<WardSteps?> cachedSteps({required int userId}) =>
      _read(userId, 'steps', WardSteps.fromJson);

  @override
  Future<Result<WardSteps>> fetchSteps({required int userId}) =>
      _fetch(userId, 'steps', () => _api.fetchSteps(wardId), (s) => s.toJson());

  @override
  Future<WardAppeals?> cachedAppeals({required int userId}) =>
      _read(userId, 'appeals', WardAppeals.fromJson);

  @override
  Future<Result<WardAppeals>> fetchAppeals({required int userId}) => _fetch(
    userId,
    'appeals',
    () => _api.fetchAppeals(wardId),
    (a) => a.toJson(),
  );

  @override
  Future<WardSubjectChanges?> cachedChanges({required int userId}) =>
      _read(userId, 'changes', WardSubjectChanges.fromJson);

  @override
  Future<Result<WardSubjectChanges>> fetchChanges({required int userId}) =>
      _fetch(
        userId,
        'changes',
        () => _api.fetchSubjectChanges(wardId),
        (c) => c.toJson(),
      );

  @override
  Future<WardHomework?> cachedHomework({required int userId}) =>
      _read(userId, 'homework', WardHomework.fromJson);

  @override
  Future<Result<WardHomework>> fetchHomework({required int userId}) => _fetch(
    userId,
    'homework',
    () => _extras.fetchHomework(wardId),
    (h) => h.toJson(),
  );

  @override
  Future<WardExams?> cachedExams({required int userId}) =>
      _read(userId, 'exams', WardExams.fromJson);

  @override
  Future<Result<WardExams>> fetchExams({required int userId}) => _fetch(
    userId,
    'exams',
    () => _extras.fetchExams(wardId),
    (e) => e.toJson(),
  );

  @override
  Future<WardChallans?> cachedChallans({required int userId}) =>
      _read(userId, 'challans', WardChallans.fromJson);

  @override
  Future<Result<WardChallans>> fetchChallans({required int userId}) => _fetch(
    userId,
    'challans',
    () => _extras.fetchChallans(wardId),
    (c) => c.toJson(),
  );

  @override
  Future<Result<Uint8List>> printedChallanPdf(int id) =>
      _extras.fetchChallanPdf(id);

  @override
  Future<WardCrp?> cachedCrp({required int userId}) =>
      _read(userId, 'crp', WardCrp.fromJson);

  @override
  Future<Result<WardCrp>> fetchCrp({required int userId}) =>
      _fetch(userId, 'crp', () => _extras.fetchCrp(wardId), (c) => c.toJson());

  @override
  Future<Result<int>> appealCrp(int withdrawal, String grounds) =>
      _extras.appealCrp(wardId, withdrawal, grounds);
}
