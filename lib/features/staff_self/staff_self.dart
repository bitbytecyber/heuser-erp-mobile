/// What the app's routes need from a member of staff's own HR area (leave,
/// payslips, gate attendance, the staff card, HR notices and meetings,
/// complaints for HR), in one import. The Teacher portal composes it into
/// Me today; the Staff portal will compose the same pages.
library;

export 'data/models/my_hr.dart';
export 'data/models/payslip.dart';
export 'data/models/staff_card.dart';
export 'data/models/staff_complaint.dart';
export 'data/models/staff_leave.dart';
export 'domain/staff_self_repository.dart';
export 'presentation/attendance/gate_month_cubit.dart';
export 'presentation/attendance/my_attendance_page.dart';
export 'presentation/complaints/complaint_form_page.dart';
export 'presentation/complaints/complaint_page.dart';
export 'presentation/complaints/complaints_page.dart';
export 'presentation/hr/hr_notices_page.dart';
export 'presentation/id_card/staff_card_page.dart';
export 'presentation/leave/leave_form_page.dart';
export 'presentation/leave/staff_leave_page.dart';
export 'presentation/payslips/payslip_page.dart';
export 'presentation/payslips/payslips_page.dart';
export 'presentation/staff_cubits.dart';
export 'presentation/staff_me_links.dart';
