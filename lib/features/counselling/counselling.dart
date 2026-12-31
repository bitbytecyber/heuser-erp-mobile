/// What the app's routes need from counselling (a counsellor's students,
/// sessions, freezes, recommendations and shared notes), in one import.
/// Any portal whose staff hold the counsellor role composes these pages.
library;

export 'data/models/counselled_student.dart';
export 'data/models/counselling_lists.dart';
export 'data/models/counselling_session.dart';
export 'domain/counselling_repository.dart';
export 'domain/session_draft.dart';
export 'presentation/counselling_me_links.dart';
export 'presentation/lists/freezes_page.dart';
export 'presentation/lists/my_sessions_page.dart';
export 'presentation/lists/recommendations_page.dart';
export 'presentation/lists/shared_notes_page.dart';
export 'presentation/sessions/commitment_form_page.dart';
export 'presentation/sessions/session_cubits.dart';
export 'presentation/sessions/session_form_page.dart';
export 'presentation/sessions/session_page.dart';
export 'presentation/sessions/share_sheet_page.dart';
export 'presentation/shared_notes_link.dart';
export 'presentation/students/freeze_form_page.dart';
export 'presentation/students/my_students_page.dart';
export 'presentation/students/recommend_form_page.dart';
export 'presentation/students/student_case_cubit.dart';
export 'presentation/students/student_counselling_page.dart';
export 'presentation/students/student_query_cubit.dart';
