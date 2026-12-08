import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/teacher/data/datasources/teaching_api.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teaching_context.dart';
import 'package:heuser_erp_mobile/shared/campus/campus_source.dart';

/// The teacher's campus and year: read once per session (then from memory),
/// the last copy on disk used when the read fails, so Today and Homework
/// work offline. It is the Teacher portal's [CampusSource] for the features
/// the portal composes (counselling, the staff Me area).
class TeachingContextStore implements CampusSource {
  /// Creates the store.
  TeachingContextStore(this._api, this._cached);

  final TeachingApi _api;
  final CachedReads _cached;
  final _memory = <int, TeachingContext>{};

  String _key(int userId) => 'tp_${userId}_context';

  /// The context for [userId].
  Future<Result<TeachingContext>> context({required int userId}) async {
    final known = _memory[userId];
    if (known != null) return ok(known);
    final r = await _cached.fetch(
      _key(userId),
      _api.fetchContext,
      (c) => c.toJson(),
    );
    final value = r.valueOrNull;
    if (value != null) {
      _memory[userId] = value;
      return r;
    }
    final cached = await _cached.read(_key(userId), TeachingContext.fromJson);
    return cached == null ? r : ok(cached);
  }

  /// Runs [run] with the teacher's context, or fails as reading it did.
  Future<Result<T>> withContext<T>(
    int userId,
    Future<Result<T>> Function(TeachingContext c) run,
  ) async {
    final c = await context(userId: userId);
    return await c.fold((f) async => fail<T>(f), run);
  }

  /// Runs [run] on the teacher's campus.
  Future<Result<T>> onCampus<T>(
    int userId,
    Future<Result<T>> Function(int campus) run,
  ) => withContext(userId, (c) => run(c.campusId));

  @override
  Future<Result<int>> campus({required int userId}) async =>
      (await context(userId: userId)).map((c) => c.campusId);
}
