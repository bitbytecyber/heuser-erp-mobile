import 'dart:convert';
import 'dart:io';

import 'package:heuser_erp_mobile/features/student/data/models/guided_study.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/shared/homework_questions/data/homework_question.dart';

/// Raw JSON of a response captured from the test API for the demo student
/// (Zainab Bukhari, 30 Nov 2026): `homework_list`, details
/// (`homework_marked`, `homework_pending_files`, `homework_late`,
/// `homework_feedback_only`, `homework_no_deadline`, `homework_not_started`
/// — no submission row yet), `homework_submitted` (a hand-in answer),
/// errors (`homework_submit_error_empty`, `homework_submit_error_graded`,
/// `homework_not_found`), `guided_study`, `guided_study_empty`, questions
/// (`questions`, `questions_empty`, `question_peer`, `question_mine`,
/// `question_followed`, `question_unfollowed`, `question_replied`,
/// `question_resolved`, `question_reopened`, `question_created`,
/// `question_read`, `question_reply_error_peer`, `question_create_error`).
Object? homeworkJson(String name) =>
    jsonDecode(File('test/fixtures/homework/$name.json').readAsStringSync());

Map<String, dynamic> _map(String name) =>
    homeworkJson(name)! as Map<String, dynamic>;

/// The captured list.
HomeworkList homeworkListFixture() =>
    HomeworkList.fromJson(_map('homework_list'));

/// A captured piece (detail).
HomeworkItem homeworkFixture(String name) => HomeworkItem.fromJson(_map(name));

/// Captured Guided Study.
GuidedStudy guidedFixture(String name) => GuidedStudy.fromJson(_map(name));

/// A captured question (with its thread).
HomeworkQuestion questionFixture(String name) =>
    HomeworkQuestion.fromJson(_map(name));

/// The captured questions page.
QuestionPage questionsFixture(String name) => QuestionPage.fromJson(_map(name));

/// The demo's "now": Monday 30 Nov 2026, 20:15 (device-local).
final homeworkNow = DateTime(2026, 11, 30, 20, 15);
