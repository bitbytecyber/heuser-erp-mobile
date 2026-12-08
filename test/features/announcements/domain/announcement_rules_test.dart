import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/announcement_draft.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/audience.dart';

void main() {
  group('Audience', () {
    test('people and roles make one clause each, sorted, OR-ed', () {
      final a = const Audience()
          .togglePerson(9, 'Nine')
          .togglePerson(3, 'Three')
          .toggleRole('hr', 'HR');
      expect(a.isEmpty, isFalse);
      expect(a.toFilter(), {
        'combinator': 'OR',
        'clauses': [
          {
            'type': 'manual_users',
            'user_ids': [3, 9],
          },
          {
            'type': 'role',
            'slugs': ['hr'],
          },
        ],
      });
      expect(a.togglePerson(3, 'Three').people.keys, [9]);
      expect(a.toggleRole('hr', 'HR').roles, isEmpty);
      expect(const Audience().toFilter()['clauses'], isEmpty);
    });

    test('a saved filter reads back when the phone can edit it', () {
      expect(
        Audience.fromFilter(
          {
            'combinator': 'OR',
            'clauses': [
              {'type': 'user', 'user_id': 1571},
              {
                'type': 'manual_users',
                'user_ids': [5],
              },
              {
                'type': 'role',
                'slugs': ['hr'],
              },
            ],
          },
          names: {'5': 'Five', 'hr': 'HR'},
        ),
        const Audience(people: {1571: '#1571', 5: 'Five'}, roles: {'hr': 'HR'}),
      );
      expect(Audience.fromFilter({}), const Audience());
      expect(
        Audience.fromFilter({
          'clauses': [
            {
              'type': 'campus',
              'campus_ids': [1],
            },
          ],
        }),
        isNull,
      );
      expect(
        Audience.fromFilter({
          'clauses': ['x'],
        }),
        isNull,
      );
      expect(
        Audience.fromFilter({
          'clauses': [
            {'type': 'user'},
          ],
        }),
        isNull,
      );
    });
  });

  group('drafts', () {
    const ok = AnnouncementDraft(
      title: 'Exams',
      body: 'Line one\nline two\n\nSecond <para> & more',
      audience: Audience(people: {1: 'A'}),
    );

    test('what stops a save and a send', () {
      expect(draftProblems(ok, forSend: true), isEmpty);
      expect(draftProblems(const AnnouncementDraft(), forSend: false), {
        DraftProblem.noTitle,
      });
      expect(
        draftProblems(const AnnouncementDraft(title: 'T'), forSend: true),
        {DraftProblem.noBody, DraftProblem.noAudience},
      );
      expect(
        draftProblems(AnnouncementDraft(title: 'x' * 256), forSend: false),
        {DraftProblem.titleTooLong},
      );
    });

    test('plain text becomes escaped paragraphs and back', () {
      final html = bodyHtml(ok.body);
      expect(
        html,
        '<p>Line one<br>line two</p><p>Second &lt;para&gt; &amp; more</p>',
      );
      expect(bodyPlain(html), ok.body);
      expect(
        bodyPlain('<p>a&nbsp;b &quot;c&quot; &#39;d&#39;</p>'),
        'a b "c" \'d\'',
      );
    });

    test('the payload carries the campus, the audience and the channels', () {
      final p = draftPayload(
        ok.copyWith(email: true, priority: 'urgent'),
        campusId: 1,
      );
      expect(p['campus_id'], 1);
      expect(p['priority'], 'urgent');
      expect(p['transports_selected'], ['in_app', 'push', 'email']);
      expect(draftPayload(ok, campusId: null)['transports_selected'], [
        'in_app',
        'push',
      ]);
      expect((p['audience_filter'] as Map)['clauses'], hasLength(1));
    });

    test('the same draft is the same whatever names are shown', () {
      expect(
        sameDraft(
          ok,
          ok.copyWith(audience: const Audience(people: {1: 'Other name'})),
        ),
        isTrue,
      );
      expect(sameDraft(ok, ok.copyWith(title: 'Other')), isFalse);
      expect(sameDraft(ok, ok.copyWith(audience: const Audience())), isFalse);
    });
  });
}
