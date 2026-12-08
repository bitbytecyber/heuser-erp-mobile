import 'package:heuser_erp_mobile/core/network/result.dart';

/// Where a staff feature gets the campus its endpoints ask for (`?campus=`).
/// The portal decides: the Teacher portal answers with the campus of the
/// teacher's teaching year (`TeachingContextStore`), the Staff portal will
/// answer from the account's role. Features that several portals compose
/// (counselling, the staff Me area) depend on this, never on a portal.
abstract interface class CampusSource {
  /// The campus for [userId], or why it could not be read.
  Future<Result<int>> campus({required int userId});
}

/// Runs [run] on [source]'s campus for [userId], or fails as reading it did.
Future<Result<T>> onCampusOf<T>(
  CampusSource source,
  int userId,
  Future<Result<T>> Function(int campus) run,
) async {
  final c = await source.campus(userId: userId);
  return await c.fold((f) async => fail<T>(f), run);
}
