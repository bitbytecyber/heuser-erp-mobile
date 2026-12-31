import 'package:flutter/foundation.dart' show immutable;

/// Where a notification's `link` points inside the app.
sealed class AppLink {
  const AppLink();

  /// Parses a web-portal link. The backend sends absolute links built from
  /// `FRONTEND_ORIGIN` (`intake/services/notify.py` `_applicant`):
  /// `https://…/apply/applications/42`, possibly with `?tab=…`. The short
  /// `/apply/42` shape and `/apply` / `/apply/applications` (the list) are
  /// accepted too. Unknown links return `null` (opened nowhere).
  static AppLink? parse(String link) {
    final trimmed = link.trim();
    if (trimmed.isEmpty) return null;
    final uri = Uri.tryParse(trimmed);
    if (uri == null) return null;
    final seg = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    // Counselling: `/student/counselling` for the student, and
    // `/dashboard/academics/counselling…` for staff.
    final counselling = seg.indexOf('counselling');
    if (counselling > 0) {
      return switch (seg[counselling - 1]) {
        'student' => const StudentCounsellingLink(),
        'academics' => StaffCounsellingLink(
          page: counselling + 1 < seg.length ? seg[counselling + 1] : '',
        ),
        _ => null,
      };
    }
    final portal = _portalLink(seg);
    if (portal != null) return portal;
    // The origin may carry a path prefix: look for the `apply` segment.
    final at = seg.indexOf('apply');
    if (at < 0) return null;
    var rest = seg.sublist(at + 1);
    if (rest.isNotEmpty && rest.first == 'applications') {
      rest = rest.sublist(1);
    }
    final id = rest.isEmpty ? null : int.tryParse(rest.first);
    if (id == null) return const ApplicationsLink();
    final tab = uri.queryParameters['tab'];
    return ApplicationLink(id, tab: tab == null || tab.isEmpty ? null : tab);
  }

  static PortalLink? _portalLink(List<String> seg) {
    if (seg.contains('apply')) return null;
    final staff = seg.indexOf('academics');
    if (staff > 0 && seg[staff - 1] == 'dashboard') {
      return PortalLink('staff', seg.sublist(staff + 1).join('/'));
    }
    final at = seg.indexWhere(const {'parent', 'student', 'teacher'}.contains);
    if (at < 0) return null;
    return PortalLink(seg[at], at + 1 < seg.length ? seg[at + 1] : '');
  }
}

/// Another web-portal page: `/parent/leave`, `/student/crp`,
/// `/dashboard/academics/attendance/leave` (portal `staff`). The portal's
/// router decides whether the app has a screen for it.
@immutable
final class PortalLink extends AppLink {
  /// Creates the link.
  const PortalLink(this.portal, this.page);

  /// `parent`, `student`, `teacher` or `staff`.
  final String portal;

  /// The path under the portal (empty for its home).
  final String page;

  @override
  bool operator ==(Object other) =>
      other is PortalLink && other.portal == portal && other.page == page;

  @override
  int get hashCode => Object.hash(portal, page);
}

/// The student's own counselling (sessions and commitments).
@immutable
final class StudentCounsellingLink extends AppLink {
  /// Creates the link.
  const StudentCounsellingLink();

  @override
  bool operator ==(Object other) => other is StudentCounsellingLink;

  @override
  int get hashCode => 1;
}

/// The staff counselling pages.
@immutable
final class StaffCounsellingLink extends AppLink {
  /// Creates the link.
  const StaffCounsellingLink({this.page = ''});

  /// `shared`, `recommendations` or empty for the students list.
  final String page;

  @override
  bool operator ==(Object other) =>
      other is StaffCounsellingLink && other.page == page;

  @override
  int get hashCode => Object.hash('counselling', page);
}

/// The applications list.
@immutable
final class ApplicationsLink extends AppLink {
  /// Creates the link.
  const ApplicationsLink();

  @override
  bool operator ==(Object other) => other is ApplicationsLink;

  @override
  int get hashCode => 0;
}

/// One application.
@immutable
final class ApplicationLink extends AppLink {
  /// Creates the link.
  const ApplicationLink(this.id, {this.tab});

  /// Application id.
  final int id;

  /// Tracker tab the web link asks for (`todo`, `docs`, `form`, `hist`).
  final String? tab;

  @override
  bool operator ==(Object other) =>
      other is ApplicationLink && other.id == id && other.tab == tab;

  @override
  int get hashCode => Object.hash(id, tab);
}
