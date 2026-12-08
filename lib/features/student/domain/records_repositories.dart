import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_appeals.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:heuser_erp_mobile/features/student/data/models/subject_changes.dart';
import 'package:heuser_erp_mobile/features/student/domain/change_draft.dart';

/// The student's overview and profile contact details, cache first. Readable
/// under every Restriction.
abstract class OverviewRepository {
  /// The cached overview, or `null`.
  Future<OverviewBundle?> cached({required int userId});

  /// Fetches the overview (and, alongside, the profile contact details); a
  /// success is cached. A failed profile read leaves [OverviewBundle.contact]
  /// as last cached.
  Future<Result<OverviewBundle>> fetch({required int userId});

  /// Saves the student's own details (`PATCH me/profile/`, [body] from
  /// `profilePayload`); a success replaces the cached contact.
  Future<Result<ProfileContact>> updateProfile(
    Map<String, dynamic> body, {
    required int userId,
  });
}

/// Appeals under §49.2, cache first.
abstract class AppealsRepository {
  /// The cached page, or `null`.
  Future<StudentAppeals?> cached({required int userId});

  /// Fetches the page; a success is cached.
  Future<Result<StudentAppeals>> fetch({required int userId});

  /// Files an appeal in writing against [kind] [id].
  Future<Result<AppealRow>> file({
    required String kind,
    required int id,
    required String grounds,
  });
}

/// Subject and teacher change requests (SOP Part B), cache first.
abstract class SubjectChangeRepository {
  /// The cached page, or `null`.
  Future<SubjectChanges?> cached({required int userId});

  /// Fetches the page; a success is cached.
  Future<Result<SubjectChanges>> fetch({required int userId});

  /// Files a request.
  Future<Result<ChangeRequestRow>> submit(ChangeDraft draft);

  /// Withdraws a request still in progress.
  Future<Result<ChangeRequestRow>> withdraw(int id);

  /// Appeals a refusal to the Dean.
  Future<Result<ChangeRequestRow>> appeal(int id, String text);
}
