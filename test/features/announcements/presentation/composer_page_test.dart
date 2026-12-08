import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/announcement.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/audience_options.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/announcement_draft.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/audience.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/composer/audience_sheet.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/composer/composer_cubit.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/composer/composer_page.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../../teacher/presentation/teacher_harness.dart';
import '../announcements_fixtures.dart';

void main() {
  final one = Announcement.fromJson(announcementsData('detail'));
  final preview = AudiencePreview.fromJson(announcementsData('preview'));
  late MockAnnouncementsRepository repo;
  setUpAll(() => registerFallbackValue(<String, dynamic>{}));
  setUp(() {
    repo = MockAnnouncementsRepository();
    when(() => repo.preview(any())).thenAnswer((_) async => ok(preview));
  });

  /// Opens the composer over a host page; returns what it closed with.
  Future<List<Object?>> open(
    WidgetTester t, {
    AnnouncementDraft draft = const AnnouncementDraft(),
    Audience? picked,
    double textScale = 1,
    bool dark = false,
  }) async {
    final closed = <Object?>[];
    t.view
      ..physicalSize = const Size(1206, 6000)
      ..devicePixelRatio = 3;
    addTearDown(t.view.reset);
    await pumpPage(
      t,
      Builder(
        builder: (context) => GestureDetector(
          onTap: () async => closed.add(
            await Navigator.of(context).push<Object?>(
              PageRouteBuilder(
                pageBuilder: (_, _, _) => MultiBlocProvider(
                  providers: [
                    BlocProvider(
                      create: (_) => ComposerCubit(
                        repo,
                        initial: draft,
                        campusOf: () async => 1,
                      ),
                    ),
                    BlocProvider(
                      create: (_) => LookupCubit<Audience, AudiencePreview>(
                        (a) => repo.preview(a.toFilter()),
                      ),
                    ),
                  ],
                  child: ComposerPage(onPick: (_) async => picked),
                ),
              ),
            ),
          ),
          child: const SizedBox.expand(child: Text('host')),
        ),
      ),
      textScale: textScale,
      dark: dark,
    );
    await t.tap(find.text('host'));
    await t.pumpAndSettle();
    return closed;
  }

  testWidgets('write, pick who, see the count, confirm, send', (t) async {
    when(() => repo.save(any())).thenAnswer((_) async => ok(one));
    when(() => repo.publish(1))
        .thenAnswer((_) async => ok(one.copyWith(status: 'published')));
    final closed = await open(
      t,
      picked: const Audience(people: {1571: 'Bilal Zindani'}),
    );
    expect(find.text('New announcement'), findsWidgets);
    await t.enterText(find.byType(EditableText).at(0), 'Staff meeting');
    await t.enterText(find.byType(EditableText).at(1), 'Thursday at 2 pm.');
    await t.tap(find.text('Choose who it goes to'));
    await t.pumpAndSettle();
    expect(find.text('Bilal Zindani'), findsOneWidget);
    expect(find.text('Reaches 1 person'), findsOneWidget);
    await t.tap(find.text('Send'));
    await t.pumpAndSettle();
    expect(find.text('Send this announcement?'), findsOneWidget);
    expect(find.text('Bilal Zindani · Staff'), findsOneWidget);
    expect(
      find.text("Once sent it can't be taken back or edited."),
      findsOneWidget,
    );
    await t.tap(find.text('Send to 1 person'));
    await t.pumpAndSettle();
    expect(closed, [true]);
    await t.pump(const Duration(seconds: 4)); // the toast
    final body = verify(() => repo.save(captureAny())).captured.single as Map;
    expect(body['title'], 'Staff meeting');
    expect(body['body'], '<p>Thursday at 2 pm.</p>');
    expect((body['audience_filter'] as Map)['clauses'], [
      {
        'type': 'manual_users',
        'user_ids': [1571],
      },
    ]);
  });

  testWidgets('nothing written: the problems show and nothing is sent', (
    t,
  ) async {
    await open(t);
    await t.tap(find.text('Send'));
    await t.pumpAndSettle();
    expect(find.text('Give it a title.'), findsOneWidget);
    expect(find.text('Write the message.'), findsOneWidget);
    expect(find.text('Choose who it goes to.'), findsOneWidget);
    verifyNever(() => repo.save(any(), id: any(named: 'id')));
  });

  testWidgets(
    'a refused save is shown and the sheet stays; closing asks first',
    (t) async {
      when(() => repo.save(any(), id: 1))
          .thenAnswer((_) async => fail(const Failure.forbidden()));
      final closed = await open(
        t,
        draft: const AnnouncementDraft(
          id: 1,
          title: 'Winter uniform',
          body: 'From Monday.',
        ),
      );
      expect(find.text('Finish draft'), findsWidgets);
      await t.tap(find.text('Save draft'));
      await t.pumpAndSettle();
      expect(find.text('Finish draft'), findsWidgets);
      await t.pump(const Duration(seconds: 4)); // the toast
      await t.enterText(
        find.byType(EditableText).at(0),
        'Winter uniform from Monday',
      );
      await t.pumpAndSettle();
      // Back (the close button and the swipe go the same way).
      t.state<NavigatorState>(find.byType(Navigator).first).maybePop();
      await t.pumpAndSettle();
      expect(find.text('Throw away your changes?'), findsOneWidget);
      await t.tap(find.text('Throw away'));
      await t.pumpAndSettle();
      expect(closed, [false]);
    },
  );

  testWidgets('the composer at 200% text in dark', (t) async {
    await open(
      t,
      draft: const AnnouncementDraft(
        title: 'Winter uniform',
        body: 'From Monday.',
        priority: 'urgent',
        audience: Audience(people: {1571: '#1571'}, roles: {'hr': 'HR'}),
      ),
      textScale: 2,
      dark: true,
    );
    expect(
      find.text('Bilal Zindani'),
      findsOneWidget,
    ); // named from the preview
    expect(find.text('Everyone who is HR'), findsOneWidget);
    expect(find.textContaining('emergency notice'), findsOneWidget);
    expectNoOverflow(t);
  });

  testWidgets('the picker: people by name, roles; Done returns them', (
    t,
  ) async {
    final roles = ReadCubit<List<RoleOption>>(
      cached: () async => null,
      fetch: () async => ok(const [RoleOption(slug: 'hr', name: 'HR')]),
    );
    final people = LookupCubit<String, List<PersonOption>>(
      (_) async => ok(const [
        PersonOption(id: 1570, fullname: 'Asma Abbas', email: 'a@x'),
      ]),
    );
    Audience? done;
    await pumpPage(
      t,
      Builder(
        builder: (context) => GestureDetector(
          onTap: () async => done = await Navigator.of(context).push<Audience>(
            PageRouteBuilder(
              pageBuilder: (_, _, _) => MultiBlocProvider(
                providers: [
                  BlocProvider.value(value: roles..start().ignore()),
                  BlocProvider.value(value: people),
                ],
                child: const AudienceSheet(
                  initial: Audience(),
                  canFindPeople: true,
                ),
              ),
            ),
          ),
          child: const SizedBox.expand(child: Text('host')),
        ),
      ),
    );
    await t.tap(find.text('host'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(EditableText), 'asma');
    await t.pump(const Duration(milliseconds: 400));
    await t.pumpAndSettle();
    await t.tap(find.text('Asma Abbas'));
    await t.pumpAndSettle();
    await t.tap(find.text('Roles'));
    await t.pumpAndSettle();
    await t.tap(find.text('HR'));
    await t.pumpAndSettle();
    await t.tap(find.text('Done · 2 chosen'));
    await t.pumpAndSettle();
    expect(
      done,
      const Audience(people: {1570: 'Asma Abbas'}, roles: {'hr': 'HR'}),
    );
  });
}
