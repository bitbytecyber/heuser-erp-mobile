import 'package:heuser_erp_mobile/core/format/format_checks.dart';
import 'package:heuser_erp_mobile/core/format/masks.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';

/// The fields of "Edit your details", as the web's profile form has them
/// (`components/account/profile-details-form.tsx`).
enum ProfileField {
  /// `user.first_name`
  firstName('user.first_name'),

  /// `user.last_name`
  lastName('user.last_name'),

  /// `person.full_name` (the display name)
  fullName('person.full_name'),

  /// `person.cell_no`
  phone('person.cell_no'),

  /// `person.emergency_contact`
  emergencyContact('person.emergency_contact'),

  /// `person.emergency_contact_relation`
  emergencyRelation('person.emergency_contact_relation'),

  /// `person.address`
  address('person.address');

  ProfileField(this.serverKey);

  /// The key of the server's field error (`FailureMapper` dots nested
  /// serializer errors).
  final String serverKey;

  /// The field a server error key names, or `null`.
  static ProfileField? fromServerKey(String key) {
    for (final f in values) {
      if (f.serverKey == key || f.serverKey.split('.').last == key) return f;
    }
    return null;
  }
}

/// What is wrong with a field, before it is sent (`profile-details-schema.ts`).
enum ProfileProblem {
  /// Required and empty.
  required,

  /// Not a Pakistan mobile number.
  phoneInvalid,

  /// A mobile number with too few digits.
  phoneIncomplete,
}

/// The form's values, as typed.
typedef ProfileDraft = Map<ProfileField, String>;

/// The draft for [c]: phones shown the local way (`0321 4567890`).
ProfileDraft draftFrom(ProfileContact c) => {
  ProfileField.firstName: c.firstName,
  ProfileField.lastName: c.lastName,
  ProfileField.fullName: c.fullName,
  ProfileField.phone: FormatChecks.showPhone(c.phone),
  ProfileField.emergencyContact: FormatChecks.showPhone(c.emergencyContact),
  ProfileField.emergencyRelation: c.emergencyRelation,
  ProfileField.address: c.address,
};

/// The web's checks: names and the mobile number are required; both phone
/// numbers must be Pakistan mobiles (`03XX XXXXXXX`).
Map<ProfileField, ProfileProblem> validateProfile(ProfileDraft d) {
  String v(ProfileField f) => (d[f] ?? '').trim();
  final out = <ProfileField, ProfileProblem>{};
  for (final f in [
    ProfileField.firstName,
    ProfileField.lastName,
    ProfileField.fullName,
    ProfileField.phone,
  ]) {
    if (v(f).isEmpty) out[f] = ProfileProblem.required;
  }
  for (final f in [ProfileField.phone, ProfileField.emergencyContact]) {
    final p = v(f);
    if (p.isEmpty) continue;
    if (pkMobileE164(p) == null) {
      final n = nationalDigits(p);
      out[f] = n > 0 && n < 10
          ? ProfileProblem.phoneIncomplete
          : ProfileProblem.phoneInvalid;
    }
  }
  return out;
}

/// Digits after the country code or the trunk `0`.
int nationalDigits(String v) {
  final d = Masks.digits(v);
  if (d.startsWith('92')) return d.length - 2;
  if (d.startsWith('0')) return d.length - 1;
  return d.length;
}

/// [v] as `+923XXXXXXXXX` when it is a Pakistan mobile number, else `null`.
String? pkMobileE164(String v) {
  try {
    final p = PhoneNumber.parse(v.trim(), callerCountry: IsoCode.PK);
    if (p.isoCode != IsoCode.PK || !p.isValid(type: PhoneNumberType.mobile)) {
      return null;
    }
    if (p.nsn.length != 10 || !p.nsn.startsWith('3')) return null;
    return '+${p.countryCode}${p.nsn}';
  } on Object catch (_) {
    return null;
  }
}

/// The `PATCH me/profile/` body for [d] (call after [validateProfile]).
Map<String, dynamic> profilePayload(ProfileDraft d) {
  String v(ProfileField f) => (d[f] ?? '').trim();
  String phone(ProfileField f) => v(f).isEmpty ? '' : pkMobileE164(v(f))!;
  return {
    'user': {
      'first_name': v(ProfileField.firstName),
      'last_name': v(ProfileField.lastName),
    },
    'person': {
      'full_name': v(ProfileField.fullName),
      'cell_no': phone(ProfileField.phone),
      'emergency_contact': phone(ProfileField.emergencyContact),
      'emergency_contact_relation': v(ProfileField.emergencyRelation),
      'address': v(ProfileField.address),
    },
  };
}
