import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/restriction_check.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';

part 'homework_detail_bloc.freezed.dart';

/// Events of [HomeworkDetailBloc].
@freezed
sealed class HomeworkDetailEvent with _$HomeworkDetailEvent {
  /// First load: the cached copy (if any), then the network.
  const factory HomeworkDetailEvent.started() = HomeworkDetailStarted;

  /// Pull to refresh / resume.
  const factory HomeworkDetailEvent.refreshed() = HomeworkDetailRefreshed;

  /// It was handed in: the server's answer replaces the piece.
  const factory HomeworkDetailEvent.handedIn(HomeworkItem item) =
      HomeworkDetailHandedIn;

  /// Re-read the questions (back from a thread, or after asking).
  const factory HomeworkDetailEvent.questionsRefreshed() =
      HomeworkDetailQuestionsRefreshed;
}

/// State of [HomeworkDetailBloc].
@freezed
sealed class HomeworkDetailState with _$HomeworkDetailState {
  /// Nothing cached yet.
  const factory HomeworkDetailState.loading() = HomeworkDetailLoading;

  /// The piece; [questions] is `null` until they load (never cached:
  /// they change under the student), [questionsFailure] when they failed.
  const factory HomeworkDetailState.ready({
    required HomeworkItem item,
    @Default(false) bool refreshing,
    Failure? failure,
    List<HomeworkQuestion>? questions,
    Failure? questionsFailure,
  }) = HomeworkDetailReady;

  /// The first load failed and nothing is cached (`404`: not theirs).
  const factory HomeworkDetailState.failure(Failure failure) =
      HomeworkDetailFailed;

  /// The portal is restricted.
  const factory HomeworkDetailState.restricted(Restriction restriction) =
      HomeworkDetailRestricted;
}

/// One piece of homework: instructions, files, the student's work and the
/// feedback, cache first; the questions about it, live.
class HomeworkDetailBloc
    extends Bloc<HomeworkDetailEvent, HomeworkDetailState> {
  /// Creates the bloc for homework [_id] of the signed-in user.
  HomeworkDetailBloc(
    this._repo,
    this._student,
    this._id, {
    required this._userId,
  }) : super(const HomeworkDetailState.loading()) {
    // restartable: a refresh supersedes a load still in flight.
    on<HomeworkDetailStarted>(_onStarted, transformer: restartable());
    on<HomeworkDetailRefreshed>(
      (e, emit) => _fetch(emit),
      transformer: restartable(),
    );
    on<HomeworkDetailHandedIn>(_onHandedIn);
    on<HomeworkDetailQuestionsRefreshed>(
      (e, emit) => _questions(emit),
      transformer: restartable(),
    );
  }

  final HomeworkRepository _repo;
  final StudentRepository _student;
  final String _id;
  final int _userId;

  static HomeworkDetailState _with(
    HomeworkDetailReady s, {
    HomeworkItem? item,
    bool? refreshing,
    Failure? failure,
    bool keepFailure = true,
    List<HomeworkQuestion>? questions,
    Failure? questionsFailure,
    bool keepQuestionsFailure = true,
  }) => HomeworkDetailState.ready(
    item: item ?? s.item,
    refreshing: refreshing ?? s.refreshing,
    failure: failure ?? (keepFailure ? s.failure : null),
    questions: questions ?? s.questions,
    questionsFailure:
        questionsFailure ?? (keepQuestionsFailure ? s.questionsFailure : null),
  );

  Future<void> _onStarted(
    HomeworkDetailStarted e,
    Emitter<HomeworkDetailState> emit,
  ) async {
    final cached = await _repo.cachedDetail(_id, userId: _userId);
    if (emit.isDone) return;
    if (cached != null) {
      emit(HomeworkDetailState.ready(item: cached, refreshing: true));
    }
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<HomeworkDetailState> emit) async {
    final s = state;
    if (s is HomeworkDetailReady && !s.refreshing) {
      emit(_with(s, refreshing: true));
    }
    if (s is HomeworkDetailFailed) emit(const HomeworkDetailState.loading());
    final (r, q) = await (
      _repo.fetchDetail(_id, userId: _userId),
      _repo.questions(_id),
    ).wait;
    if (emit.isDone) return;
    await r.fold(
      (f) async {
        final restriction = await restrictionBehind(
          f,
          _student,
          userId: _userId,
        );
        if (emit.isDone) return;
        final now = state;
        emit(
          restriction != null
              ? HomeworkDetailState.restricted(restriction)
              : now is HomeworkDetailReady
              ? _with(now, refreshing: false, failure: f)
              : HomeworkDetailState.failure(f),
        );
      },
      (item) async {
        final now = state;
        final base = now is HomeworkDetailReady
            ? _with(now, item: item, refreshing: false, keepFailure: false)
            : HomeworkDetailState.ready(item: item);
        emit(_withQuestions(base as HomeworkDetailReady, q));
      },
    );
  }

  static HomeworkDetailState _withQuestions(
    HomeworkDetailReady s,
    Result<QuestionPage> page,
  ) => page.fold(
    (f) => _with(s, questionsFailure: f),
    (p) => _with(s, questions: p.results, keepQuestionsFailure: false),
  );

  void _onHandedIn(
    HomeworkDetailHandedIn e,
    Emitter<HomeworkDetailState> emit,
  ) {
    final s = state;
    if (s is HomeworkDetailReady) emit(_with(s, item: e.item));
  }

  Future<void> _questions(Emitter<HomeworkDetailState> emit) async {
    final q = await _repo.questions(_id);
    if (emit.isDone) return;
    final s = state;
    if (s is HomeworkDetailReady) emit(_withQuestions(s, q));
  }
}
