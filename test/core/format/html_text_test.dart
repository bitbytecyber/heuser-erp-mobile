import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/format/html_text.dart';

void main() {
  test('paragraphs, bold, a <br> and a link', () {
    const html =
        '<p>Hello <b>Zainab</b>,</p><p>See <a href="https://x.test/r">the '
        'page</a>.<br>Regards</p>';
    final b = htmlToBlocks(html);
    expect(b.map((x) => x.text), ['Hello Zainab,', 'See the page.\nRegards']);
    expect(b.first.runs[1], const HtmlRun('Zainab', bold: true));
    expect(
      b[1].links.single,
      const HtmlRun('the page', href: 'https://x.test/r'),
    );
  });

  test('lists keep their markers; ordered lists count', () {
    final b = htmlToBlocks(
      '<ul><li>One</li><li>Two</li></ul><ol><li>A</li><li>B</li></ol>',
    );
    expect(
      [for (final x in b) '${x.bullet} ${x.text}'],
      ['• One', '• Two', '1. A', '2. B'],
    );
  });

  test('entities decode; whitespace collapses; empty blocks drop', () {
    expect(
      decodeEntities('a &amp; b &lt;c&gt; &#39;d&#x27; &nbsp;e'),
      "a & b <c> 'd'  e",
    );
    expect(
      htmlToBlocks('<p>  x \n  y </p><p> </p><div></div>').single.text,
      'x y',
    );
  });

  test('plain text without tags splits on blank lines', () {
    expect(htmlToBlocks('First\n\nSecond').map((b) => b.text), [
      'First',
      'Second',
    ]);
    expect(htmlToPlainText('<ul><li>A</li></ul><p>B</p>'), '• A\n\nB');
  });

  test('the captured thread reads cleanly (fixture from the backend view)', () {
    final json = jsonDecode(
      File('test/fixtures/support/thread.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final reply = (json['messages'] as List).first as Map<String, dynamic>;
    final blocks = htmlToBlocks(reply['content'] as String);
    expect(blocks.first.text, 'Hello Zainab,');
    expect(blocks.where((b) => b.bullet == '•').map((b) => b.text), [
      'Physics',
      'Chemistry',
    ]);
    expect(blocks.last.links.single.href, 'https://heuser.edu.pk/results');
    expect(blocks.last.text, contains('\nRegards,\nAcademic office'));
  });
}
