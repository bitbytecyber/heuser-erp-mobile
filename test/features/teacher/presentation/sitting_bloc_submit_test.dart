import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/pending_scores.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sitting_bloc.dart';

import '../teacher_fixtures.dart';
import 'work_fakes.dart';

void main() {
  late SittingDetail sitting;
  late int a;

  setUp(() {
    sitting = SittingDetail.fromJson(teacherMap('sitting'));
    a = sitting.candidates[0].student;
  });

  SittingBloc bloc(FakeMarksRepository repo, {Stream<bool>? online}) =>
      SittingBloc(repo, sitting: 35, userId: 1, online: online);

  Future<SittingBloc> started(
    FakeMarksRepository repo, {
    Stream<bool>? online,
  }) async {
    final x = bloc(repo, online: online)..add(const SittingEvent.started());
    await x.stream.firstWhere((s) => !s.loading && !s.refreshing);
    return x;
  }

  Future<void> type(SittingBloc x, int student, String keys) async {
    x.add(SittingEvent.picked(student));
    for (final k in keys.split('')) {
      x.add(SittingEvent.keyed(k));
    }
    await x.stream.firstWhere(
      (s) => s.draft[student]?.text == keys || s.keyRefused,
    );
  }

  test('a section goes to the HoA once all its marks are in', () async {
    final full = withSaved(sitting, [
      for (final c in sitting.candidates)
        if (c.groupId == 319)
          PendingScore(student: c.student, state: Score.zero),
    ]);
    final repo = FakeMarksRepository(sitting: full);
    final x = await started(repo);
    x.add(const SittingEvent.sectionSubmitted(319));
    await x.stream.firstWhere((s) => s.submitted == 319);
    expect(repo.submitted, [319]);
    await x.close();
  });

  test('a refused submit says why; an incomplete one is not asked', () async {
    final repo = FakeMarksRepository(sitting: sitting)
      ..submitResult = res.fail(const Failure.validation(code: 'incomplete'));
    final x = await started(repo);
    x
      ..add(const SittingEvent.sectionSubmitted(319))
      ..add(const SittingEvent.onlyLeftToggled());
    await x.stream.firstWhere((s) => s.onlyLeft);
    expect(repo.submitted, isEmpty); // 71 left: not asked
    final full = withSaved(sitting, [
      for (final c in sitting.candidates)
        if (c.groupId == 319)
          PendingScore(student: c.student, state: Score.zero),
    ]);
    repo.sitting = full;
    x.add(const SittingEvent.refreshed());
    await x.stream.firstWhere((s) => s.sitting == full);
    x.add(const SittingEvent.sectionSubmitted(319));
    await x.stream.firstWhere((s) => s.submitFailure != null);
    expect(x.state.submitting, isNull);
    await x.close();
  });

  test('the filter: one section, and only those left', () async {
    final x = await started(FakeMarksRepository(sitting: sitting));
    await type(x, a, '5');
    x
      ..add(const SittingEvent.picked(null))
      ..add(const SittingEvent.onlyLeftToggled());
    await x.stream.firstWhere((s) => s.onlyLeft);
    expect(x.state.shown.any((c) => c.student == a), isFalse);
    x.add(const SittingEvent.sectionShown(null));
    await x.stream.firstWhere((s) => s.section == null);
    expect(x.state.shown.length, 70);
    await x.close();
  });
}
