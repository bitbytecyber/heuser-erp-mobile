// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_overview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentOverview _$StudentOverviewFromJson(Map<String, dynamic> json) =>
    _StudentOverview(
      student: OverviewStudent.fromJson(
        json['student'] as Map<String, dynamic>,
      ),
      campus: json['campus'] as String? ?? '',
      year: json['year'] as String?,
      program: json['program'] as String?,
      subjects:
          (json['subjects'] as List<dynamic>?)
              ?.map((e) => OverviewSubject.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <OverviewSubject>[],
      hold: json['hold'] as Map<String, dynamic>?,
      suspension: json['suspension'] as Map<String, dynamic>?,
      frozen: json['frozen'] as Map<String, dynamic>?,
      crpBlock: json['crp_block'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$StudentOverviewToJson(_StudentOverview instance) =>
    <String, dynamic>{
      'student': instance.student.toJson(),
      'campus': instance.campus,
      'year': instance.year,
      'program': instance.program,
      'subjects': instance.subjects.map((e) => e.toJson()).toList(),
      'hold': instance.hold,
      'suspension': instance.suspension,
      'frozen': instance.frozen,
      'crp_block': instance.crpBlock,
    };

_OverviewStudent _$OverviewStudentFromJson(Map<String, dynamic> json) =>
    _OverviewStudent(
      name: json['name'] as String? ?? '',
      stdId: json['std_id'] as String? ?? '',
    );

Map<String, dynamic> _$OverviewStudentToJson(_OverviewStudent instance) =>
    <String, dynamic>{'name': instance.name, 'std_id': instance.stdId};

_OverviewSubject _$OverviewSubjectFromJson(Map<String, dynamic> json) =>
    _OverviewSubject(
      course: (json['course'] as num).toInt(),
      name: json['name'] as String? ?? '',
      section: json['section'] as String?,
      labGroup: json['lab_group'] as String?,
    );

Map<String, dynamic> _$OverviewSubjectToJson(_OverviewSubject instance) =>
    <String, dynamic>{
      'course': instance.course,
      'name': instance.name,
      'section': instance.section,
      'lab_group': instance.labGroup,
    };

_ProfileContact _$ProfileContactFromJson(Map<String, dynamic> json) =>
    _ProfileContact(
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      address: json['address'] as String? ?? '',
      emergencyContact: json['emergencyContact'] as String? ?? '',
      emergencyRelation: json['emergencyRelation'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      fullName: json['fullName'] as String? ?? '',
    );

Map<String, dynamic> _$ProfileContactToJson(_ProfileContact instance) =>
    <String, dynamic>{
      'email': instance.email,
      'phone': instance.phone,
      'address': instance.address,
      'emergencyContact': instance.emergencyContact,
      'emergencyRelation': instance.emergencyRelation,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'fullName': instance.fullName,
    };

_OverviewBundle _$OverviewBundleFromJson(Map<String, dynamic> json) =>
    _OverviewBundle(
      overview: StudentOverview.fromJson(
        json['overview'] as Map<String, dynamic>,
      ),
      contact: json['contact'] == null
          ? null
          : ProfileContact.fromJson(json['contact'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OverviewBundleToJson(_OverviewBundle instance) =>
    <String, dynamic>{
      'overview': instance.overview.toJson(),
      'contact': instance.contact?.toJson(),
    };
