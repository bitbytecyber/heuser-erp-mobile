import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/conduct_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/results/student_pdf_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// [ConductCard] wired to the route's [StudentPdfCubit]: each probation's
/// letter opens in the system viewer, and a letter that will not open is
/// toasted with the server's words.
class ConductSection extends StatelessWidget {
  /// Creates the section.
  const ConductSection({required this.standing, this.onAppeals, super.key});

  /// The full standing.
  final AttendanceStanding standing;

  /// Opens Appeals.
  final VoidCallback? onAppeals;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocConsumer<StudentPdfCubit, StudentPdfState>(
      listenWhen: (a, b) => a.seq != b.seq && b.failure != null,
      listener: (context, s) =>
          HToast.error(context, serverText(s.failure!, t)),
      builder: (context, pdf) => ConductCard(
        standing: standing,
        onAppeals: onAppeals,
        onLetter: (p) => context.read<StudentPdfCubit>().openProbationLetter(
          p.id,
          fileName: t.student.attendance.letterFile,
        ),
        letterBusy: (p) => pdf.busy.contains(StudentPdfCubit.letterKey(p.id)),
      ),
    );
  }
}
