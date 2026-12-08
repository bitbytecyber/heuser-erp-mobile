import 'package:freezed_annotation/freezed_annotation.dart';

part 'offer_lines.freezed.dart';
part 'offer_lines.g.dart';

/// A scholarship on an admissions offer waiting for approval: its name, the
/// percent (a decimal string) and why it was given.
@freezed
abstract class OfferGrant with _$OfferGrant {
  /// Creates the scholarship.
  const factory OfferGrant({
    @Default('') String name,
    @Default('0') String percent,
    @Default('') String reason,
  }) = _OfferGrant;

  /// From JSON.
  factory OfferGrant.fromJson(Map<String, dynamic> json) =>
      _$OfferGrantFromJson(json);
}

/// One fee line of an offer's calculation: the fee before scholarships
/// ([amount]), after them ([net]), and whether it is paid once
/// (`one_time`) or monthly.
@freezed
abstract class OfferFeeLine with _$OfferFeeLine {
  /// Creates the line.
  const factory OfferFeeLine({
    @Default('') String label,
    String? amount,
    String? net,
    @Default('') String recurrence,
  }) = _OfferFeeLine;

  /// From JSON.
  factory OfferFeeLine.fromJson(Map<String, dynamic> json) =>
      _$OfferFeeLineFromJson(json);
}
