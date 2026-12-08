import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';

// The shape python-barcode emits (the real gate barcode from the backend).
const _raw = '''
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE svg
  PUBLIC '-//W3C//DTD SVG 1.1//EN'
  'http://www.w3.org/Graphics/SVG/1.1/DTD/svg11.dtd'>
<svg version="1.1" xmlns="http://www.w3.org/2000/svg" width="40.680mm" height="17.000mm">
    <g id="barcode_group">
        <rect width="100%" height="100%" style="fill:white"/>
        <rect x="2.540mm" y="1.000mm" width="0.400mm" height="15.000mm" style="fill:black;"/>
    </g>
</svg>''';

void main() {
  test('mm units, DOCTYPE and a missing viewBox are made drawable', () {
    final out = HBarcode.normalizeSvg(_raw);
    expect(out, isNot(contains('mm"')));
    expect(out, isNot(contains('DOCTYPE')));
    expect(out, isNot(contains('<?xml')));
    expect(out, contains('viewBox="0 0 40.680 17.000"'));
    expect(out, contains('x="2.540" y="1.000" width="0.400" height="15.000"'));
    expect(out, contains('width="100%"'), reason: 'percentages are kept');
  });

  test('an SVG that already has a viewBox keeps it', () {
    const ready = '<svg viewBox="0 0 10 5" width="10" height="5"></svg>';
    expect(HBarcode.normalizeSvg(ready), ready);
  });
}
