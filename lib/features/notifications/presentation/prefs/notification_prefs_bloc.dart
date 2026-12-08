import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/notification_prefs_repository.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/preference_matrix.dart';

part 'notification_prefs_bloc.freezed.dart';

/// Events of [NotificationPrefsBloc].
@freezed
sealed class NotificationPrefsEvent with _$NotificationPrefsEvent {
  /// First load: the cached copy (if any), then the network.
  const factory NotificationPrefsEvent.started() = NotificationPrefsStarted;

  /// Pull to refresh.
  const factory NotificationPrefsEvent.refreshed() = NotificationPrefsRefreshed;

  /// The student flipped a channel of a category.
  const factory NotificationPrefsEvent.toggled({
    required String categoryKey,
    required PrefTransport transport,
    required bool enabled,
  }) = NotificationPrefsToggled;

  /// Quiet hours or the summary changed.
  const factory NotificationPrefsEvent.settingsChanged(
    NotificationSettings settings,
  ) = NotificationPrefsSettingsChanged;
}

/// State of [NotificationPrefsBloc].
@freezed
sealed class NotificationPrefsState with _$NotificationPrefsState {
  /// Nothing cached yet.
  const factory NotificationPrefsState.loading() = NotificationPrefsLoading;

  /// Content. [refreshing] while a fetch runs behind it; [failure] when it
  /// failed and this is the cached copy; [saveFailure] once per
  /// [saveFailureSeq] when a change was refused and rolled back.
  const factory NotificationPrefsState.ready({
    required NotificationPrefs prefs,
    @Default(false) bool refreshing,
    Failure? failure,
    Failure? saveFailure,
    @Default(0) int saveFailureSeq,
  }) = NotificationPrefsReady;

  /// The first load failed and nothing is cached.
  const factory NotificationPrefsState.failure(Failure failure) =
      NotificationPrefsFailed;
}

/// The notification preferences page: cache first; every change is shown at
/// once, saved, and rolled back if the server refuses it.
class NotificationPrefsBloc
    extends Bloc<NotificationPrefsEvent, NotificationPrefsState> {
  /// Creates the bloc for the signed-in user.
  NotificationPrefsBloc(this._repo, {required this._userId})
    : super(const NotificationPrefsState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<NotificationPrefsStarted>(_onStarted, transformer: restartable());
    on<NotificationPrefsRefreshed>(
      (e, emit) => _fetch(emit),
      transformer: restartable(),
    );
    // sequential: writes reach the server in the order the student made them.
    on<NotificationPrefsToggled>(_onToggled, transformer: sequential());
    on<NotificationPrefsSettingsChanged>(
      _onSettings,
      transformer: sequential(),
    );
  }

  final NotificationPrefsRepository _repo;
  final int _userId;

  static NotificationPrefsState _ready(
    NotificationPrefsReady s, {
    NotificationPrefs? prefs,
    bool? refreshing,
    Failure? failure,
    bool keepFailure = true,
    Failure? saveFailure,
  }) => NotificationPrefsState.ready(
    prefs: prefs ?? s.prefs,
    refreshing: refreshing ?? s.refreshing,
    failure: failure ?? (keepFailure ? s.failure : null),
    saveFailure: saveFailure ?? s.saveFailure,
    saveFailureSeq: saveFailure == null
        ? s.saveFailureSeq
        : s.saveFailureSeq + 1,
  );

  Future<void> _onStarted(
    NotificationPrefsStarted e,
    Emitter<NotificationPrefsState> emit,
  ) async {
    final cached = await _repo.cached(userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(NotificationPrefsState.ready(prefs: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<NotificationPrefsState> emit) async {
    final s = state;
    if (s is NotificationPrefsReady && !s.refreshing) {
      emit(_ready(s, refreshing: true));
    }
    if (s is NotificationPrefsFailed) {
      emit(const NotificationPrefsState.loading());
    }
    final r = await _repo.fetch(userId: _userId);
    if (emit.isDone) return;
    final now = state;
    r.fold(
      (f) => emit(
        now is NotificationPrefsReady
            ? _ready(now, refreshing: false, failure: f)
            : NotificationPrefsState.failure(f),
      ),
      (p) => emit(
        now is NotificationPrefsReady
            ? _ready(now, prefs: p, refreshing: false, keepFailure: false)
            : NotificationPrefsState.ready(prefs: p),
      ),
    );
  }

  Future<void> _onToggled(
    NotificationPrefsToggled e,
    Emitter<NotificationPrefsState> emit,
  ) async {
    final s = state;
    if (s is! NotificationPrefsReady) return;
    final category = s.prefs.categories
        .where((c) => c.key == e.categoryKey)
        .firstOrNull;
    if (category == null) return;
    final writes = rowsToWrite(category, e.transport, enabled: e.enabled);
    if (writes.isEmpty) return;
    final before = s.prefs.preferences;
    emit(
      _ready(
        s,
        prefs: s.prefs.copyWith(preferences: upsertRows(before, writes)),
      ),
    );
    final r = await _repo.savePreferences(writes);
    if (emit.isDone) return;
    final now = state as NotificationPrefsReady;
    await r.fold(
      (f) async {
        // Roll back only this change's rows (to what was saved before, or
        // to no row at all); later changes stay.
        bool written(PreferenceRow p) => writes.any(
          (w) => w.categoryKey == p.categoryKey && w.transport == p.transport,
        );
        final rows = [
          ...now.prefs.preferences.where((p) => !written(p)),
          ...before.where(written),
        ];
        emit(
          _ready(
            now,
            prefs: now.prefs.copyWith(preferences: rows),
            saveFailure: f,
          ),
        );
      },
      (saved) async {
        final prefs = now.prefs.copyWith(
          preferences: upsertRows(now.prefs.preferences, saved),
        );
        emit(_ready(now, prefs: prefs));
        await _repo.remember(prefs, userId: _userId);
      },
    );
  }

  Future<void> _onSettings(
    NotificationPrefsSettingsChanged e,
    Emitter<NotificationPrefsState> emit,
  ) async {
    final s = state;
    if (s is! NotificationPrefsReady) return;
    final before = s.prefs.settings;
    emit(_ready(s, prefs: s.prefs.copyWith(settings: e.settings)));
    final r = await _repo.saveSettings(e.settings);
    if (emit.isDone) return;
    final now = state as NotificationPrefsReady;
    await r.fold(
      (f) async => emit(
        _ready(
          now,
          prefs: now.prefs.copyWith(settings: before),
          saveFailure: f,
        ),
      ),
      (saved) async {
        final prefs = now.prefs.copyWith(settings: saved);
        emit(_ready(now, prefs: prefs));
        await _repo.remember(prefs, userId: _userId);
      },
    );
  }
}
