import 'package:freezed_annotation/freezed_annotation.dart';

part 'abilities.freezed.dart';
part 'abilities.g.dart';

/// Which tab-set the app shows.
enum Portal {
  /// Applicant portal (`adm_apply.use`).
  apply,

  /// Enrolled-student portal (`dashboard.view_student`).
  student,

  /// Parent portal: a Guardian's Wards (`dashboard.view_parent`).
  parent,

  /// Teacher portal: whoever teaches a class (`dashboard.view_teacher`,
  /// `my_section.view`; portal code `teacher`).
  teacher,

  /// Staff portal: office and leadership staff (Head of Academics, Dean,
  /// ADM, gate, admissions, HR, accounts…). Opens for the `admin` portal
  /// code with at least one of [Abilities.staffCapabilities]; see
  /// [Abilities.portals].
  staff,

  /// Signed in, but no mobile portal for this account.
  none,
}

/// One role assignment.
@freezed
abstract class RoleMeta with _$RoleMeta {
  /// Creates a role.
  const factory RoleMeta({
    required String slug,
    @Default('') String name,
    @JsonKey(name: 'campus_id') int? campusId,
    @Default('') String portal,
  }) = _RoleMeta;

  /// From JSON.
  factory RoleMeta.fromJson(Map<String, dynamic> json) =>
      _$RoleMetaFromJson(json);
}

/// `GET /api/v1/me/abilities/`: the only source of permission in the app.
/// Capability keys are dotted (`adm_apply.use`, `device_token.manage`).
@freezed
abstract class Abilities with _$Abilities {
  /// Creates abilities.
  const factory Abilities({
    @Default('') String version,
    @JsonKey(name: 'is_superuser') @Default(false) bool isSuperuser,
    @Default(<RoleMeta>[]) List<RoleMeta> roles,
    @JsonKey(fromJson: _capabilityKeys, toJson: _capabilityKeysToJson)
    @Default(<String>{})
    Set<String> capabilities,
    @JsonKey(
      name: 'portals',
      fromJson: _defaultPortal,
      toJson: _defaultPortalToJson,
    )
    String? defaultPortalCode,

    /// Every portal code the account's roles open (`portals.routes`), in
    /// the server's order. Read from the same `portals` block.
    @JsonKey(
      name: 'portal_codes',
      readValue: _readPortalCodes,
      fromJson: _portalCodesOf,
    )
    @Default(<String>[])
    List<String> portalCodes,
  }) = _Abilities;
  const Abilities._();

  /// From JSON.
  factory Abilities.fromJson(Map<String, dynamic> json) =>
      _$AbilitiesFromJson(json);

  /// Empty abilities (signed out / unknown).
  static const Abilities none = Abilities();

  /// Whether the account holds a capability (superusers hold all).
  bool has(String key) => isSuperuser || capabilities.contains(key);

  /// Which portal the app opens first: an open application wins (as
  /// before), then the student portal, then the server's default, then the
  /// first portal the account holds.
  Portal get portal {
    if (has('adm_apply.use')) return Portal.apply;
    if (has('dashboard.view_student')) return Portal.student;
    final fallback = _portalOf(defaultPortalCode);
    if (fallback != null && portals.contains(fallback)) return fallback;
    return portals.firstOrNull ?? Portal.none;
  }

  /// Every portal this app can show for the account, in a stable order
  /// (Apply, Student, Parent, Teacher, Staff). More than one shows the role
  /// switcher.
  List<Portal> get portals {
    final held = {
      for (final c in [...portalCodes, ?defaultPortalCode]) ?_portalOf(c),
      if (has('adm_apply.use')) Portal.apply,
      if (has('dashboard.view_student')) Portal.student,
      if (has('dashboard.view_parent')) Portal.parent,
      if (has('dashboard.view_teacher') || has('my_section.view'))
        Portal.teacher,
    };
    return [
      for (final p in const [
        Portal.apply,
        Portal.student,
        Portal.parent,
        Portal.teacher,
        Portal.staff,
      ])
        if (held.contains(p)) p,
    ];
  }

  /// The capabilities that make an `admin`-portal account a Staff portal
  /// user: each is what some Staff screen needs (the live board, an
  /// approval, the admissions numbers, the office dashboards) and none comes
  /// with the teacher role, so a teacher who only interviews applicants or
  /// marks registers keeps the Teacher portal alone.
  static const staffCapabilities = {
    'dashboard.view_admin',
    'dean_portal.view',
    'hr_portal.view',
    'att_leave.view',
    'att_leave.decide',
    'att_leave.approve',
    'att_gate.view',
    'att_absence.view',
    'att_report.daily',
    'peer_learning.decide',
    'crp.view',
    'crp.appeal',
    'leave_request.respond',
    'adm_application.view',
    'exemption.issue',
  };

  /// Whether the Staff portal opens: an office role (the server's `admin`
  /// portal code) holding a Staff capability.
  bool get isOfficeStaff =>
      (isSuperuser ||
          portalCodes.contains('admin') ||
          defaultPortalCode == 'admin') &&
      staffCapabilities.any(has);

  Portal? _portalOf(String? code) => switch (code) {
    'apply' => Portal.apply,
    'student' => Portal.student,
    'parent' => Portal.parent,
    'teacher' => Portal.teacher,
    'admin' when isOfficeStaff => Portal.staff,
    _ => null,
  };

  /// Push registration allowed (`device_token.manage`).
  bool get canRegisterDevice => has('device_token.manage');
}

Set<String> _capabilityKeys(Object? raw) {
  if (raw is! List) return const {};
  return {
    for (final e in raw)
      if (e is Map && e['key'] is String)
        e['key'] as String
      else if (e is String)
        e,
  };
}

List<Map<String, Object?>> _capabilityKeysToJson(Set<String> keys) => [
  for (final k in keys) {'key': k},
];

String? _defaultPortal(Object? raw) =>
    raw is Map ? raw['default_portal_code'] as String? : null;

Map<String, Object?> _defaultPortalToJson(String? code) => {
  'default_portal_code': code,
};

/// `portals.routes[].portal_code` from the payload; the cached snapshot
/// stores the list under `portal_codes` itself.
Object? _readPortalCodes(Map<dynamic, dynamic> json, String key) {
  if (json[key] case final List<dynamic> codes) return codes;
  if (json['portals'] case {'routes': final List<dynamic> routes}) {
    return [
      for (final r in routes)
        if (r case {'portal_code': final String code}) code,
    ];
  }
  return null;
}

List<String> _portalCodesOf(Object? raw) => raw is List
    ? [
        for (final c in raw)
          if (c is String) c,
      ]
    : const [];
