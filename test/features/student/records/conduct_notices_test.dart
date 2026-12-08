import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_appeals.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/conduct_section.dart';
import 'package:heuser_erp_mobile/features/student/presentation/attendance/subject_marks.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/appeals_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/record_links.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/results/student_pdf_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../attendance_fixtures.dart';
import '../presentation/today_harness.dart' show iPhone;
import '../records_fixtures.dart';

class _Repo extends Mock implements StudentRepository;

class _Opener extends Mock implements DocumentOpener;

void main() {
  late _Repo repo;
  late _Opener opener;
  final standing = attendanceJson('standing_conduct');
  setUpAll(() => registerFallbackValue(Uint8List(0)));
  setUp(() {
    repo = _Repo();
    opener = _Opener();
  });

  Future<void> pumpConduct(
    WidgetTester tester, {
    double textScale = 1,
    VoidCallback? onAppeals,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) => StudentPdfCubit(repo, opener),
        child: SingleChildScrollView(
          padding: HSpace.page,
          child: ConductSection(
            standing: AttendanceStanding.fromJson(standing),
            onAppeals: onAppeals,
          ),
        ),
      ),
      textScale: textScale,
    );
  }

  testWidgets('a probation with conditions, exit and its letter', (
    tester,
  ) async {
    final bytes = Uint8List.fromList([37, 80, 68, 70]);
    when(() => repo.probationLetterPdf(7))
        .thenAnswer((_) async => res.ok(bytes));
    when(() => opener.open(bytes, 'probation-letter.pdf'))
        .thenAnswer((_) async => true);
    var appeals = 0;
    await pumpConduct(tester, onAppeals: () => appeals++);
    expect(find.text('Probation in Media Studies'), findsOneWidget);
    expect(find.text('In force'), findsOneWidget);
    expect(find.textContaining('6 weeks · 25 Nov – 1 Jan'), findsOneWidget);
    expect(
      find.text('Attend every Media Studies Guided Study session'),
      findsOneWidget,
    );
    expect(
      find.textContaining('95% or above in Media Studies'),
      findsOneWidget,
    );
    expect(find.text('Suspension 3–4 Nov'), findsOneWidget);
    await tester.ensureVisible(find.text('Letter'));
    await tester.tap(find.text('Letter'));
    await tester.pumpAndSettle();
    verify(() => opener.open(bytes, 'probation-letter.pdf')).called(1);
    await tester.ensureVisible(find.text('Appeals'));
    await tester.tap(find.text('Appeals'));
    expect(appeals, 1);
  });

  testWidgets('a letter that will not come: the server text', (tester) async {
    when(() => repo.probationLetterPdf(7)).thenAnswer(
      (_) async => res.fail(
        const Failure.forbidden(message: 'You are suspended and not admitted.'),
      ),
    );
    await pumpConduct(tester);
    await tester.ensureVisible(find.text('Letter'));
    await tester.tap(find.text('Letter'));
    await tester.pumpAndSettle();
    expect(find.text('You are suspended and not admitted.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('conduct lays out at 200% text', (tester) async {
    await pumpConduct(tester, textScale: 2);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a step lists its notices; one opens as sent', (tester) async {
    iPhone(tester);
    final history = subjectFixture('subject_media_notices');
    await pumpPage(
      tester,
      SingleChildScrollView(
        padding: HSpace.page,
        child: SubjectSteps(steps: history.steps),
      ),
    );
    expect(find.text('Under §8.1'), findsWidgets);
    expect(
      find.text('Email to parent (Hamza Bukhari) · sent 26 Nov'),
      findsOneWidget,
    );
    expect(find.text('Email to you · sent 26 Nov'), findsOneWidget);
    await tester.tap(find.text('Email to you · sent 26 Nov'));
    await tester.pumpAndSettle();
    expect(find.text('Attendance in Media Studies: 84.6%'), findsOneWidget);
    expect(find.textContaining('Dear Zainab Bukhari'), findsOneWidget);
  });

  testWidgets('Me: the record rows, with what can still be appealed', (
    tester,
  ) async {
    final opened = <String>[];
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            AppealsBloc(_Appeals(), repo, userId: 1)
              ..add(const AppealsEvent.started()),
        child: RecordLinks(
          onOverview: () => opened.add('overview'),
          onChanges: () => opened.add('changes'),
          onAppeals: () => opened.add('appeals'),
        ),
      ),
    );
    expect(find.text('1 to appeal'), findsOneWidget);
    await tester.tap(find.text('Overview'));
    await tester.tap(find.text('Subject changes'));
    await tester.tap(find.text('Appeals'));
    expect(opened, ['overview', 'changes', 'appeals']);
    expect(RecordLinks.toAppeal(const AppealsState.loading()), 0);
  });
}

class _Appeals extends Fake implements AppealsRepository {
  @override
  Future<StudentAppeals?> cached({required int userId}) async => null;

  @override
  Future<res.Result<StudentAppeals>> fetch({required int userId}) async =>
      res.ok(appealsFixture());
}
