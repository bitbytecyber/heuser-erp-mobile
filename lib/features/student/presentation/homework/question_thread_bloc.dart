import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/question_rules.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

part 'question_thread_bloc.freezed.dart';

/// Events of [QuestionThreadBloc].
@freezed
sealed class QuestionThreadEvent with _$QuestionThreadEvent {
  /// First load (then marked read if it was unread).
  const factory QuestionThreadEvent.started() = QuestionThreadStarted;

  /// Pull to refresh.
  const factory QuestionThreadEvent.refreshed() = QuestionThreadRefreshed;

  /// The student replies with [body] (their own question only).
  const factory QuestionThreadEvent.replied(String body) =
      QuestionThreadReplied;

  /// Follow / unfollow a classmate's question (optimistic).
  const factory QuestionThreadEvent.followToggled() =
      QuestionThreadFollowToggled;

  /// Resolve ([on]) or reopen their own question.
  const factory QuestionThreadEvent.resolveToggled({required bool on}) =
      QuestionThreadResolveToggled;
}

/// What the page tells the student once.
enum QuestionNotice {
  /// A reply went out.
  replied,

  /// Marked resolved.
  resolved,

  /// Reopened.
  reopened,
}

/// State of [QuestionThreadBloc].
@freezed
sealed class QuestionThreadState with _$QuestionThreadState {
  /// Loading the first time.
  const factory QuestionThreadState.loading() = QuestionThreadLoading;

  /// The thread; [busy] while a write is out; [notice] or [failure] once
  /// per [seq].
  const factory QuestionThreadState.ready({
    required HomeworkQuestion question,
    @Default(false) bool refreshing,
    @Default(false) bool busy,
    QuestionNotice? notice,
    Failure? failure,
    @Default(0) int seq,
  }) = QuestionThreadReady;

  /// The first load failed.
  const factory QuestionThreadState.failure(Failure failure) =
      QuestionThreadFailed;
}

/// One question's thread: messages, the student's reply, resolve/reopen,
/// and "I have the same question" for a classmate's.
class QuestionThreadBloc
    extends Bloc<QuestionThreadEvent, QuestionThreadState> {
  /// Creates the bloc for question [_id].
  QuestionThreadBloc(this._repo, this._id)
    : super(const QuestionThreadState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<QuestionThreadStarted>((e, emit) => _load(emit, markRead: true));
    on<QuestionThreadRefreshed>(
      (e, emit) => _load(emit),
      transformer: restartable(),
    );
    // droppable: one write at a time; a double tap sends once.
    on<QuestionThreadReplied>(
      (e, emit) => _write(
        emit,
        () => _repo.reply(_id, e.body.trim()),
        QuestionNotice.replied,
      ),
      transformer: droppable(),
    );
    on<QuestionThreadResolveToggled>(
      (e, emit) => _write(
        emit,
        () => _repo.resolve(_id, on: e.on),
        e.on ? QuestionNotice.resolved : QuestionNotice.reopened,
      ),
      transformer: droppable(),
    );
    on<QuestionThreadFollowToggled>(_onFollow, transformer: droppable());
  }

  final HomeworkRepository _repo;
  final String _id;

  Future<void> _load(
    Emitter<QuestionThreadState> emit, {
    bool markRead = false,
  }) async {
    final s = state;
    if (s is QuestionThreadReady) emit(_ready(s, refreshing: true));
    if (s is QuestionThreadFailed) emit(const QuestionThreadState.loading());
    final r = await _repo.question(_id);
    if (emit.isDone) return;
    final now = state;
    await r.fold(
      (f) async => emit(
        now is QuestionThreadReady
            ? _ready(now, refreshing: false, failure: f)
            : QuestionThreadState.failure(f),
      ),
      (q) async {
        emit(
          now is QuestionThreadReady
              ? _ready(now, question: q, refreshing: false)
              : QuestionThreadState.ready(question: q),
        );
        if (markRead && q.unread) {
          final read = await _repo.markRead(_id);
          final after = state;
          if (emit.isDone || after is! QuestionThreadReady) return;
          if (read.valueOrNull case final q?) emit(_ready(after, question: q));
        }
      },
    );
  }

  Future<void> _write(
    Emitter<QuestionThreadState> emit,
    Future<Result<HomeworkQuestion>> Function() run,
    QuestionNotice notice,
  ) async {
    final s = state;
    if (s is! QuestionThreadReady || s.busy) return;
    emit(_ready(s, busy: true));
    final r = await run();
    if (emit.isDone) return;
    final now = state as QuestionThreadReady;
    emit(
      r.fold(
        (f) => _ready(now, busy: false, failure: f),
        (q) => _ready(now, question: q, busy: false, notice: notice),
      ),
    );
  }

  Future<void> _onFollow(
    QuestionThreadFollowToggled e,
    Emitter<QuestionThreadState> emit,
  ) async {
    final s = state;
    if (s is! QuestionThreadReady || !canFollow(s.question)) return;
    final before = s.question;
    // Optimistic: the toggle is cheap to undo if the server refuses.
    emit(_ready(s, question: toggledFollow(before), busy: true));
    final r = await _repo.follow(_id, on: !before.isFollowing);
    if (emit.isDone) return;
    final now = state as QuestionThreadReady;
    emit(
      r.fold(
        (f) => _ready(now, question: before, busy: false, failure: f),
        (q) => _ready(now, question: q, busy: false),
      ),
    );
  }

  static QuestionThreadState _ready(
    QuestionThreadReady s, {
    HomeworkQuestion? question,
    bool? refreshing,
    bool? busy,
    QuestionNotice? notice,
    Failure? failure,
  }) => QuestionThreadState.ready(
    question: question ?? s.question,
    refreshing: refreshing ?? s.refreshing,
    busy: busy ?? s.busy,
    notice: notice ?? (failure == null ? s.notice : null),
    failure: failure ?? (notice == null ? s.failure : null),
    seq: notice != null || failure != null ? s.seq + 1 : s.seq,
  );
}
