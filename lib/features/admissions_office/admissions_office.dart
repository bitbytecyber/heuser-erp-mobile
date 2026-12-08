/// What the app's routes need from the admissions office (today, the
/// applications, one application and its quick actions), in one import.
library;

export 'data/models/office_rows.dart';
export 'data/models/staff_application.dart';
export 'domain/admissions_repository.dart';
export 'domain/admissions_rules.dart' show isoDay;
export 'presentation/admissions_office_page.dart';
export 'presentation/application_actions_cubit.dart';
export 'presentation/application_args.dart';
export 'presentation/application_page.dart';
export 'presentation/applications_cubit.dart';
export 'presentation/applications_page.dart';
