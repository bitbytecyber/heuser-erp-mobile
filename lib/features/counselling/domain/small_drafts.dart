import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';

part 'small_drafts.freezed.dart';

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// What stops a commitment, freeze or recommendation from being sent.
enum DraftProblem {
  /// A required text is empty.
  text,

  /// A second required text is empty (a commitment's consequence).
  consequence,

  /// The date is missing or out of range.
  date,
}

/// A Commitment: what the student will do by when, and what happens if
/// they don't (`commitments.add`: both said, due no earlier than today).
@freezed
abstract class CommitmentDraft with _$CommitmentDraft {
  /// Creates the draft.
  const factory CommitmentDraft({
    @Default('') String what,
    DateTime? dueOn,
    @Default('') String consequence,
  }) = _CommitmentDraft;
  const CommitmentDraft._();

  /// What is missing or wrong on [today].
  Set<DraftProblem> problems(DateTime today) => {
    if (what.trim().isEmpty) DraftProblem.text,
    if (consequence.trim().isEmpty) DraftProblem.consequence,
    if (dueOn == null || _day(dueOn!).isBefore(_day(today))) DraftProblem.date,
  };

  /// The `POST counselling/{id}/commit/` body.
  Map<String, Object?> body() => {
    'what': what.trim(),
    'due_on': dueOn == null ? null : isoDay(dueOn!),
    'consequence': consequence.trim(),
  };
}

/// A Portal freeze: the reason (internal, never shown to the student) and
/// an optional review date still to come (`freezes.freeze`).
@freezed
abstract class FreezeDraft with _$FreezeDraft {
  /// Creates the draft.
  const factory FreezeDraft({@Default('') String reason, DateTime? reviewOn}) =
      _FreezeDraft;
  const FreezeDraft._();

  /// What is missing or wrong on [today].
  Set<DraftProblem> problems(DateTime today) => {
    if (reason.trim().isEmpty) DraftProblem.text,
    if (reviewOn != null && !_day(reviewOn!).isAfter(_day(today)))
      DraftProblem.date,
  };

  /// The `POST counselling/freezes/` body.
  Map<String, Object?> body(int campus, int student) => {
    'campus': campus,
    'student': student,
    'reason': reason.trim(),
    if (reviewOn != null) 'review_on': isoDay(reviewOn!),
  };
}

/// A Counsellor's recommendation: probation or suspension, with a reason
/// (`recommendations.recommend`).
@freezed
abstract class RecommendDraft with _$RecommendDraft {
  /// Creates the draft.
  const factory RecommendDraft({
    @Default('probation') String wants,
    @Default('') String reason,
  }) = _RecommendDraft;
  const RecommendDraft._();

  /// What is missing.
  Set<DraftProblem> problems() => {
    if (reason.trim().isEmpty) DraftProblem.text,
  };

  /// The `POST counselling/recommendations/` body.
  Map<String, Object?> body(int campus, int student) => {
    'campus': campus,
    'student': student,
    'wants': wants,
    'reason': reason.trim(),
  };
}
