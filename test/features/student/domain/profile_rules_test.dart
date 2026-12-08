import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/student/domain/profile_rules.dart';

import '../records_fixtures.dart';

void main() {
  final draft = draftFrom(contactFixture());

  test('the draft shows phones the local way', () {
    expect(draft[ProfileField.phone], '0321 4567890');
    expect(draft[ProfileField.emergencyContact], '0300 9876543');
    expect(draft[ProfileField.fullName], 'Zainab Bukhari');
  });

  test('the captured profile passes the web checks', () {
    expect(validateProfile(draft), isEmpty);
  });

  test('names and mobile are required; emergency contact is not', () {
    final empty = {for (final f in ProfileField.values) f: '  '};
    expect(validateProfile(empty), {
      ProfileField.firstName: ProfileProblem.required,
      ProfileField.lastName: ProfileProblem.required,
      ProfileField.fullName: ProfileProblem.required,
      ProfileField.phone: ProfileProblem.required,
    });
  });

  test('Pakistan mobiles only; a short one is incomplete', () {
    ProfileProblem? phone(String v) =>
        validateProfile({...draft, ProfileField.phone: v})[ProfileField.phone];
    expect(phone('0321 456789'), ProfileProblem.phoneIncomplete);
    expect(phone('042 35761234'), ProfileProblem.phoneInvalid);
    expect(phone('+44 7700 900123'), ProfileProblem.phoneInvalid);
    expect(phone('abc'), ProfileProblem.phoneInvalid);
    expect(phone('+92 300 1234567'), isNull);
    expect(phone('03001234567'), isNull);
  });

  test('E.164 for the server; empty emergency contact stays empty', () {
    expect(pkMobileE164('0321 4567890'), '+923214567890');
    expect(pkMobileE164('+92 321 4567890'), '+923214567890');
    expect(pkMobileE164('0213 1234567'), isNull);
    final body = profilePayload({...draft, ProfileField.emergencyContact: ''});
    expect(body, {
      'user': {'first_name': 'Zainab', 'last_name': 'Bukhari'},
      'person': {
        'full_name': 'Zainab Bukhari',
        'cell_no': '+923214567890',
        'emergency_contact': '',
        'emergency_contact_relation': 'Mother',
        'address': 'House 14, Street 7, F-8/3, Islamabad',
      },
    });
  });

  test('server field keys map back to the form', () {
    expect(ProfileField.fromServerKey('person.cell_no'), ProfileField.phone);
    expect(ProfileField.fromServerKey('last_name'), ProfileField.lastName);
    expect(ProfileField.fromServerKey('person.avatar'), isNull);
    expect(nationalDigits('+92 321'), 3);
  });
}
