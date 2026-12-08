import 'package:freezed_annotation/freezed_annotation.dart';

part 'staff_card.freezed.dart';
part 'staff_card.g.dart';

/// `GET id-cards/me/`: what your staff card shows.
@freezed
abstract class StaffCard with _$StaffCard {
  /// Creates the card.
  const factory StaffCard({
    @JsonKey(name: 'full_name') @Default('') String fullName,
    @JsonKey(name: 'photo_url') String? photoUrl,
    @JsonKey(name: 'employee_code') @Default('') String employeeCode,
    @Default('') String designation,
    @Default('') String department,
    @Default('') String barcode,
    @JsonKey(name: 'barcode_value') @Default('') String barcodeValue,
  }) = _StaffCard;
  const StaffCard._();

  /// From JSON.
  factory StaffCard.fromJson(Map<String, dynamic> json) =>
      _$StaffCardFromJson(json);

  /// The value the barcode encodes.
  String get code => barcodeValue.isNotEmpty ? barcodeValue : barcode;
}

/// The card with its barcode SVG, cached together so it shows at the gate
/// without signal.
@freezed
abstract class StaffCardBundle with _$StaffCardBundle {
  /// Creates the bundle.
  const factory StaffCardBundle({required StaffCard card, String? barcodeSvg}) =
      _StaffCardBundle;

  /// From JSON (the cache).
  factory StaffCardBundle.fromJson(Map<String, dynamic> json) =>
      _$StaffCardBundleFromJson(json);
}
