import 'package:freezed_annotation/freezed_annotation.dart';

part 'audience.freezed.dart';

/// Who an announcement goes to, as the composer builds it: named people
/// (by user id, with the name shown) and roles (by slug, with the role's
/// name). Either kind adds people (`OR`), as the web's picker does.
@freezed
abstract class Audience with _$Audience {
  /// Creates an audience.
  const factory Audience({
    @Default(<int, String>{}) Map<int, String> people,
    @Default(<String, String>{}) Map<String, String> roles,
  }) = _Audience;
  const Audience._();

  /// Nobody picked yet.
  bool get isEmpty => people.isEmpty && roles.isEmpty;

  /// The server's `audience_filter`: one `manual_users` clause for the
  /// people and one `role` clause for the roles.
  Map<String, dynamic> toFilter() => {
    'combinator': 'OR',
    'clauses': [
      if (people.isNotEmpty)
        {
          'type': 'manual_users',
          'user_ids': [...people.keys]..sort(),
        },
      if (roles.isNotEmpty)
        {
          'type': 'role',
          'slugs': [...roles.keys]..sort(),
        },
    ],
  };

  /// Adds or removes a person.
  Audience togglePerson(int id, String name) => copyWith(
    people: people.containsKey(id)
        ? ({...people}..remove(id))
        : {...people, id: name},
  );

  /// Adds or removes a role.
  Audience toggleRole(String slug, String name) => copyWith(
    roles: roles.containsKey(slug)
        ? ({...roles}..remove(slug))
        : {...roles, slug: name},
  );

  /// Reads back a saved `audience_filter`: the kinds the phone composes
  /// (`user`, `manual_users`, `role`); [names] are the people's and roles'
  /// names where known (the id or slug otherwise). Any other clause (a
  /// campus, a class, a department) makes it `null`: that audience is
  /// edited on the web.
  static Audience? fromFilter(
    Map<String, dynamic> filter, {
    Map<String, String> names = const {},
  }) {
    final clauses = filter['clauses'];
    if (clauses is! List) return const Audience();
    var a = const Audience();
    for (final c in clauses) {
      if (c is! Map) return null;
      switch (c['type']) {
        case 'user':
          final id = c['user_id'];
          if (id is! int) return null;
          a = a.copyWith(people: {...a.people, id: names['$id'] ?? '#$id'});
        case 'manual_users':
          for (final id
              in (c['user_ids'] as List? ?? const []).whereType<int>()) {
            a = a.copyWith(people: {...a.people, id: names['$id'] ?? '#$id'});
          }
        case 'role':
          for (final s
              in (c['slugs'] as List? ?? const []).whereType<String>()) {
            a = a.copyWith(roles: {...a.roles, s: names[s] ?? s});
          }
        default:
          return null;
      }
    }
    return a;
  }
}
