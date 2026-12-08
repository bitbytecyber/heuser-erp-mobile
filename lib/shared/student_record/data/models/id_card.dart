import 'package:freezed_annotation/freezed_annotation.dart';

part 'id_card.freezed.dart';
part 'id_card.g.dart';

/// `GET student-portal/id-card/`: what the digital ID card shows.
@freezed
abstract class IdCard with _$IdCard {
  /// Creates the card.
  const factory IdCard({
    @JsonKey(name: 'full_name') @Default('') String fullName,
    @JsonKey(name: 'std_id') @Default('') String stdId,
    @JsonKey(name: 'photo_url') String? photoUrl,
    @JsonKey(name: 'photo_missing') @Default(true) bool photoMissing,
    @JsonKey(name: 'class_label') @Default('') String classLabel,
    @Default('') String section,
    @Default('') String grade,
    @JsonKey(name: 'gr_no') @Default('') String grNo,
    @Default('') String barcode,
    @JsonKey(name: 'barcode_value') @Default('') String barcodeValue,
  }) = _IdCard;
  const IdCard._();

  /// From JSON.
  factory IdCard.fromJson(Map<String, dynamic> json) => _$IdCardFromJson(json);

  /// The value the barcode encodes.
  String get code => barcodeValue.isNotEmpty ? barcodeValue : barcode;
}

/// The card with its barcode SVG, cached together so the card works at the
/// gate without signal.
@freezed
abstract class IdCardBundle with _$IdCardBundle {
  /// Creates the bundle.
  const factory IdCardBundle({required IdCard card, String? barcodeSvg}) =
      _IdCardBundle;

  /// From JSON (the cache).
  factory IdCardBundle.fromJson(Map<String, dynamic> json) =>
      _$IdCardBundleFromJson(json);
}
