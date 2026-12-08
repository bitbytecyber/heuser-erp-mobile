import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' show Left, Right;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_homework_repository.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

part 'query_thread_cubit.freezed.dart';

/// State of [QueryThreadCubit].
@freezed
sealed class QueryThreadState with _$QueryThreadState {
  /// Reading the thread ([question] is the list's copy, if any).
  const factory QueryThreadState.loading({HomeworkQuestion? question}) =
      QueryThreadLoading;

  /// The thread; [busy] while a reply or resolve is on its way, [failure]
  /// when the last one was refused or could not be sent.
  const factory QueryThreadState.ready(
    HomeworkQuestion question, {
    @Default(false) bool busy,
    Failure? failure,

    /// Bumped after a reply went through (the page clears its field).
    @Default(0) int sent,
  }) = QueryThreadReady;

  /// The thread could not be read.
  const factory QueryThreadState.failed(Failure failure) = QueryThreadFailed;
}

/// One question's thread for the teacher: read it (and mark it read), reply,
/// mark resolved or reopen. Every action answers the whole question. One
/// action at a time; a second tap while busy is ignored.
class QueryThreadCubit extends Cubit<QueryThreadState> {
  /// Creates the cubit for question [id].
  QueryThreadCubit(this._repo, this.id, {HomeworkQuestion? summary})
    : super(QueryThreadState.loading(question: summary));

  final TeacherHomeworkRepository _repo;

  /// The question.
  final String id;

  /// Reads the thread; an unread one is marked read.
  Future<void> start() async {
    final r = await _repo.fetchQuestion(id);
    if (isClosed) return;
    switch (r) {
      case Left(value: final f):
        emit(QueryThreadState.failed(f));
      case Right(value: final q):
        emit(QueryThreadState.ready(q));
        if (q.unread) {
          final read = await _repo.markRead(id);
          final fresh = read.valueOrNull;
          if (!isClosed && fresh != null) emit(QueryThreadState.ready(fresh));
        }
    }
  }

  /// Sends [body] as a reply.
  Future<void> reply(String body) async {
    final text = body.trim();
    if (text.isEmpty) return;
    await _act(() => _repo.reply(id, text), replied: true);
  }

  /// Marks the question resolved ([on]) or reopens it.
  Future<void> resolve({required bool on}) =>
      _act(() => _repo.resolve(id, on: on));

  Future<void> _act(
    Future<Result<HomeworkQuestion>> Function() run, {
    bool replied = false,
  }) async {
    final s = state;
    if (s is! QueryThreadReady || s.busy) return;
    emit(QueryThreadState.ready(s.question, busy: true, sent: s.sent));
    final r = await run();
    if (isClosed) return;
    emit(
      r.fold(
        (f) => QueryThreadState.ready(s.question, failure: f, sent: s.sent),
        (q) => QueryThreadState.ready(q, sent: replied ? s.sent + 1 : s.sent),
      ),
    );
  }
}
