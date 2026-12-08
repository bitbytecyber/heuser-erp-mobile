/// A tiny reader for the sanitized HTML the backend sends (Helpdesk ticket
/// descriptions and replies): paragraphs, line breaks, lists, bold and
/// links. Anything else is reduced to its text. Not a general HTML parser.
library;

import 'package:flutter/foundation.dart' show immutable;

/// A piece of text inside a block.
@immutable
class HtmlRun {
  /// Creates a run.
  const HtmlRun(this.text, {this.bold = false, this.href});

  /// The words (entities decoded; `\n` for a `<br>`).
  final String text;

  /// Inside `<b>` / `<strong>`.
  final bool bold;

  /// Inside `<a href>`.
  final String? href;

  @override
  bool operator ==(Object other) =>
      other is HtmlRun &&
      other.text == text &&
      other.bold == bold &&
      other.href == href;

  @override
  int get hashCode => Object.hash(text, bold, href);

  @override
  String toString() => 'HtmlRun($text, bold: $bold, href: $href)';
}

/// A paragraph, or a list item ([bullet] `•`, or `1.` in an ordered list).
class HtmlBlock {
  /// Creates a block.
  const HtmlBlock(this.runs, {this.bullet});

  /// The text of the block.
  final List<HtmlRun> runs;

  /// The list marker, for a list item.
  final String? bullet;

  /// The block as plain text.
  String get text => runs.map((r) => r.text).join();

  /// The links in the block, in order.
  List<HtmlRun> get links => [
    for (final r in runs)
      if (r.href != null) r,
  ];
}

final _tag = RegExp(r'<\s*(/?)\s*([a-zA-Z][a-zA-Z0-9]*)([^>]*)>');
final _href = RegExp(r'''href\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s>]+))''');
const _blockTags = {
  'p', 'div', 'ul', 'ol', 'li', 'blockquote', 'pre', 'table', 'tr', //
  'h1', 'h2', 'h3', 'h4', 'h5', 'h6',
};

/// Decodes the common named entities and numeric references.
String decodeEntities(String s) => s
    .replaceAllMapped(RegExp('&#(x?)([0-9a-fA-F]+);'), (m) {
      final code = int.tryParse(m[2]!, radix: m[1]!.isEmpty ? 10 : 16);
      return code == null ? m[0]! : String.fromCharCode(code);
    })
    .replaceAll('&nbsp;', ' ')
    .replaceAll('&lt;', '<')
    .replaceAll('&gt;', '>')
    .replaceAll('&quot;', '"')
    .replaceAll('&#39;', "'")
    .replaceAll('&apos;', "'")
    .replaceAll('&amp;', '&');

/// [html] as blocks. Whitespace collapses as a browser would; empty blocks
/// are dropped. Text with no tags at all becomes one block per line group.
List<HtmlBlock> htmlToBlocks(String html) {
  final blocks = <HtmlBlock>[];
  var runs = <HtmlRun>[];
  String? bullet;
  var bold = 0;
  String? href;
  final lists = <int?>[]; // null = <ul>, n = next number of an <ol>

  void flush() {
    final trimmed = _trimRuns(runs);
    if (trimmed.isNotEmpty) blocks.add(HtmlBlock(trimmed, bullet: bullet));
    runs = <HtmlRun>[];
    bullet = null;
  }

  void text(String raw) {
    final t = decodeEntities(raw.replaceAll(RegExp(r'\s+'), ' '));
    if (t.isEmpty) return;
    runs.add(HtmlRun(t, bold: bold > 0, href: href));
  }

  var at = 0;
  for (final m in _tag.allMatches(html)) {
    text(html.substring(at, m.start));
    at = m.end;
    final closing = m[1]!.isNotEmpty;
    final name = m[2]!.toLowerCase();
    if (name == 'br') {
      runs.add(HtmlRun('\n', bold: bold > 0, href: href));
    } else if (name == 'b' || name == 'strong') {
      bold += closing ? (bold > 0 ? -1 : 0) : 1;
    } else if (name == 'a') {
      if (closing) {
        href = null;
      } else {
        final h = _href.firstMatch(m[3]!);
        href = h == null ? null : decodeEntities(h[1] ?? h[2] ?? h[3] ?? '');
      }
    } else if (_blockTags.contains(name)) {
      flush();
      if (name == 'ul' || name == 'ol') {
        if (closing) {
          if (lists.isNotEmpty) lists.removeLast();
        } else {
          lists.add(name == 'ol' ? 1 : null);
        }
      } else if (name == 'li' && !closing) {
        final n = lists.isEmpty ? null : lists.last;
        bullet = n == null ? '•' : '$n.';
        if (n != null) lists[lists.length - 1] = n + 1;
      }
    }
  }
  text(html.substring(at));
  flush();
  if (blocks.length == 1 && !html.contains('<')) {
    return [
      for (final p in html.split(RegExp(r'\n\s*\n')))
        if (p.trim().isNotEmpty) HtmlBlock([HtmlRun(decodeEntities(p.trim()))]),
    ];
  }
  return blocks;
}

/// [html] as plain text: blocks separated by a blank line, list items
/// marked.
String htmlToPlainText(String html) =>
    htmlToBlocks(html)
        .map((b) => b.bullet == null ? b.text : '${b.bullet} ${b.text}')
        .join('\n\n');

/// Drops leading/trailing spaces of a block and the space after a `<br>`.
List<HtmlRun> _trimRuns(List<HtmlRun> runs) {
  final out = <HtmlRun>[];
  for (final r in runs) {
    var t = r.text;
    final prev = out.isEmpty ? null : out.last.text;
    if (prev == null || prev.endsWith('\n') || prev.endsWith(' ')) {
      t = t.replaceFirst(RegExp('^ +'), '');
    }
    if (t.isEmpty) continue;
    out.add(HtmlRun(t, bold: r.bold, href: r.href));
  }
  while (out.isNotEmpty) {
    final last = out.last;
    final t = last.text.replaceFirst(RegExp(r'[ \n]+$'), '');
    if (t.isEmpty) {
      out.removeLast();
      continue;
    }
    out[out.length - 1] = HtmlRun(t, bold: last.bold, href: last.href);
    break;
  }
  return out;
}
