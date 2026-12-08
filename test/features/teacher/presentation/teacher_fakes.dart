import 'dart:async';

import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/outbox_flush.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_marks.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_homework_repository.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_students_repository.dart';
import 'package:mocktail/mocktail.dart';

/// An in-memory [RegisterRepository]: a register to read, scripted send
/// results, and a real outbox.
class FakeRegisterRepository implements RegisterRepository {
  /// Creates the fake.
  FakeRegisterRepository({this.register, this.cached});

  /// What a read returns (a failure when `null`).
  SessionRegister? register;

  /// The cached copy.
  SessionRegister? cached;

  /// Failure for a read.
  Failure readFailure = const Failure.noConnection();

  /// Results for successive sends; the last repeats.
  final List<Result<MarkResult>> sends = [ok(const MarkResult(changed: 1))];

  /// Every submission sent.
  final List<PendingMarks> sent = [];

  /// The outbox.
  final Map<int, PendingMarks> outbox = {};

  /// When set, sends wait for it.
  Completer<void>? gate;

  @override
  Future<SessionRegister?> cachedRegister(
    int session, {
    required int userId,
  }) async => cached;

  @override
  Future<Result<SessionRegister>> fetchRegister(
    int session, {
    required int userId,
  }) async => register == null ? fail(readFailure) : ok(register!);

  @override
  Future<Result<MarkResult>> send(PendingMarks marks) async {
    sent.add(marks);
    await gate?.future;
    return sends.length > 1 ? sends.removeAt(0) : sends.first;
  }

  @override
  Future<List<PendingMarks>> allPending({required int userId}) async =>
      outbox.values.toList();

  @override
  Future<PendingMarks?> pending(int session, {required int userId}) async =>
      outbox[session];

  @override
  Future<void> keepPending(PendingMarks marks, {required int userId}) async =>
      outbox[marks.session] = marks;

  @override
  Future<void> clearPending(int session, {required int userId}) async =>
      outbox.remove(session);

  @override
  Future<FlushResult> flushPending({required int userId}) async {
    var sent = 0;
    for (final p in [...outbox.values]) {
      if (p.refused != null) continue;
      if ((await send(p)).isRight()) {
        outbox.remove(p.session);
        sent++;
      }
    }
    return (sent: sent, left: outbox.length);
  }
}

/// A mocktail [TeacherHomeworkRepository].
class MockHomeworkRepository extends Mock implements TeacherHomeworkRepository;

/// A mocktail [TeacherStudentsRepository].
class MockStudentsRepository extends Mock implements TeacherStudentsRepository;

/// Fallbacks for mocktail `any()`.
void registerTeacherFallbacks() {
  registerFallbackValue((
    group: 0,
    title: '',
    description: '',
    type: '',
    due: null,
    maxMarks: null,
    files: const <({String path, String name})>[],
  ));
}
