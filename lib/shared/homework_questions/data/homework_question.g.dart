// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'homework_question.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestionPage _$QuestionPageFromJson(Map<String, dynamic> json) =>
    _QuestionPage(
      count: (json['count'] as num?)?.toInt() ?? 0,
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => HomeworkQuestion.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <HomeworkQuestion>[],
    );

Map<String, dynamic> _$QuestionPageToJson(_QuestionPage instance) =>
    <String, dynamic>{
      'count': instance.count,
      'results': instance.results.map((e) => e.toJson()).toList(),
    };

_HomeworkQuestion _$HomeworkQuestionFromJson(Map<String, dynamic> json) =>
    _HomeworkQuestion(
      id: json['id'] as String,
      assignment: json['assignment'] as String? ?? '',
      assignmentTitle: json['assignment_title'] as String?,
      assignmentDueDate: json['assignment_due_date'] as String?,
      subjectName: json['subject_name'] as String?,
      studentName: json['student_name'] as String?,
      studentStdId: json['student_std_id'] as String?,
      raisedByName: json['raised_by_name'] as String?,
      raisedByRole: json['raised_by_role'] as String?,
      teacherName: json['teacher_name'] as String?,
      visibility: json['visibility'] as String? ?? 'class',
      category:
          $enumDecodeNullable(
            _$QuestionCategoryEnumMap,
            json['category'],
            unknownValue: QuestionCategory.other,
          ) ??
          QuestionCategory.other,
      subject: json['subject'] as String? ?? '',
      status:
          $enumDecodeNullable(
            _$QuestionStatusEnumMap,
            json['status'],
            unknownValue: QuestionStatus.unknown,
          ) ??
          QuestionStatus.open,
      followerCount: (json['follower_count'] as num?)?.toInt() ?? 0,
      messageCount: (json['message_count'] as num?)?.toInt() ?? 0,
      isMine: json['is_mine'] as bool? ?? false,
      isFollowing: json['is_following'] as bool? ?? false,
      unread: json['unread'] as bool? ?? false,
      lastMessageAt: json['last_message_at'] as String?,
      createdAt: json['created_at'] as String?,
      viewerRole:
          $enumDecodeNullable(
            _$QuestionRoleEnumMap,
            json['viewer_role'],
            unknownValue: QuestionRole.other,
          ) ??
          QuestionRole.other,
      messages:
          (json['messages'] as List<dynamic>?)
              ?.map((e) => QuestionMessage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <QuestionMessage>[],
    );

Map<String, dynamic> _$HomeworkQuestionToJson(_HomeworkQuestion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'assignment': instance.assignment,
      'assignment_title': instance.assignmentTitle,
      'assignment_due_date': instance.assignmentDueDate,
      'subject_name': instance.subjectName,
      'student_name': instance.studentName,
      'student_std_id': instance.studentStdId,
      'raised_by_name': instance.raisedByName,
      'raised_by_role': instance.raisedByRole,
      'teacher_name': instance.teacherName,
      'visibility': instance.visibility,
      'category': _$QuestionCategoryEnumMap[instance.category]!,
      'subject': instance.subject,
      'status': _$QuestionStatusEnumMap[instance.status]!,
      'follower_count': instance.followerCount,
      'message_count': instance.messageCount,
      'is_mine': instance.isMine,
      'is_following': instance.isFollowing,
      'unread': instance.unread,
      'last_message_at': instance.lastMessageAt,
      'created_at': instance.createdAt,
      'viewer_role': _$QuestionRoleEnumMap[instance.viewerRole]!,
      'messages': instance.messages.map((e) => e.toJson()).toList(),
    };

const _$QuestionCategoryEnumMap = {
  QuestionCategory.unclearInstructions: 'unclear_instructions',
  QuestionCategory.tooDifficult: 'too_difficult',
  QuestionCategory.needsMoreTime: 'needs_more_time',
  QuestionCategory.resourceUnavailable: 'resource_unavailable',
  QuestionCategory.technicalIssue: 'technical_issue',
  QuestionCategory.absent: 'child_absent',
  QuestionCategory.other: 'other',
};

const _$QuestionStatusEnumMap = {
  QuestionStatus.open: 'open',
  QuestionStatus.answered: 'answered',
  QuestionStatus.resolved: 'resolved',
  QuestionStatus.closed: 'closed',
  QuestionStatus.unknown: 'unknown',
};

const _$QuestionRoleEnumMap = {
  QuestionRole.asker: 'asker',
  QuestionRole.peer: 'peer',
  QuestionRole.other: 'other',
};

_QuestionMessage _$QuestionMessageFromJson(Map<String, dynamic> json) =>
    _QuestionMessage(
      id: json['id'] as String,
      authorRole: json['author_role'] as String? ?? 'student',
      authorName: json['author_display_name'] as String? ?? '',
      body: json['body'] as String? ?? '',
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$QuestionMessageToJson(_QuestionMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'author_role': instance.authorRole,
      'author_display_name': instance.authorName,
      'body': instance.body,
      'created_at': instance.createdAt,
    };

_QuestionSummary _$QuestionSummaryFromJson(Map<String, dynamic> json) =>
    _QuestionSummary(
      open: (json['open'] as num?)?.toInt() ?? 0,
      answered: (json['answered'] as num?)?.toInt() ?? 0,
      resolved: (json['resolved'] as num?)?.toInt() ?? 0,
      closed: (json['closed'] as num?)?.toInt() ?? 0,
      unread: (json['unread'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$QuestionSummaryToJson(_QuestionSummary instance) =>
    <String, dynamic>{
      'open': instance.open,
      'answered': instance.answered,
      'resolved': instance.resolved,
      'closed': instance.closed,
      'unread': instance.unread,
    };
