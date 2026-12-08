import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';

void main() {
  test('files open typed by their extension', () {
    expect(mimeTypeFor('challan.pdf'), 'application/pdf');
    expect(mimeTypeFor('photo-1.JPG'), 'image/jpeg');
    expect(mimeTypeFor('stills.png'), 'image/png');
    expect(mimeTypeFor('essay.docx'), contains('wordprocessingml'));
    expect(mimeTypeFor('marks.xlsx'), contains('spreadsheetml'));
    expect(mimeTypeFor('notes.txt'), 'text/plain');
    expect(mimeTypeFor('noextension'), isNull);
    expect(mimeTypeFor('code.py'), isNull);
  });
}
