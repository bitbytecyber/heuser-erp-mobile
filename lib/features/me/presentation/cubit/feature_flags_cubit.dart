import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_erp_mobile/features/me/domain/feature_flags_repository.dart';

/// The flags the Me tab needs (e.g. `support` for the Helpdesk row): the
/// cached copy at once, then the server's. A failed read keeps what is
/// known; an unknown flag reads as off.
class FeatureFlagsCubit extends Cubit<Map<String, bool>> {
  /// Creates the cubit for the signed-in user.
  FeatureFlagsCubit(this._repo, {required this._userId}) : super(const {});

  final FeatureFlagsRepository _repo;
  final int _userId;

  /// Loads the cache, then the network.
  Future<void> start() async {
    final cached = await _repo.cached(userId: _userId);
    if (isClosed) return;
    if (cached != null) emit(cached);
    final r = await _repo.fetch(userId: _userId);
    if (isClosed) return;
    r.fold((_) {}, emit);
  }

  /// Whether [flag] is on.
  bool isOn(String flag) => state[flag] ?? false;
}
