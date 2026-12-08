// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_application.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StaffApplication _$StaffApplicationFromJson(Map<String, dynamic> json) =>
    _StaffApplication(
      id: (json['id'] as num).toInt(),
      reference: json['reference'] as String? ?? '',
      cycle: json['cycle'] as String? ?? '',
      round: json['round'] as String?,
      level: json['level'] as String? ?? '',
      status: json['status'] as String? ?? '',
      statusLabel: json['status_label'] as String? ?? '',
      submittedAt: json['submitted_at'] as String?,
      fullName: json['full_name'] as String? ?? '',
      schoolName: json['school_name'] as String? ?? '',
      cityName: json['city_name'] as String? ?? '',
      officerName: json['officer_name'] as String?,
      rejectionPending: json['rejection_pending'] as bool? ?? false,
      documentsCleared: json['documents_cleared'] as bool? ?? false,
      profile: json['profile'] == null
          ? const ApplicantProfile()
          : ApplicantProfile.fromJson(json['profile'] as Map<String, dynamic>),
      guardians:
          (json['guardians'] as List<dynamic>?)
              ?.map(
                (e) => ApplicantGuardian.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ApplicantGuardian>[],
      documents:
          (json['documents'] as List<dynamic>?)
              ?.map(
                (e) =>
                    ApplicationDocumentRow.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ApplicationDocumentRow>[],
      interview: json['interview'] == null
          ? null
          : ApplicationInterview.fromJson(
              json['interview'] as Map<String, dynamic>,
            ),
      offers:
          (json['offers'] as List<dynamic>?)
              ?.map((e) => StaffOffer.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StaffOffer>[],
    );

Map<String, dynamic> _$StaffApplicationToJson(_StaffApplication instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reference': instance.reference,
      'cycle': instance.cycle,
      'round': instance.round,
      'level': instance.level,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'submitted_at': instance.submittedAt,
      'full_name': instance.fullName,
      'school_name': instance.schoolName,
      'city_name': instance.cityName,
      'officer_name': instance.officerName,
      'rejection_pending': instance.rejectionPending,
      'documents_cleared': instance.documentsCleared,
      'profile': instance.profile.toJson(),
      'guardians': instance.guardians.map((e) => e.toJson()).toList(),
      'documents': instance.documents.map((e) => e.toJson()).toList(),
      'interview': instance.interview?.toJson(),
      'offers': instance.offers.map((e) => e.toJson()).toList(),
    };

_ApplicantProfile _$ApplicantProfileFromJson(Map<String, dynamic> json) =>
    _ApplicantProfile(
      email: json['email'] as String? ?? '',
      mobile: json['mobile'] as String? ?? '',
      dateOfBirth: json['date_of_birth'] as String?,
    );

Map<String, dynamic> _$ApplicantProfileToJson(_ApplicantProfile instance) =>
    <String, dynamic>{
      'email': instance.email,
      'mobile': instance.mobile,
      'date_of_birth': instance.dateOfBirth,
    };

_ApplicantGuardian _$ApplicantGuardianFromJson(Map<String, dynamic> json) =>
    _ApplicantGuardian(
      id: (json['id'] as num).toInt(),
      relation: json['relation'] as String? ?? '',
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      mobile: json['mobile'] as String? ?? '',
      email: json['email'] as String? ?? '',
    );

Map<String, dynamic> _$ApplicantGuardianToJson(_ApplicantGuardian instance) =>
    <String, dynamic>{
      'id': instance.id,
      'relation': instance.relation,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'mobile': instance.mobile,
      'email': instance.email,
    };

_ApplicationDocumentRow _$ApplicationDocumentRowFromJson(
  Map<String, dynamic> json,
) => _ApplicationDocumentRow(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String? ?? '',
  state: json['state'] as String? ?? 'missing',
  reason: json['reason'] as String? ?? '',
);

Map<String, dynamic> _$ApplicationDocumentRowToJson(
  _ApplicationDocumentRow instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'state': instance.state,
  'reason': instance.reason,
};

_ApplicationInterview _$ApplicationInterviewFromJson(
  Map<String, dynamic> json,
) => _ApplicationInterview(
  id: (json['id'] as num).toInt(),
  state: json['state'] as String? ?? 'upcoming',
  startsAt: json['starts_at'] as String?,
  interviewerName: json['interviewer_name'] as String?,
  outcome: json['outcome'] as String? ?? '',
  locked: json['locked'] as bool? ?? false,
);

Map<String, dynamic> _$ApplicationInterviewToJson(
  _ApplicationInterview instance,
) => <String, dynamic>{
  'id': instance.id,
  'state': instance.state,
  'starts_at': instance.startsAt,
  'interviewer_name': instance.interviewerName,
  'outcome': instance.outcome,
  'locked': instance.locked,
};

_StaffOffer _$StaffOfferFromJson(Map<String, dynamic> json) => _StaffOffer(
  id: (json['id'] as num).toInt(),
  version: (json['version'] as num?)?.toInt() ?? 1,
  state: json['state'] as String? ?? '',
  stateLabel: json['state_label'] as String? ?? '',
  deadline: json['deadline'] as String?,
  instalments:
      (json['instalments'] as List<dynamic>?)
          ?.map((e) => OfferInstalment.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OfferInstalment>[],
);

Map<String, dynamic> _$StaffOfferToJson(_StaffOffer instance) =>
    <String, dynamic>{
      'id': instance.id,
      'version': instance.version,
      'state': instance.state,
      'state_label': instance.stateLabel,
      'deadline': instance.deadline,
      'instalments': instance.instalments.map((e) => e.toJson()).toList(),
    };

_OfferInstalment _$OfferInstalmentFromJson(Map<String, dynamic> json) =>
    _OfferInstalment(
      id: (json['id'] as num).toInt(),
      sequence: (json['sequence'] as num?)?.toInt() ?? 1,
      amount: json['amount'] as String? ?? '',
      dueDate: json['due_date'] as String?,
      paid: json['paid'] as bool? ?? false,
      remaining: json['remaining'] as String? ?? '0',
    );

Map<String, dynamic> _$OfferInstalmentToJson(_OfferInstalment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sequence': instance.sequence,
      'amount': instance.amount,
      'due_date': instance.dueDate,
      'paid': instance.paid,
      'remaining': instance.remaining,
    };
