/// What the app's routes need from announcements (the list, one
/// announcement, the composer and its audience picker), in one import.
/// Any portal whose staff may read or send announcements composes these.
library;

export 'data/models/announcement.dart';
export 'data/models/audience_options.dart';
export 'domain/announcement_draft.dart';
export 'domain/announcements_repository.dart';
export 'domain/audience.dart';
export 'presentation/announcement_page.dart';
export 'presentation/announcements_cubit.dart';
export 'presentation/announcements_list_page.dart';
export 'presentation/composer/audience_sheet.dart';
export 'presentation/composer/composer_cubit.dart';
export 'presentation/composer/composer_page.dart';
