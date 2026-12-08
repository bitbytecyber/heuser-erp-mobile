import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/app/di/portal_campus_source.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_repository.dart';
import 'package:heuser_erp_mobile/features/me/domain/abilities.dart';
import 'package:heuser_erp_mobile/shared/campus/campus_source.dart';
import 'package:mocktail/mocktail.dart';

class _Auth extends Mock implements AuthRepository;

class _Teaching implements CampusSource {
  int asked = 0;
  @override
  Future<Result<int>> campus({required int userId}) async {
    asked++;
    return ok(7);
  }
}

void main() {
  late _Auth auth;
  late _Teaching teaching;
  late PortalCampusSource source;
  setUp(() {
    auth = _Auth();
    teaching = _Teaching();
    source = PortalCampusSource(auth, teaching);
  });

  test("a teacher's campus is their teaching year's", () async {
    when(() => auth.abilities).thenReturn(
      const Abilities(
        capabilities: {'dashboard.view_teacher'},
        roles: [RoleMeta(slug: 'teacher', campusId: 3)],
      ),
    );
    expect((await source.campus(userId: 1)).valueOrNull, 7);
    expect(teaching.asked, 1);
  });

  test("office staff: their role's campus, with no network", () async {
    when(() => auth.abilities).thenReturn(
      const Abilities(
        capabilities: {'att_leave.decide'},
        portalCodes: ['admin'],
        roles: [
          RoleMeta(slug: 'x'),
          RoleMeta(slug: 'head_of_academics', campusId: 3),
        ],
      ),
    );
    expect((await source.campus(userId: 1)).valueOrNull, 3);
    expect(teaching.asked, 0);
  });

  test('no role with a campus falls back to the teaching context', () async {
    when(() => auth.abilities).thenReturn(Abilities.none);
    expect((await source.campus(userId: 1)).valueOrNull, 7);
    expect(const Failure.notFound(), isA<NotFound>());
  });
}
