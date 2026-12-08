import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_extras.dart';
import 'package:heuser_erp_mobile/features/parent/domain/printed_challans.dart';
import 'package:heuser_erp_mobile/features/parent/domain/ward_repository.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/college/contact_page.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/college/crp_appeal_cubit.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/college/parent_crp_page.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/leave/absence_documents_cubit.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/leave/parent_leave_view.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/money/challans_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/leave/leave_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/results/student_pdf_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../parent_fixtures.dart';
import 'parent_harness.dart';

class _Ward extends Fake implements WardRepository {
  _Ward(this.leave);
  final Result<StudentLeave> leave;
  final appealed = <int>[];

  @override
  Future<StudentLeave?> cachedLeave({required int userId}) async => null;

  @override
  Future<Result<StudentLeave>> fetchLeave({required int userId}) async => leave;

  @override
  Future<Result<int>> appealCrp(int withdrawal, String grounds) async {
    appealed.add(withdrawal);
    return ok(6);
  }

  @override
  Future<Result<Uint8List>> printedChallanPdf(int id) async => ok(Uint8List(0));
}

class _Files extends Mock implements FilePickService;

class _Opener extends Mock implements DocumentOpener;

void main() {
  group('Leave & absences', () {
    Future<_Ward> pump(
      WidgetTester t,
      Result<StudentLeave> leave, {
      bool left = false,
      double textScale = 1,
    }) async {
      final ward = _Ward(leave);
      await pumpWardPage<void>(
        t,
        ParentLeaveView(
          ward: left ? zainLeft() : zain(),
          onAsk: (_) async => null,
        ),
        textScale: textScale,
        extra: [
          BlocProvider<LeaveBloc>(
            create: (_) =>
                LeaveBloc(ward, userId: 9)..add(const LeaveEvent.started()),
          ),
          BlocProvider<AbsenceDocumentsCubit>(
            create: (_) => AbsenceDocumentsCubit(ward, _Files()),
          ),
        ],
      );
      return ward;
    }

    testWidgets('ask, who asked, and documents for an absence (captured)', (
      t,
    ) async {
      await pump(t, ok(StudentLeave.fromJson(parentJson('leave'))));
      expect(find.text('Leave & absences'), findsWidgets);
      expect(find.text('Ask for leave'), findsOneWidget);
      expect(find.text('Asked by: A parent'), findsOneWidget);
      expect(find.text('Withdraw'), findsOneWidget);
      expect(find.text('Send documents'), findsOneWidget);
      expect(find.textContaining('Documents by'), findsOneWidget);
    });

    testWidgets('a Ward who left: no asking, no documents', (t) async {
      await pump(t, ok(StudentLeave.fromJson(parentJson('leave'))), left: true);
      expect(find.text('Zain has left the college'), findsOneWidget);
      expect(find.text('Ask for leave'), findsNothing);
      expect(find.text('Send documents'), findsNothing);
    });

    testWidgets('failure, then 200% text', (t) async {
      await pump(t, fail(offline));
      expect(find.text('Try again'), findsOneWidget);
      await pump(
        t,
        ok(StudentLeave.fromJson(parentJson('leave'))),
        textScale: 2,
      );
      expect(t.takeException(), isNull);
    });
  });

  group('Career Readiness', () {
    final withdrawn = crpFixture();
    // The captured withdrawal with its appeal taken off: still open to appeal.
    final open = withdrawn.copyWith(
      places: [
        withdrawn.places.single.copyWith(
          withdrawal: withdrawn.places.single.withdrawal!.copyWith(
            appeal: null,
          ),
        ),
      ],
    );

    Future<_Ward> pump(
      WidgetTester t,
      Result<WardCrp> read, {
      double textScale = 1,
    }) async {
      final ward = _Ward(ok(const StudentLeave()));
      await pumpWardPage<WardCrp>(
        t,
        ParentCrpPage(ward: zain(), clock: () => DateTime(2026, 12, 2)),
        read: read,
        textScale: textScale,
        extra: [
          BlocProvider<CrpAppealCubit>(create: (_) => CrpAppealCubit(ward)),
        ],
      );
      return ward;
    }

    testWidgets('a withdrawal with its appeal pending (captured)', (t) async {
      await pump(t, ok(withdrawn));
      expect(find.text('Medicine readiness · Group 1'), findsOneWidget);
      expect(find.text('Says Fridays clash with tuition.'), findsNothing);
      expect(find.text('Appeal'), findsNothing);
    });

    testWidgets('an open withdrawal can be appealed for the Ward', (t) async {
      final ward = await pump(t, ok(open));
      await t.tap(find.text('Appeal'));
      await t.pumpAndSettle();
      await t.enterText(find.byType(EditableText).first, 'Tuition has moved.');
      await t.tap(find.text('Send appeal'));
      await t.pumpAndSettle();
      expect(ward.appealed, [15]);
      expect(find.text('Appeal sent to the CRP Head.'), findsOneWidget);
      // Let the toast leave.
      await t.pump(const Duration(seconds: 6));
    });

    testWidgets('failure and 200% text', (t) async {
      await pump(t, fail(offline));
      expect(find.text("Couldn't load Career Readiness"), findsOneWidget);
      await pump(t, ok(withdrawn), textScale: 2);
      expect(t.takeException(), isNull);
    });
  });

  group('Printed challans', () {
    testWidgets('none for the Ward (captured), failure, 200%', (t) async {
      final opener = _Opener();
      Future<void> pump(Result<WardChallans> read, {double textScale = 1}) =>
          pumpWardPage<WardChallans>(
            t,
            ChallansPage(ward: zain()),
            read: read,
            textScale: textScale,
            extra: [
              BlocProvider<StudentPdfCubit>(
                create: (_) => StudentPdfCubit(
                  PrintedChallans(_Ward(ok(const StudentLeave()))),
                  opener,
                ),
              ),
            ],
          );
      await pump(ok(WardChallans.fromJson(parentJson('challans_empty'))));
      expect(find.text('No printed challans for Zain.'), findsOneWidget);
      await pump(fail(offline));
      expect(find.text("Couldn't load the challans"), findsOneWidget);
      await pump(
        ok(WardChallans.fromJson(parentJson('challans_empty'))),
        textScale: 2,
      );
      expect(t.takeException(), isNull);
    });
  });

  group('Contact the college', () {
    ContactPage page({bool helpdesk = true}) => ContactPage(
      wardName: 'Zain',
      onLeave: () {},
      onMeetings: () {},
      onFees: () {},
      onHelpdesk: helpdesk ? () {} : null,
    );

    testWidgets('the Academics Office, and where each request goes', (t) async {
      await pumpWardPage<void>(t, page());
      expect(find.text('Email the Academics Office'), findsOneWidget);
      expect(find.text('academics@heusercollege.com'), findsOneWidget);
      expect(find.text('Help with the app'), findsOneWidget);
      await pumpWardPage<void>(t, page(helpdesk: false));
      expect(find.text('Help with the app'), findsNothing);
    });

    testWidgets('200% text', (t) async {
      await pumpWardPage<void>(t, page(), textScale: 2);
      expect(t.takeException(), isNull);
    });
  });
}
