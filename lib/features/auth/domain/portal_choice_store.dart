import 'package:heuser_erp_mobile/features/me/domain/abilities.dart';

/// Which portal a person holding several last chose, per user, so the app
/// reopens where they left it.
abstract class PortalChoiceStore {
  /// The portal [userId] last switched to, or `null`.
  Future<Portal?> read(int userId);

  /// Remembers [portal] for [userId].
  Future<void> write(int userId, Portal portal);
}

/// An in-memory store (tests, previews).
class InMemoryPortalChoiceStore implements PortalChoiceStore {
  /// Choices by user id.
  final Map<int, Portal> choices = {};

  @override
  Future<Portal?> read(int userId) async => choices[userId];

  @override
  Future<void> write(int userId, Portal portal) async =>
      choices[userId] = portal;
}
