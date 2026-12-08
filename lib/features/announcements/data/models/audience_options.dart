import 'package:freezed_annotation/freezed_annotation.dart';

part 'audience_options.freezed.dart';
part 'audience_options.g.dart';

/// `POST notifications/audience-preview/`: how many people an audience
/// reaches and the first twenty of them. Writes nothing.
@freezed
abstract class AudiencePreview with _$AudiencePreview {
  /// Creates the preview.
  const factory AudiencePreview({
    @Default(0) int count,
    @JsonKey(name: 'sample_users')
    @Default(<PreviewPerson>[])
    List<PreviewPerson> sampleUsers,
  }) = _AudiencePreview;

  /// From JSON.
  factory AudiencePreview.fromJson(Map<String, dynamic> json) =>
      _$AudiencePreviewFromJson(json);
}

/// One person in a preview.
@freezed
abstract class PreviewPerson with _$PreviewPerson {
  /// Creates the person.
  const factory PreviewPerson({
    required int id,
    @JsonKey(name: 'display_name') @Default('') String displayName,
    @Default('') String role,
  }) = _PreviewPerson;

  /// From JSON.
  factory PreviewPerson.fromJson(Map<String, dynamic> json) =>
      _$PreviewPersonFromJson(json);
}

/// A role an announcement can go to (`rbac/roles/`).
@freezed
abstract class RoleOption with _$RoleOption {
  /// Creates the option.
  const factory RoleOption({required String slug, @Default('') String name}) =
      _RoleOption;

  /// From JSON.
  factory RoleOption.fromJson(Map<String, dynamic> json) =>
      _$RoleOptionFromJson(json);
}

/// A person found by name (`users/?search=`).
@freezed
abstract class PersonOption with _$PersonOption {
  /// Creates the option.
  const factory PersonOption({
    required int id,
    @Default('') String fullname,
    @Default('') String email,
  }) = _PersonOption;

  /// From JSON.
  factory PersonOption.fromJson(Map<String, dynamic> json) =>
      _$PersonOptionFromJson(json);
}
