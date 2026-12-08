// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_security.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Authenticator _$AuthenticatorFromJson(Map<String, dynamic> json) =>
    _Authenticator(
      type: json['type'] as String,
      createdAt: (json['created_at'] as num?)?.toDouble(),
      lastUsedAt: (json['last_used_at'] as num?)?.toDouble(),
      totalCodeCount: (json['total_code_count'] as num?)?.toInt(),
      unusedCodeCount: (json['unused_code_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AuthenticatorToJson(_Authenticator instance) =>
    <String, dynamic>{
      'type': instance.type,
      'created_at': instance.createdAt,
      'last_used_at': instance.lastUsedAt,
      'total_code_count': instance.totalCodeCount,
      'unused_code_count': instance.unusedCodeCount,
    };

_TotpSetup _$TotpSetupFromJson(Map<String, dynamic> json) => _TotpSetup(
  secret: json['secret'] as String,
  totpUrl: json['totp_url'] as String,
);

Map<String, dynamic> _$TotpSetupToJson(_TotpSetup instance) =>
    <String, dynamic>{'secret': instance.secret, 'totp_url': instance.totpUrl};

_RecoveryCodes _$RecoveryCodesFromJson(Map<String, dynamic> json) =>
    _RecoveryCodes(
      unusedCodes:
          (json['unused_codes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      totalCodeCount: (json['total_code_count'] as num?)?.toInt() ?? 0,
      unusedCodeCount: (json['unused_code_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$RecoveryCodesToJson(_RecoveryCodes instance) =>
    <String, dynamic>{
      'unused_codes': instance.unusedCodes,
      'total_code_count': instance.totalCodeCount,
      'unused_code_count': instance.unusedCodeCount,
    };

_SignedInSession _$SignedInSessionFromJson(Map<String, dynamic> json) =>
    _SignedInSession(
      id: (json['id'] as num).toInt(),
      isCurrent: json['is_current'] as bool? ?? false,
      ip: json['ip'] as String? ?? '',
      userAgent: json['user_agent'] as String? ?? '',
      createdAt: (json['created_at'] as num?)?.toDouble(),
      lastSeenAt: (json['last_seen_at'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$SignedInSessionToJson(_SignedInSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'is_current': instance.isCurrent,
      'ip': instance.ip,
      'user_agent': instance.userAgent,
      'created_at': instance.createdAt,
      'last_seen_at': instance.lastSeenAt,
    };

_SecurityOverview _$SecurityOverviewFromJson(Map<String, dynamic> json) =>
    _SecurityOverview(
      hasUsablePassword: json['hasUsablePassword'] as bool? ?? true,
      authenticators:
          (json['authenticators'] as List<dynamic>?)
              ?.map((e) => Authenticator.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Authenticator>[],
      sessions:
          (json['sessions'] as List<dynamic>?)
              ?.map((e) => SignedInSession.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SignedInSession>[],
    );

Map<String, dynamic> _$SecurityOverviewToJson(_SecurityOverview instance) =>
    <String, dynamic>{
      'hasUsablePassword': instance.hasUsablePassword,
      'authenticators': instance.authenticators.map((e) => e.toJson()).toList(),
      'sessions': instance.sessions.map((e) => e.toJson()).toList(),
    };
