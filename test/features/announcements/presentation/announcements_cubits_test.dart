import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/announcement.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/announcement_draft.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/audience.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/announcements_cubit.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/composer/composer_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../announcements_fixtures.dart';

void main() {
  final page = AnnouncementsPage.fromJson(announcementsData('list'));
  final one = Announcement.fromJson(announcementsData('detail'));
  late MockAnnouncementsRepository repo;
  setUp(() => repo = MockAnnouncementsRepository());

  group('AnnouncementsCubit', () {
    test('cache first, then the server; a filter reads its own list', () async {
      when(() => repo.cachedList(null, userId: 1))
          .thenAnswer((_) async => page);
      when(() => repo.fetchList(null, userId: 1))
          .thenAnswer((_) async => ok(page));
      when(() => repo.cachedList('draft', userId: 1))
          .thenAnswer((_) async => null);
      when(() => repo.fetchList('draft', userId: 1)).thenAnswer(
        (_) async => ok(page.copyWith(results: [page.results.first], count: 1)),
      );
      final c = AnnouncementsCubit(repo, userId: 1);
      await c.start();
      expect((c.state.read as ReadReady<AnnouncementsPage>).value.count, 2);
      await c.select('draft');
      expect(c.state.status, 'draft');
      expect((c.state.read as ReadReady<AnnouncementsPage>).value.count, 1);
      await c.select('draft'); // no second read
      verify(() => repo.fetchList('draft', userId: 1)).called(1);
    });

    test(
      'a failed first read fails; a failed refresh keeps the list',
      () async {
        when(() => repo.cachedList(null, userId: 1))
            .thenAnswer((_) async => null);
        when(() => repo.fetchList(null, userId: 1))
            .thenAnswer((_) async => fail(const Failure.noConnection()));
        final c = AnnouncementsCubit(repo, userId: 1);
        await c.start();
        expect(c.state.read, isA<ReadFailed<AnnouncementsPage>>());
        when(() => repo.fetchList(null, userId: 1))
            .thenAnswer((_) async => ok(page));
        await c.refresh();
        when(() => repo.fetchList(null, userId: 1))
            .thenAnswer((_) async => fail(const Failure.timeout()));
        await c.refresh();
        final r = c.state.read as ReadReady<AnnouncementsPage>;
        expect(r.value.count, 2);
        expect(r.failure, const Failure.timeout());
      },
    );

    test('more appends the next page; a failed more is kept apart', () async {
      final first = page.copyWith(next: 'n', count: 3);
      when(() => repo.cachedList(null, userId: 1))
          .thenAnswer((_) async => null);
      when(() => repo.fetchList(null, userId: 1))
          .thenAnswer((_) async => ok(first));
      when(() => repo.fetchList(null, userId: 1, offset: 2))
          .thenAnswer((_) async => fail(const Failure.server(status: 500)));
      final c = AnnouncementsCubit(repo, userId: 1);
      await c.start();
      await c.loadMore();
      expect(c.state.moreFailure, const Failure.server(status: 500));
      expect(c.state.loadingMore, isFalse);
      when(() => repo.fetchList(null, userId: 1, offset: 2)).thenAnswer(
        (_) async =>
            ok(AnnouncementsPage(count: 3, results: [one.copyWith(id: 9)])),
      );
      await c.loadMore();
      final v = (c.state.read as ReadReady<AnnouncementsPage>).value;
      expect(v.results.map((x) => x.id), [2, 1, 9]);
      expect(v.next, isNull);
      await c.loadMore(); // nothing more to read
      verify(() => repo.fetchList(null, userId: 1, offset: 2)).called(2);
    });
  });

  group('ComposerCubit', () {
    const draft = AnnouncementDraft(
      title: 'Exams',
      body: 'Bring your card.',
      audience: Audience(people: {1571: 'Bilal'}),
    );
    ComposerCubit make(AnnouncementDraft d) =>
        ComposerCubit(repo, initial: d, campusOf: () async => 1);

    setUpAll(() => registerFallbackValue(<String, dynamic>{}));

    test('a draft with problems is not sent; they show', () async {
      final c = make(const AnnouncementDraft());
      await c.send();
      await c.saveDraft();
      expect(c.state.checked, isTrue);
      verifyNever(() => repo.save(any(), id: any(named: 'id')));
    });

    test('save keeps it on the server', () async {
      when(() => repo.save(any())).thenAnswer((_) async => ok(one));
      final c = make(draft);
      await c.saveDraft();
      expect(c.state.saved, one);
      expect(c.state.draft.id, 1);
      final body = verify(() => repo.save(captureAny())).captured.single as Map;
      expect(body['campus_id'], 1);
    });

    test('a failed save keeps the draft', () async {
      when(() => repo.save(any()))
          .thenAnswer((_) async => fail(const Failure.forbidden()));
      final c = make(draft);
      await c.saveDraft();
      expect(c.state.failure, const Failure.forbidden());
      expect(c.state.busy, isNull);
      expect(c.state.saved, isNull);
    });

    test('send saves then publishes; a failed publish keeps the id so a retry changes that draft', () async {
      when(() => repo.save(any())).thenAnswer((_) async => ok(one));
      when(() => repo.save(any(), id: 1)).thenAnswer((_) async => ok(one));
      when(() => repo.publish(1))
          .thenAnswer((_) async => fail(const Failure.server(status: 500)));
      final c = make(draft);
      await c.send();
      expect(c.state.failure, const Failure.server(status: 500));
      expect(c.state.draft.id, 1);
      when(() => repo.publish(1))
          .thenAnswer((_) async => ok(one.copyWith(status: 'published')));
      await c.send();
      expect(c.state.sent!.status, 'published');
      verify(() => repo.save(any(), id: 1)).called(1);
    });

    test('a failed save before sending sends nothing', () async {
      when(() => repo.save(any()))
          .thenAnswer((_) async => fail(const Failure.noConnection()));
      final c = make(draft)..edit((d) => d.copyWith(email: true));
      expect(c.canSend, isTrue);
      await c.send();
      expect(c.state.failure, const Failure.noConnection());
      verifyNever(() => repo.publish(any()));
    });
  });
}
