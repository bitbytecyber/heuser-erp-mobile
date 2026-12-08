import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

/// A short Code 128-like pattern (the real one comes from the server).
final String _svg = [
  '<svg xmlns="http://www.w3.org/2000/svg" width="40mm" height="17mm">',
  '<rect width="100%" height="100%" style="fill:white"/>',
  '<rect x="2mm" y="1mm" width="0.4mm" height="15mm" style="fill:black"/>',
  '<rect x="3mm" y="1mm" width="0.2mm" height="15mm" style="fill:black"/>',
  '<rect x="4mm" y="1mm" width="0.6mm" height="15mm" style="fill:black"/>',
  '<rect x="6mm" y="1mm" width="0.2mm" height="15mm" style="fill:black"/>',
  '<rect x="8mm" y="1mm" width="0.4mm" height="15mm" style="fill:black"/>',
  '<rect x="37mm" y="1mm" width="0.6mm" height="15mm" style="fill:black"/>',
  '</svg>',
].join();

void main() {
  for (final scale in const [1.0, 2.0]) {
    goldenPresetMatrix(
      'h_barcode',
      (_) => HBarcode(svg: _svg, value: 'HEU-5HTQKW4S'),
      textScale: scale,
    );
  }
}
