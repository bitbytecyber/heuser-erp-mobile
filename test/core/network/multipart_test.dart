import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/multipart.dart';

void main() {
  test('upload options give the body 60 s', () {
    expect(uploadOptions().sendTimeout, const Duration(seconds: 60));
  });

  test('files become parts in order, with their names', () async {
    final dir = await Directory.systemTemp.createTemp('multipart');
    addTearDown(() => dir.delete(recursive: true));
    final f = File('${dir.path}/a.bin')..writeAsBytesSync([1, 2]);
    final parts = await multipartFiles([
      (path: f.path, name: 'one.jpg'),
      (path: f.path, name: 'two.pdf'),
    ]);
    expect(parts.map((p) => (p.filename, p.length)), [
      ('one.jpg', 2),
      ('two.pdf', 2),
    ]);
  });
}
