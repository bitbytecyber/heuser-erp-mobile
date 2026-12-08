import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:heuser_erp_mobile/features/student/domain/profile_rules.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/profile_edit_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../records_fixtures.dart';

class _Repo extends Mock implements OverviewRepository;

void main() {
  late _Repo repo;
  final contact = contactFixture();
  final draft = draftFrom(contact);
  final saved = contact.copyWith(address: 'House 9, Street 2, G-6, Islamabad');
  ProfileEditCubit build() =>
      ProfileEditCubit(repo, userId: 1, contact: contact);
  void answer(res.Result<ProfileContact> r) =>
      when(() => repo.updateProfile(any(), userId: 1))
          .thenAnswer((_) async => r);

  setUp(() => repo = _Repo());

  blocTest<ProfileEditCubit, ProfileEditState>(
    'an edit, then a save: saving, then saved',
    setUp: () => answer(res.ok(saved)),
    build: build,
    act: (c) async {
      c.changed(ProfileField.address, saved.address);
      await c.save();
    },
    expect: () {
      final edited = {...draft, ProfileField.address: saved.address};
      return [
        ProfileEditState(draft: edited),
        ProfileEditState(draft: edited, saving: true),
        ProfileEditState(draft: edited, saved: saved),
      ];
    },
    verify: (_) {
      final body =
          verify(() => repo.updateProfile(captureAny(), userId: 1))
                  .captured
                  .single
              as Map<String, dynamic>;
      expect(
        (body['person'] as Map)['address'],
        'House 9, Street 2, G-6, Islamabad',
      );
    },
  );

  blocTest<ProfileEditCubit, ProfileEditState>(
    'checked before sending: nothing is sent; editing the field clears it',
    build: build,
    act: (c) async {
      c.changed(ProfileField.phone, '0321 45');
      await c.save();
      c.changed(ProfileField.phone, '0321 4567890');
    },
    skip: 1,
    expect: () => [
      ProfileEditState(
        draft: {...draft, ProfileField.phone: '0321 45'},
        problems: {ProfileField.phone: ProfileProblem.phoneIncomplete},
      ),
      ProfileEditState(draft: {...draft, ProfileField.phone: '0321 4567890'}),
    ],
    verify: (_) => verifyNever(() => repo.updateProfile(any(), userId: 1)),
  );

  blocTest<ProfileEditCubit, ProfileEditState>(
    "the server's field errors land on their fields",
    setUp: () => answer(
      res.fail(
        const Failure.validation(
          code: 'invalid',
          fieldErrors: {
            'person.full_name':
                'Ensure this field has no more than 255 characters.',
          },
        ),
      ),
    ),
    build: build,
    act: (c) => c.save(),
    expect: () => [
      ProfileEditState(draft: draft, saving: true),
      ProfileEditState(
        draft: draft,
        serverErrors: {
          ProfileField.fullName:
              'Ensure this field has no more than 255 characters.',
        },
      ),
    ],
  );

  blocTest<ProfileEditCubit, ProfileEditState>(
    'any other failure is shown under the form',
    setUp: () => answer(res.fail(const Failure.noConnection())),
    build: build,
    act: (c) => c.save(),
    expect: () => [
      ProfileEditState(draft: draft, saving: true),
      ProfileEditState(draft: draft, failure: const Failure.noConnection()),
    ],
  );
}
