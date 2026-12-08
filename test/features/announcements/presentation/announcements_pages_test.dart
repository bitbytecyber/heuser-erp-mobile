import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/announcement.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/announcement_page.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/announcements_cubit.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/announcements_list_page.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../../teacher/presentation/teacher_harness.dart';
import '../announcements_fixtures.dart';

void main() {
  final page = AnnouncementsPage.fromJson(announcementsData('list'));
  final one = Announcement.fromJson(announcementsData('detail'));
  late MockAnnouncementsRepository repo;
  setUp(() => repo = MockAnnouncementsRepository());

  Future<AnnouncementsCubit> pumpList(
    WidgetTester t, {
    required bool writer,
    List<Announcement>? opened,
    double textScale = 1,
    bool dark = false,
  }) async {
    final c = AnnouncementsCubit(repo, userId: 1);
    await pumpPage(
      t,
      BlocProvider.value(
        value: c,
        child: AnnouncementsListPage(
          onOpen: (a) async {
            opened?.add(a);
            return false;
          },
          onWrite: writer ? () async => false : null,
        ),
      ),
      textScale: textScale,
      dark: dark,
    );
    await c.start();
    await t.pumpAndSettle();
    return c;
  }

  testWidgets('the list: status, importance, who it went to; a row opens', (
    t,
  ) async {
    when(() => repo.cachedList(any(), userId: 1)).thenAnswer((_) async => null);
    when(() => repo.fetchList(any(), userId: 1))
        .thenAnswer((_) async => ok(page));
    final opened = <Announcement>[];
    await pumpList(t, writer: true, opened: opened);
    expect(find.text('Winter uniform reminder'), findsOneWidget);
    expect(find.text('Draft'), findsOneWidget);
    expect(find.text('Sent'), findsNWidgets(2)); // the chip and the pill
    expect(find.text('High · To 1 person'), findsOneWidget);
    expect(find.bySemanticsLabel('Write an announcement'), findsOneWidget);
    await t.tap(find.text('Staff meeting moved to Thursday'));
    await t.pumpAndSettle();
    expect(opened.single.id, 1);
    await t.tap(find.text('Drafts'));
    await t.pumpAndSettle();
    verify(() => repo.fetchList('draft', userId: 1)).called(1);
  });

  testWidgets('a reader has no Write; empty and failed lists say so', (
    t,
  ) async {
    when(() => repo.cachedList(any(), userId: 1)).thenAnswer((_) async => null);
    when(() => repo.fetchList(any(), userId: 1))
        .thenAnswer((_) async => ok(const AnnouncementsPage()));
    await pumpList(t, writer: false);
    expect(find.bySemanticsLabel('Write an announcement'), findsNothing);
    expect(find.text('No announcements here'), findsOneWidget);
    expect(
      find.text('Announcements sent to you show up here.'),
      findsOneWidget,
    );
    when(() => repo.fetchList(any(), userId: 1))
        .thenAnswer((_) async => fail(const Failure.forbidden()));
    await pumpList(t, writer: false);
    expect(find.text("Couldn't load announcements"), findsOneWidget);
  });

  testWidgets('the list at 200% text in dark, with more to read', (t) async {
    when(() => repo.cachedList(any(), userId: 1)).thenAnswer((_) async => null);
    when(() => repo.fetchList(any(), userId: 1))
        .thenAnswer((_) async => ok(page.copyWith(next: 'n', count: 3)));
    await pumpList(t, writer: true, textScale: 2, dark: true);
    expect(find.text('Show 1 more'), findsOneWidget);
    expectNoOverflow(t);
  });

  testWidgets('one announcement: the message, who it went to, the attachment', (
    t,
  ) async {
    await pumpRead<Announcement>(t, AnnouncementPage(listed: one), value: one);
    expect(find.text('Staff meeting moved to Thursday'), findsOneWidget);
    expect(find.textContaining('By Bilal Zindani'), findsOneWidget);
    expect(find.text('To 1 person'), findsOneWidget);
    expect(find.text('1 attachment'), findsOneWidget);
    expect(find.text('Term plan template.pdf'), findsOneWidget);
    expect(find.text('High'), findsOneWidget);
  });

  testWidgets('one announcement: a failure; 200% text', (t) async {
    await pumpRead<Announcement>(
      t,
      AnnouncementPage(listed: one),
      failure: const Failure.notFound(),
    );
    expect(find.text("Couldn't load this announcement"), findsOneWidget);
    await pumpRead<Announcement>(
      t,
      AnnouncementPage(listed: one),
      value: one.copyWith(body: '', priority: 'urgent', attachments: []),
      textScale: 2,
      dark: true,
    );
    expect(find.text('Urgent'), findsOneWidget);
    expect(find.text('No message, just the title.'), findsOneWidget);
    expectNoOverflow(t);
  });
}
