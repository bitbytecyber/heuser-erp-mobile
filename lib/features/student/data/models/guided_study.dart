import 'package:freezed_annotation/freezed_annotation.dart';

part 'guided_study.freezed.dart';
part 'guided_study.g.dart';

/// `GET student-portal/guided-study/` (`GuidedStudyView`): subjects in
/// Guided Study (§42) with their stream's weekly slot, and subjects on the
/// Distinction Track (§41) with their extension work.
@freezed
abstract class GuidedStudy with _$GuidedStudy {
  /// Creates the payload.
  const factory GuidedStudy({
    @JsonKey(name: 'guided_study')
    @Default(<GuidedPlacement>[])
    List<GuidedPlacement> guided,
    @Default(<DistinctionPlacement>[]) List<DistinctionPlacement> distinction,
  }) = _GuidedStudy;
  const GuidedStudy._();

  /// From JSON.
  factory GuidedStudy.fromJson(Map<String, dynamic> json) =>
      _$GuidedStudyFromJson(json);

  /// Nothing to show.
  bool get isEmpty => guided.isEmpty && distinction.isEmpty;
}

/// A subject in Guided Study.
@freezed
abstract class GuidedPlacement with _$GuidedPlacement {
  /// Creates the placement.
  const factory GuidedPlacement({
    @Default('') String subject,
    String? since,

    /// `null` until the Academics Office assigns a class.
    GuidedStream? stream,
  }) = _GuidedPlacement;

  /// From JSON.
  factory GuidedPlacement.fromJson(Map<String, dynamic> json) =>
      _$GuidedPlacementFromJson(json);
}

/// The Guided Study class a placed student attends every week.
@freezed
abstract class GuidedStream with _$GuidedStream {
  /// Creates the stream.
  const factory GuidedStream({
    @Default('') String name,

    /// `ta` (a Teacher Associate) or `peer` (a peer tutor).
    @Default('ta') String delivery,
    String? weekday,
    String? period,
    @JsonKey(name: 'starts_at') String? startsAt,
    @JsonKey(name: 'ends_at') String? endsAt,
    String? room,
    @JsonKey(name: 'taken_by') String? takenBy,
  }) = _GuidedStream;
  const GuidedStream._();

  /// From JSON.
  factory GuidedStream.fromJson(Map<String, dynamic> json) =>
      _$GuidedStreamFromJson(json);

  /// Taught by a classmate.
  bool get byPeer => delivery == 'peer';
}

/// A subject on the Distinction Track.
@freezed
abstract class DistinctionPlacement with _$DistinctionPlacement {
  /// Creates the placement.
  const factory DistinctionPlacement({
    @Default('') String subject,
    String? since,
    @JsonKey(name: 'extension_work') @Default('') String extensionWork,
  }) = _DistinctionPlacement;

  /// From JSON.
  factory DistinctionPlacement.fromJson(Map<String, dynamic> json) =>
      _$DistinctionPlacementFromJson(json);
}
