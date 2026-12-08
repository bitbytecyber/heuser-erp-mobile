import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' show Left, Right;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/announcement.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/announcement_draft.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/announcements_repository.dart';

part 'composer_cubit.freezed.dart';

/// What the composer is doing.
enum ComposerBusy {
  /// Saving the draft.
  saving,

  /// Saving, then sending.
  sending,
}

/// The composer: the draft, whether its problems show (after a first try),
/// what is on its way, the refusal, and what the server made: [saved]
/// after a save, [sent] once it went out.
@freezed
abstract class ComposerState with _$ComposerState {
  /// Creates the state.
  const factory ComposerState({
    required AnnouncementDraft draft,
    @Default(false) bool checked,
    ComposerBusy? busy,
    Failure? failure,
    Announcement? saved,
    Announcement? sent,
  }) = _ComposerState;
}

/// Writes an announcement as the web composer does: a draft saved on the
/// server (`POST`, then `PATCH` with its id) and sent with `publish/`. A
/// send saves first; if the save went through and the send did not, the
/// draft keeps its id, so trying again changes that draft rather than
/// making a second. Only one write at a time (a second tap is ignored).
class ComposerCubit extends Cubit<ComposerState> {
  /// Creates the cubit over [initial]; [campusOf] answers the campus that
  /// goes on the draft.
  ComposerCubit(
    this._repo, {
    required AnnouncementDraft initial,
    required this.campusOf,
  }) : super(ComposerState(draft: initial));

  final AnnouncementsRepository _repo;

  /// The sender's campus when they publish to one campus, `null` for the
  /// whole college.
  final Future<int?> Function() campusOf;

  /// Edits the draft.
  void edit(AnnouncementDraft Function(AnnouncementDraft d) change) =>
      emit(state.copyWith(draft: change(state.draft), failure: null));

  /// Whether the draft can be sent as it is.
  bool get canSend => draftProblems(state.draft, forSend: true).isEmpty;

  /// Saves the draft on the server.
  Future<void> saveDraft() async {
    if (state.busy != null) return;
    if (draftProblems(state.draft, forSend: false).isNotEmpty) {
      emit(state.copyWith(checked: true));
      return;
    }
    emit(
      state.copyWith(checked: true, busy: ComposerBusy.saving, failure: null),
    );
    final saved = await _save();
    if (isClosed || saved == null) return;
    emit(state.copyWith(busy: null, saved: saved));
  }

  /// Saves, then sends it now.
  Future<void> send() async {
    if (state.busy != null) return;
    if (!canSend) {
      emit(state.copyWith(checked: true));
      return;
    }
    emit(
      state.copyWith(checked: true, busy: ComposerBusy.sending, failure: null),
    );
    final saved = await _save();
    if (isClosed || saved == null) return;
    final r = await _repo.publish(saved.id);
    if (isClosed) return;
    r.fold(
      (f) => emit(state.copyWith(busy: null, failure: f)),
      (a) => emit(state.copyWith(busy: null, sent: a)),
    );
  }

  Future<Announcement?> _save() async {
    final d = state.draft;
    final campus = await campusOf();
    if (isClosed) return null;
    final r = await _repo.save(draftPayload(d, campusId: campus), id: d.id);
    if (isClosed) return null;
    switch (r) {
      case Left(value: final f):
        emit(state.copyWith(busy: null, failure: f));
        return null;
      case Right(value: final a):
        emit(state.copyWith(draft: d.copyWith(id: a.id)));
        return a;
    }
  }
}
