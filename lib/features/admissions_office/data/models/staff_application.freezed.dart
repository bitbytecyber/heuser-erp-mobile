// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_application.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StaffApplication {

 int get id; String get reference; String get cycle; String? get round; String get level; String get status;@JsonKey(name: 'status_label') String get statusLabel;@JsonKey(name: 'submitted_at') String? get submittedAt;@JsonKey(name: 'full_name') String get fullName;@JsonKey(name: 'school_name') String get schoolName;@JsonKey(name: 'city_name') String get cityName;@JsonKey(name: 'officer_name') String? get officerName;@JsonKey(name: 'rejection_pending') bool get rejectionPending;@JsonKey(name: 'documents_cleared') bool get documentsCleared; ApplicantProfile get profile; List<ApplicantGuardian> get guardians; List<ApplicationDocumentRow> get documents; ApplicationInterview? get interview; List<StaffOffer> get offers;
/// Create a copy of StaffApplication
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffApplicationCopyWith<StaffApplication> get copyWith => _$StaffApplicationCopyWithImpl<StaffApplication>(this as StaffApplication, _$identity);

  /// Serializes this StaffApplication to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffApplication;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffApplication&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.cycle, _this.cycle) || other.cycle == _this.cycle)&&(identical(other.round, _this.round) || other.round == _this.round)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.schoolName, _this.schoolName) || other.schoolName == _this.schoolName)&&(identical(other.cityName, _this.cityName) || other.cityName == _this.cityName)&&(identical(other.officerName, _this.officerName) || other.officerName == _this.officerName)&&(identical(other.rejectionPending, _this.rejectionPending) || other.rejectionPending == _this.rejectionPending)&&(identical(other.documentsCleared, _this.documentsCleared) || other.documentsCleared == _this.documentsCleared)&&(identical(other.profile, _this.profile) || other.profile == _this.profile)&&const DeepCollectionEquality().equals(other.guardians, _this.guardians)&&const DeepCollectionEquality().equals(other.documents, _this.documents)&&(identical(other.interview, _this.interview) || other.interview == _this.interview)&&const DeepCollectionEquality().equals(other.offers, _this.offers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffApplication;
  return Object.hashAll([runtimeType,_this.id,_this.reference,_this.cycle,_this.round,_this.level,_this.status,_this.statusLabel,_this.submittedAt,_this.fullName,_this.schoolName,_this.cityName,_this.officerName,_this.rejectionPending,_this.documentsCleared,_this.profile,const DeepCollectionEquality().hash(_this.guardians),const DeepCollectionEquality().hash(_this.documents),_this.interview,const DeepCollectionEquality().hash(_this.offers)]);
}

@override
String toString() {
  final _this = this as StaffApplication;
  return 'StaffApplication(id: ${_this.id}, reference: ${_this.reference}, cycle: ${_this.cycle}, round: ${_this.round}, level: ${_this.level}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, submittedAt: ${_this.submittedAt}, fullName: ${_this.fullName}, schoolName: ${_this.schoolName}, cityName: ${_this.cityName}, officerName: ${_this.officerName}, rejectionPending: ${_this.rejectionPending}, documentsCleared: ${_this.documentsCleared}, profile: ${_this.profile}, guardians: ${_this.guardians}, documents: ${_this.documents}, interview: ${_this.interview}, offers: ${_this.offers})';
}


}

/// @nodoc
abstract mixin class $StaffApplicationCopyWith<$Res>  {
  factory $StaffApplicationCopyWith(StaffApplication value, $Res Function(StaffApplication) _then) = _$StaffApplicationCopyWithImpl;
@useResult
$Res call({
 int id, String reference, String cycle, String? round, String level, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'submitted_at') String? submittedAt,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'school_name') String schoolName,@JsonKey(name: 'city_name') String cityName,@JsonKey(name: 'officer_name') String? officerName,@JsonKey(name: 'rejection_pending') bool rejectionPending,@JsonKey(name: 'documents_cleared') bool documentsCleared, ApplicantProfile profile, List<ApplicantGuardian> guardians, List<ApplicationDocumentRow> documents, ApplicationInterview? interview, List<StaffOffer> offers
});


$ApplicantProfileCopyWith<$Res> get profile;$ApplicationInterviewCopyWith<$Res>? get interview;

}
/// @nodoc
class _$StaffApplicationCopyWithImpl<$Res>
    implements $StaffApplicationCopyWith<$Res> {
  _$StaffApplicationCopyWithImpl(this._self, this._then);

  final StaffApplication _self;
  final $Res Function(StaffApplication) _then;

/// Create a copy of StaffApplication
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? reference = null,Object? cycle = null,Object? round = freezed,Object? level = null,Object? status = null,Object? statusLabel = null,Object? submittedAt = freezed,Object? fullName = null,Object? schoolName = null,Object? cityName = null,Object? officerName = freezed,Object? rejectionPending = null,Object? documentsCleared = null,Object? profile = null,Object? guardians = null,Object? documents = null,Object? interview = freezed,Object? offers = null,}) {
  return _then(StaffApplication(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as String,round: freezed == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as String?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,schoolName: null == schoolName ? _self.schoolName : schoolName // ignore: cast_nullable_to_non_nullable
as String,cityName: null == cityName ? _self.cityName : cityName // ignore: cast_nullable_to_non_nullable
as String,officerName: freezed == officerName ? _self.officerName : officerName // ignore: cast_nullable_to_non_nullable
as String?,rejectionPending: null == rejectionPending ? _self.rejectionPending : rejectionPending // ignore: cast_nullable_to_non_nullable
as bool,documentsCleared: null == documentsCleared ? _self.documentsCleared : documentsCleared // ignore: cast_nullable_to_non_nullable
as bool,profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as ApplicantProfile,guardians: null == guardians ? _self.guardians : guardians // ignore: cast_nullable_to_non_nullable
as List<ApplicantGuardian>,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<ApplicationDocumentRow>,interview: freezed == interview ? _self.interview : interview // ignore: cast_nullable_to_non_nullable
as ApplicationInterview?,offers: null == offers ? _self.offers : offers // ignore: cast_nullable_to_non_nullable
as List<StaffOffer>,
  ));
}
/// Create a copy of StaffApplication
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApplicantProfileCopyWith<$Res> get profile {
  
  return $ApplicantProfileCopyWith<$Res>(_self.profile, (value) {
    return _then(_self.copyWith(profile: value));
  });
}/// Create a copy of StaffApplication
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApplicationInterviewCopyWith<$Res>? get interview {
    if (_self.interview == null) {
    return null;
  }

  return $ApplicationInterviewCopyWith<$Res>(_self.interview!, (value) {
    return _then(_self.copyWith(interview: value));
  });
}
}


/// Adds pattern-matching-related methods to [StaffApplication].
extension StaffApplicationPatterns on StaffApplication {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffApplication value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffApplication() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffApplication value)  $default,){
final _that = this;
switch (_that) {
case _StaffApplication():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffApplication value)?  $default,){
final _that = this;
switch (_that) {
case _StaffApplication() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String reference,  String cycle,  String? round,  String level,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'submitted_at')  String? submittedAt, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'school_name')  String schoolName, @JsonKey(name: 'city_name')  String cityName, @JsonKey(name: 'officer_name')  String? officerName, @JsonKey(name: 'rejection_pending')  bool rejectionPending, @JsonKey(name: 'documents_cleared')  bool documentsCleared,  ApplicantProfile profile,  List<ApplicantGuardian> guardians,  List<ApplicationDocumentRow> documents,  ApplicationInterview? interview,  List<StaffOffer> offers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffApplication() when $default != null:
return $default(_that.id,_that.reference,_that.cycle,_that.round,_that.level,_that.status,_that.statusLabel,_that.submittedAt,_that.fullName,_that.schoolName,_that.cityName,_that.officerName,_that.rejectionPending,_that.documentsCleared,_that.profile,_that.guardians,_that.documents,_that.interview,_that.offers);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String reference,  String cycle,  String? round,  String level,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'submitted_at')  String? submittedAt, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'school_name')  String schoolName, @JsonKey(name: 'city_name')  String cityName, @JsonKey(name: 'officer_name')  String? officerName, @JsonKey(name: 'rejection_pending')  bool rejectionPending, @JsonKey(name: 'documents_cleared')  bool documentsCleared,  ApplicantProfile profile,  List<ApplicantGuardian> guardians,  List<ApplicationDocumentRow> documents,  ApplicationInterview? interview,  List<StaffOffer> offers)  $default,) {final _that = this;
switch (_that) {
case _StaffApplication():
return $default(_that.id,_that.reference,_that.cycle,_that.round,_that.level,_that.status,_that.statusLabel,_that.submittedAt,_that.fullName,_that.schoolName,_that.cityName,_that.officerName,_that.rejectionPending,_that.documentsCleared,_that.profile,_that.guardians,_that.documents,_that.interview,_that.offers);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String reference,  String cycle,  String? round,  String level,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'submitted_at')  String? submittedAt, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'school_name')  String schoolName, @JsonKey(name: 'city_name')  String cityName, @JsonKey(name: 'officer_name')  String? officerName, @JsonKey(name: 'rejection_pending')  bool rejectionPending, @JsonKey(name: 'documents_cleared')  bool documentsCleared,  ApplicantProfile profile,  List<ApplicantGuardian> guardians,  List<ApplicationDocumentRow> documents,  ApplicationInterview? interview,  List<StaffOffer> offers)?  $default,) {final _that = this;
switch (_that) {
case _StaffApplication() when $default != null:
return $default(_that.id,_that.reference,_that.cycle,_that.round,_that.level,_that.status,_that.statusLabel,_that.submittedAt,_that.fullName,_that.schoolName,_that.cityName,_that.officerName,_that.rejectionPending,_that.documentsCleared,_that.profile,_that.guardians,_that.documents,_that.interview,_that.offers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffApplication implements StaffApplication {
  const _StaffApplication({required this.id, this.reference = '', this.cycle = '', this.round, this.level = '', this.status = '', @JsonKey(name: 'status_label') this.statusLabel = '', @JsonKey(name: 'submitted_at') this.submittedAt, @JsonKey(name: 'full_name') this.fullName = '', @JsonKey(name: 'school_name') this.schoolName = '', @JsonKey(name: 'city_name') this.cityName = '', @JsonKey(name: 'officer_name') this.officerName, @JsonKey(name: 'rejection_pending') this.rejectionPending = false, @JsonKey(name: 'documents_cleared') this.documentsCleared = false, this.profile = const ApplicantProfile(),  List<ApplicantGuardian> guardians = const <ApplicantGuardian>[],  List<ApplicationDocumentRow> documents = const <ApplicationDocumentRow>[], this.interview,  List<StaffOffer> offers = const <StaffOffer>[]}): _guardians = guardians,_documents = documents,_offers = offers;
  factory _StaffApplication.fromJson(Map<String, dynamic> json) => _$StaffApplicationFromJson(json);

@override final  int id;
@override@JsonKey() final  String reference;
@override@JsonKey() final  String cycle;
@override final  String? round;
@override@JsonKey() final  String level;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey(name: 'submitted_at') final  String? submittedAt;
@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey(name: 'school_name') final  String schoolName;
@override@JsonKey(name: 'city_name') final  String cityName;
@override@JsonKey(name: 'officer_name') final  String? officerName;
@override@JsonKey(name: 'rejection_pending') final  bool rejectionPending;
@override@JsonKey(name: 'documents_cleared') final  bool documentsCleared;
@override@JsonKey() final  ApplicantProfile profile;
 final  List<ApplicantGuardian> _guardians;
@override@JsonKey() List<ApplicantGuardian> get guardians {
  if (_guardians is EqualUnmodifiableListView) return _guardians;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_guardians);
}

 final  List<ApplicationDocumentRow> _documents;
@override@JsonKey() List<ApplicationDocumentRow> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}

@override final  ApplicationInterview? interview;
 final  List<StaffOffer> _offers;
@override@JsonKey() List<StaffOffer> get offers {
  if (_offers is EqualUnmodifiableListView) return _offers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_offers);
}


/// Create a copy of StaffApplication
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffApplicationCopyWith<_StaffApplication> get copyWith => __$StaffApplicationCopyWithImpl<_StaffApplication>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffApplicationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffApplication&&(identical(other.id, id) || other.id == id)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.round, round) || other.round == round)&&(identical(other.level, level) || other.level == level)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.schoolName, schoolName) || other.schoolName == schoolName)&&(identical(other.cityName, cityName) || other.cityName == cityName)&&(identical(other.officerName, officerName) || other.officerName == officerName)&&(identical(other.rejectionPending, rejectionPending) || other.rejectionPending == rejectionPending)&&(identical(other.documentsCleared, documentsCleared) || other.documentsCleared == documentsCleared)&&(identical(other.profile, profile) || other.profile == profile)&&const DeepCollectionEquality().equals(other.guardians, _guardians)&&const DeepCollectionEquality().equals(other.documents, _documents)&&(identical(other.interview, interview) || other.interview == interview)&&const DeepCollectionEquality().equals(other.offers, _offers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,reference,cycle,round,level,status,statusLabel,submittedAt,fullName,schoolName,cityName,officerName,rejectionPending,documentsCleared,profile,const DeepCollectionEquality().hash(_guardians),const DeepCollectionEquality().hash(_documents),interview,const DeepCollectionEquality().hash(_offers)]);
}

@override
String toString() {
    return 'StaffApplication(id: $id, reference: $reference, cycle: $cycle, round: $round, level: $level, status: $status, statusLabel: $statusLabel, submittedAt: $submittedAt, fullName: $fullName, schoolName: $schoolName, cityName: $cityName, officerName: $officerName, rejectionPending: $rejectionPending, documentsCleared: $documentsCleared, profile: $profile, guardians: $guardians, documents: $documents, interview: $interview, offers: $offers)';
}


}

/// @nodoc
abstract mixin class _$StaffApplicationCopyWith<$Res> implements $StaffApplicationCopyWith<$Res> {
  factory _$StaffApplicationCopyWith(_StaffApplication value, $Res Function(_StaffApplication) _then) = __$StaffApplicationCopyWithImpl;
@override @useResult
$Res call({
 int id, String reference, String cycle, String? round, String level, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'submitted_at') String? submittedAt,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'school_name') String schoolName,@JsonKey(name: 'city_name') String cityName,@JsonKey(name: 'officer_name') String? officerName,@JsonKey(name: 'rejection_pending') bool rejectionPending,@JsonKey(name: 'documents_cleared') bool documentsCleared, ApplicantProfile profile, List<ApplicantGuardian> guardians, List<ApplicationDocumentRow> documents, ApplicationInterview? interview, List<StaffOffer> offers
});


@override $ApplicantProfileCopyWith<$Res> get profile;@override $ApplicationInterviewCopyWith<$Res>? get interview;

}
/// @nodoc
class __$StaffApplicationCopyWithImpl<$Res>
    implements _$StaffApplicationCopyWith<$Res> {
  __$StaffApplicationCopyWithImpl(this._self, this._then);

  final _StaffApplication _self;
  final $Res Function(_StaffApplication) _then;

/// Create a copy of StaffApplication
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reference = null,Object? cycle = null,Object? round = freezed,Object? level = null,Object? status = null,Object? statusLabel = null,Object? submittedAt = freezed,Object? fullName = null,Object? schoolName = null,Object? cityName = null,Object? officerName = freezed,Object? rejectionPending = null,Object? documentsCleared = null,Object? profile = null,Object? guardians = null,Object? documents = null,Object? interview = freezed,Object? offers = null,}) {
  return _then(_StaffApplication(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,cycle: null == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as String,round: freezed == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as String?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,schoolName: null == schoolName ? _self.schoolName : schoolName // ignore: cast_nullable_to_non_nullable
as String,cityName: null == cityName ? _self.cityName : cityName // ignore: cast_nullable_to_non_nullable
as String,officerName: freezed == officerName ? _self.officerName : officerName // ignore: cast_nullable_to_non_nullable
as String?,rejectionPending: null == rejectionPending ? _self.rejectionPending : rejectionPending // ignore: cast_nullable_to_non_nullable
as bool,documentsCleared: null == documentsCleared ? _self.documentsCleared : documentsCleared // ignore: cast_nullable_to_non_nullable
as bool,profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as ApplicantProfile,guardians: null == guardians ? _self._guardians : guardians // ignore: cast_nullable_to_non_nullable
as List<ApplicantGuardian>,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<ApplicationDocumentRow>,interview: freezed == interview ? _self.interview : interview // ignore: cast_nullable_to_non_nullable
as ApplicationInterview?,offers: null == offers ? _self._offers : offers // ignore: cast_nullable_to_non_nullable
as List<StaffOffer>,
  ));
}

/// Create a copy of StaffApplication
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApplicantProfileCopyWith<$Res> get profile {
  
  return $ApplicantProfileCopyWith<$Res>(_self.profile, (value) {
    return _then(_self.copyWith(profile: value));
  });
}/// Create a copy of StaffApplication
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApplicationInterviewCopyWith<$Res>? get interview {
    if (_self.interview == null) {
    return null;
  }

  return $ApplicationInterviewCopyWith<$Res>(_self.interview!, (value) {
    return _then(_self.copyWith(interview: value));
  });
}
}


/// @nodoc
mixin _$ApplicantProfile {

 String get email; String get mobile;@JsonKey(name: 'date_of_birth') String? get dateOfBirth;
/// Create a copy of ApplicantProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicantProfileCopyWith<ApplicantProfile> get copyWith => _$ApplicantProfileCopyWithImpl<ApplicantProfile>(this as ApplicantProfile, _$identity);

  /// Serializes this ApplicantProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApplicantProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicantProfile&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.mobile, _this.mobile) || other.mobile == _this.mobile)&&(identical(other.dateOfBirth, _this.dateOfBirth) || other.dateOfBirth == _this.dateOfBirth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApplicantProfile;
  return Object.hash(runtimeType,_this.email,_this.mobile,_this.dateOfBirth);
}

@override
String toString() {
  final _this = this as ApplicantProfile;
  return 'ApplicantProfile(email: ${_this.email}, mobile: ${_this.mobile}, dateOfBirth: ${_this.dateOfBirth})';
}


}

/// @nodoc
abstract mixin class $ApplicantProfileCopyWith<$Res>  {
  factory $ApplicantProfileCopyWith(ApplicantProfile value, $Res Function(ApplicantProfile) _then) = _$ApplicantProfileCopyWithImpl;
@useResult
$Res call({
 String email, String mobile,@JsonKey(name: 'date_of_birth') String? dateOfBirth
});




}
/// @nodoc
class _$ApplicantProfileCopyWithImpl<$Res>
    implements $ApplicantProfileCopyWith<$Res> {
  _$ApplicantProfileCopyWithImpl(this._self, this._then);

  final ApplicantProfile _self;
  final $Res Function(ApplicantProfile) _then;

/// Create a copy of ApplicantProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? mobile = null,Object? dateOfBirth = freezed,}) {
  return _then(ApplicantProfile(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,mobile: null == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApplicantProfile].
extension ApplicantProfilePatterns on ApplicantProfile {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplicantProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplicantProfile() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicantProfile value)  $default,){
final _that = this;
switch (_that) {
case _ApplicantProfile():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicantProfile value)?  $default,){
final _that = this;
switch (_that) {
case _ApplicantProfile() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  String mobile, @JsonKey(name: 'date_of_birth')  String? dateOfBirth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplicantProfile() when $default != null:
return $default(_that.email,_that.mobile,_that.dateOfBirth);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  String mobile, @JsonKey(name: 'date_of_birth')  String? dateOfBirth)  $default,) {final _that = this;
switch (_that) {
case _ApplicantProfile():
return $default(_that.email,_that.mobile,_that.dateOfBirth);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  String mobile, @JsonKey(name: 'date_of_birth')  String? dateOfBirth)?  $default,) {final _that = this;
switch (_that) {
case _ApplicantProfile() when $default != null:
return $default(_that.email,_that.mobile,_that.dateOfBirth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApplicantProfile implements ApplicantProfile {
  const _ApplicantProfile({this.email = '', this.mobile = '', @JsonKey(name: 'date_of_birth') this.dateOfBirth});
  factory _ApplicantProfile.fromJson(Map<String, dynamic> json) => _$ApplicantProfileFromJson(json);

@override@JsonKey() final  String email;
@override@JsonKey() final  String mobile;
@override@JsonKey(name: 'date_of_birth') final  String? dateOfBirth;

/// Create a copy of ApplicantProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicantProfileCopyWith<_ApplicantProfile> get copyWith => __$ApplicantProfileCopyWithImpl<_ApplicantProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApplicantProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplicantProfile&&(identical(other.email, email) || other.email == email)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,email,mobile,dateOfBirth);
}

@override
String toString() {
    return 'ApplicantProfile(email: $email, mobile: $mobile, dateOfBirth: $dateOfBirth)';
}


}

/// @nodoc
abstract mixin class _$ApplicantProfileCopyWith<$Res> implements $ApplicantProfileCopyWith<$Res> {
  factory _$ApplicantProfileCopyWith(_ApplicantProfile value, $Res Function(_ApplicantProfile) _then) = __$ApplicantProfileCopyWithImpl;
@override @useResult
$Res call({
 String email, String mobile,@JsonKey(name: 'date_of_birth') String? dateOfBirth
});




}
/// @nodoc
class __$ApplicantProfileCopyWithImpl<$Res>
    implements _$ApplicantProfileCopyWith<$Res> {
  __$ApplicantProfileCopyWithImpl(this._self, this._then);

  final _ApplicantProfile _self;
  final $Res Function(_ApplicantProfile) _then;

/// Create a copy of ApplicantProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? mobile = null,Object? dateOfBirth = freezed,}) {
  return _then(_ApplicantProfile(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,mobile: null == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ApplicantGuardian {

 int get id; String get relation;@JsonKey(name: 'first_name') String get firstName;@JsonKey(name: 'last_name') String get lastName; String get mobile; String get email;
/// Create a copy of ApplicantGuardian
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicantGuardianCopyWith<ApplicantGuardian> get copyWith => _$ApplicantGuardianCopyWithImpl<ApplicantGuardian>(this as ApplicantGuardian, _$identity);

  /// Serializes this ApplicantGuardian to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApplicantGuardian;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicantGuardian&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.relation, _this.relation) || other.relation == _this.relation)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.mobile, _this.mobile) || other.mobile == _this.mobile)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApplicantGuardian;
  return Object.hash(runtimeType,_this.id,_this.relation,_this.firstName,_this.lastName,_this.mobile,_this.email);
}

@override
String toString() {
  final _this = this as ApplicantGuardian;
  return 'ApplicantGuardian(id: ${_this.id}, relation: ${_this.relation}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, mobile: ${_this.mobile}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $ApplicantGuardianCopyWith<$Res>  {
  factory $ApplicantGuardianCopyWith(ApplicantGuardian value, $Res Function(ApplicantGuardian) _then) = _$ApplicantGuardianCopyWithImpl;
@useResult
$Res call({
 int id, String relation,@JsonKey(name: 'first_name') String firstName,@JsonKey(name: 'last_name') String lastName, String mobile, String email
});




}
/// @nodoc
class _$ApplicantGuardianCopyWithImpl<$Res>
    implements $ApplicantGuardianCopyWith<$Res> {
  _$ApplicantGuardianCopyWithImpl(this._self, this._then);

  final ApplicantGuardian _self;
  final $Res Function(ApplicantGuardian) _then;

/// Create a copy of ApplicantGuardian
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? relation = null,Object? firstName = null,Object? lastName = null,Object? mobile = null,Object? email = null,}) {
  return _then(ApplicantGuardian(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,relation: null == relation ? _self.relation : relation // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,mobile: null == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ApplicantGuardian].
extension ApplicantGuardianPatterns on ApplicantGuardian {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplicantGuardian value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplicantGuardian() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicantGuardian value)  $default,){
final _that = this;
switch (_that) {
case _ApplicantGuardian():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicantGuardian value)?  $default,){
final _that = this;
switch (_that) {
case _ApplicantGuardian() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String relation, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String lastName,  String mobile,  String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplicantGuardian() when $default != null:
return $default(_that.id,_that.relation,_that.firstName,_that.lastName,_that.mobile,_that.email);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String relation, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String lastName,  String mobile,  String email)  $default,) {final _that = this;
switch (_that) {
case _ApplicantGuardian():
return $default(_that.id,_that.relation,_that.firstName,_that.lastName,_that.mobile,_that.email);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String relation, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String lastName,  String mobile,  String email)?  $default,) {final _that = this;
switch (_that) {
case _ApplicantGuardian() when $default != null:
return $default(_that.id,_that.relation,_that.firstName,_that.lastName,_that.mobile,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApplicantGuardian implements ApplicantGuardian {
  const _ApplicantGuardian({required this.id, this.relation = '', @JsonKey(name: 'first_name') this.firstName = '', @JsonKey(name: 'last_name') this.lastName = '', this.mobile = '', this.email = ''});
  factory _ApplicantGuardian.fromJson(Map<String, dynamic> json) => _$ApplicantGuardianFromJson(json);

@override final  int id;
@override@JsonKey() final  String relation;
@override@JsonKey(name: 'first_name') final  String firstName;
@override@JsonKey(name: 'last_name') final  String lastName;
@override@JsonKey() final  String mobile;
@override@JsonKey() final  String email;

/// Create a copy of ApplicantGuardian
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicantGuardianCopyWith<_ApplicantGuardian> get copyWith => __$ApplicantGuardianCopyWithImpl<_ApplicantGuardian>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApplicantGuardianToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplicantGuardian&&(identical(other.id, id) || other.id == id)&&(identical(other.relation, relation) || other.relation == relation)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,relation,firstName,lastName,mobile,email);
}

@override
String toString() {
    return 'ApplicantGuardian(id: $id, relation: $relation, firstName: $firstName, lastName: $lastName, mobile: $mobile, email: $email)';
}


}

/// @nodoc
abstract mixin class _$ApplicantGuardianCopyWith<$Res> implements $ApplicantGuardianCopyWith<$Res> {
  factory _$ApplicantGuardianCopyWith(_ApplicantGuardian value, $Res Function(_ApplicantGuardian) _then) = __$ApplicantGuardianCopyWithImpl;
@override @useResult
$Res call({
 int id, String relation,@JsonKey(name: 'first_name') String firstName,@JsonKey(name: 'last_name') String lastName, String mobile, String email
});




}
/// @nodoc
class __$ApplicantGuardianCopyWithImpl<$Res>
    implements _$ApplicantGuardianCopyWith<$Res> {
  __$ApplicantGuardianCopyWithImpl(this._self, this._then);

  final _ApplicantGuardian _self;
  final $Res Function(_ApplicantGuardian) _then;

/// Create a copy of ApplicantGuardian
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? relation = null,Object? firstName = null,Object? lastName = null,Object? mobile = null,Object? email = null,}) {
  return _then(_ApplicantGuardian(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,relation: null == relation ? _self.relation : relation // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,mobile: null == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ApplicationDocumentRow {

 int get id; String get name; String get state; String get reason;
/// Create a copy of ApplicationDocumentRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationDocumentRowCopyWith<ApplicationDocumentRow> get copyWith => _$ApplicationDocumentRowCopyWithImpl<ApplicationDocumentRow>(this as ApplicationDocumentRow, _$identity);

  /// Serializes this ApplicationDocumentRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApplicationDocumentRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationDocumentRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApplicationDocumentRow;
  return Object.hash(runtimeType,_this.id,_this.name,_this.state,_this.reason);
}

@override
String toString() {
  final _this = this as ApplicationDocumentRow;
  return 'ApplicationDocumentRow(id: ${_this.id}, name: ${_this.name}, state: ${_this.state}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $ApplicationDocumentRowCopyWith<$Res>  {
  factory $ApplicationDocumentRowCopyWith(ApplicationDocumentRow value, $Res Function(ApplicationDocumentRow) _then) = _$ApplicationDocumentRowCopyWithImpl;
@useResult
$Res call({
 int id, String name, String state, String reason
});




}
/// @nodoc
class _$ApplicationDocumentRowCopyWithImpl<$Res>
    implements $ApplicationDocumentRowCopyWith<$Res> {
  _$ApplicationDocumentRowCopyWithImpl(this._self, this._then);

  final ApplicationDocumentRow _self;
  final $Res Function(ApplicationDocumentRow) _then;

/// Create a copy of ApplicationDocumentRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? state = null,Object? reason = null,}) {
  return _then(ApplicationDocumentRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ApplicationDocumentRow].
extension ApplicationDocumentRowPatterns on ApplicationDocumentRow {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplicationDocumentRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplicationDocumentRow() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationDocumentRow value)  $default,){
final _that = this;
switch (_that) {
case _ApplicationDocumentRow():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationDocumentRow value)?  $default,){
final _that = this;
switch (_that) {
case _ApplicationDocumentRow() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String state,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplicationDocumentRow() when $default != null:
return $default(_that.id,_that.name,_that.state,_that.reason);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String state,  String reason)  $default,) {final _that = this;
switch (_that) {
case _ApplicationDocumentRow():
return $default(_that.id,_that.name,_that.state,_that.reason);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String state,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _ApplicationDocumentRow() when $default != null:
return $default(_that.id,_that.name,_that.state,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApplicationDocumentRow implements ApplicationDocumentRow {
  const _ApplicationDocumentRow({required this.id, this.name = '', this.state = 'missing', this.reason = ''});
  factory _ApplicationDocumentRow.fromJson(Map<String, dynamic> json) => _$ApplicationDocumentRowFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String state;
@override@JsonKey() final  String reason;

/// Create a copy of ApplicationDocumentRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicationDocumentRowCopyWith<_ApplicationDocumentRow> get copyWith => __$ApplicationDocumentRowCopyWithImpl<_ApplicationDocumentRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApplicationDocumentRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplicationDocumentRow&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.state, state) || other.state == state)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,state,reason);
}

@override
String toString() {
    return 'ApplicationDocumentRow(id: $id, name: $name, state: $state, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ApplicationDocumentRowCopyWith<$Res> implements $ApplicationDocumentRowCopyWith<$Res> {
  factory _$ApplicationDocumentRowCopyWith(_ApplicationDocumentRow value, $Res Function(_ApplicationDocumentRow) _then) = __$ApplicationDocumentRowCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String state, String reason
});




}
/// @nodoc
class __$ApplicationDocumentRowCopyWithImpl<$Res>
    implements _$ApplicationDocumentRowCopyWith<$Res> {
  __$ApplicationDocumentRowCopyWithImpl(this._self, this._then);

  final _ApplicationDocumentRow _self;
  final $Res Function(_ApplicationDocumentRow) _then;

/// Create a copy of ApplicationDocumentRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? state = null,Object? reason = null,}) {
  return _then(_ApplicationDocumentRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ApplicationInterview {

 int get id; String get state;@JsonKey(name: 'starts_at') String? get startsAt;@JsonKey(name: 'interviewer_name') String? get interviewerName; String get outcome; bool get locked;
/// Create a copy of ApplicationInterview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationInterviewCopyWith<ApplicationInterview> get copyWith => _$ApplicationInterviewCopyWithImpl<ApplicationInterview>(this as ApplicationInterview, _$identity);

  /// Serializes this ApplicationInterview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApplicationInterview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationInterview&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.interviewerName, _this.interviewerName) || other.interviewerName == _this.interviewerName)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.locked, _this.locked) || other.locked == _this.locked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApplicationInterview;
  return Object.hash(runtimeType,_this.id,_this.state,_this.startsAt,_this.interviewerName,_this.outcome,_this.locked);
}

@override
String toString() {
  final _this = this as ApplicationInterview;
  return 'ApplicationInterview(id: ${_this.id}, state: ${_this.state}, startsAt: ${_this.startsAt}, interviewerName: ${_this.interviewerName}, outcome: ${_this.outcome}, locked: ${_this.locked})';
}


}

/// @nodoc
abstract mixin class $ApplicationInterviewCopyWith<$Res>  {
  factory $ApplicationInterviewCopyWith(ApplicationInterview value, $Res Function(ApplicationInterview) _then) = _$ApplicationInterviewCopyWithImpl;
@useResult
$Res call({
 int id, String state,@JsonKey(name: 'starts_at') String? startsAt,@JsonKey(name: 'interviewer_name') String? interviewerName, String outcome, bool locked
});




}
/// @nodoc
class _$ApplicationInterviewCopyWithImpl<$Res>
    implements $ApplicationInterviewCopyWith<$Res> {
  _$ApplicationInterviewCopyWithImpl(this._self, this._then);

  final ApplicationInterview _self;
  final $Res Function(ApplicationInterview) _then;

/// Create a copy of ApplicationInterview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? state = null,Object? startsAt = freezed,Object? interviewerName = freezed,Object? outcome = null,Object? locked = null,}) {
  return _then(ApplicationInterview(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String?,interviewerName: freezed == interviewerName ? _self.interviewerName : interviewerName // ignore: cast_nullable_to_non_nullable
as String?,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ApplicationInterview].
extension ApplicationInterviewPatterns on ApplicationInterview {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplicationInterview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplicationInterview() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationInterview value)  $default,){
final _that = this;
switch (_that) {
case _ApplicationInterview():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationInterview value)?  $default,){
final _that = this;
switch (_that) {
case _ApplicationInterview() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String state, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'interviewer_name')  String? interviewerName,  String outcome,  bool locked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplicationInterview() when $default != null:
return $default(_that.id,_that.state,_that.startsAt,_that.interviewerName,_that.outcome,_that.locked);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String state, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'interviewer_name')  String? interviewerName,  String outcome,  bool locked)  $default,) {final _that = this;
switch (_that) {
case _ApplicationInterview():
return $default(_that.id,_that.state,_that.startsAt,_that.interviewerName,_that.outcome,_that.locked);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String state, @JsonKey(name: 'starts_at')  String? startsAt, @JsonKey(name: 'interviewer_name')  String? interviewerName,  String outcome,  bool locked)?  $default,) {final _that = this;
switch (_that) {
case _ApplicationInterview() when $default != null:
return $default(_that.id,_that.state,_that.startsAt,_that.interviewerName,_that.outcome,_that.locked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApplicationInterview implements ApplicationInterview {
  const _ApplicationInterview({required this.id, this.state = 'upcoming', @JsonKey(name: 'starts_at') this.startsAt, @JsonKey(name: 'interviewer_name') this.interviewerName, this.outcome = '', this.locked = false});
  factory _ApplicationInterview.fromJson(Map<String, dynamic> json) => _$ApplicationInterviewFromJson(json);

@override final  int id;
@override@JsonKey() final  String state;
@override@JsonKey(name: 'starts_at') final  String? startsAt;
@override@JsonKey(name: 'interviewer_name') final  String? interviewerName;
@override@JsonKey() final  String outcome;
@override@JsonKey() final  bool locked;

/// Create a copy of ApplicationInterview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicationInterviewCopyWith<_ApplicationInterview> get copyWith => __$ApplicationInterviewCopyWithImpl<_ApplicationInterview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApplicationInterviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplicationInterview&&(identical(other.id, id) || other.id == id)&&(identical(other.state, state) || other.state == state)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.interviewerName, interviewerName) || other.interviewerName == interviewerName)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.locked, locked) || other.locked == locked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,state,startsAt,interviewerName,outcome,locked);
}

@override
String toString() {
    return 'ApplicationInterview(id: $id, state: $state, startsAt: $startsAt, interviewerName: $interviewerName, outcome: $outcome, locked: $locked)';
}


}

/// @nodoc
abstract mixin class _$ApplicationInterviewCopyWith<$Res> implements $ApplicationInterviewCopyWith<$Res> {
  factory _$ApplicationInterviewCopyWith(_ApplicationInterview value, $Res Function(_ApplicationInterview) _then) = __$ApplicationInterviewCopyWithImpl;
@override @useResult
$Res call({
 int id, String state,@JsonKey(name: 'starts_at') String? startsAt,@JsonKey(name: 'interviewer_name') String? interviewerName, String outcome, bool locked
});




}
/// @nodoc
class __$ApplicationInterviewCopyWithImpl<$Res>
    implements _$ApplicationInterviewCopyWith<$Res> {
  __$ApplicationInterviewCopyWithImpl(this._self, this._then);

  final _ApplicationInterview _self;
  final $Res Function(_ApplicationInterview) _then;

/// Create a copy of ApplicationInterview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? state = null,Object? startsAt = freezed,Object? interviewerName = freezed,Object? outcome = null,Object? locked = null,}) {
  return _then(_ApplicationInterview(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as String?,interviewerName: freezed == interviewerName ? _self.interviewerName : interviewerName // ignore: cast_nullable_to_non_nullable
as String?,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$StaffOffer {

 int get id; int get version; String get state;@JsonKey(name: 'state_label') String get stateLabel; String? get deadline; List<OfferInstalment> get instalments;
/// Create a copy of StaffOffer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffOfferCopyWith<StaffOffer> get copyWith => _$StaffOfferCopyWithImpl<StaffOffer>(this as StaffOffer, _$identity);

  /// Serializes this StaffOffer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffOffer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffOffer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.stateLabel, _this.stateLabel) || other.stateLabel == _this.stateLabel)&&(identical(other.deadline, _this.deadline) || other.deadline == _this.deadline)&&const DeepCollectionEquality().equals(other.instalments, _this.instalments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffOffer;
  return Object.hash(runtimeType,_this.id,_this.version,_this.state,_this.stateLabel,_this.deadline,const DeepCollectionEquality().hash(_this.instalments));
}

@override
String toString() {
  final _this = this as StaffOffer;
  return 'StaffOffer(id: ${_this.id}, version: ${_this.version}, state: ${_this.state}, stateLabel: ${_this.stateLabel}, deadline: ${_this.deadline}, instalments: ${_this.instalments})';
}


}

/// @nodoc
abstract mixin class $StaffOfferCopyWith<$Res>  {
  factory $StaffOfferCopyWith(StaffOffer value, $Res Function(StaffOffer) _then) = _$StaffOfferCopyWithImpl;
@useResult
$Res call({
 int id, int version, String state,@JsonKey(name: 'state_label') String stateLabel, String? deadline, List<OfferInstalment> instalments
});




}
/// @nodoc
class _$StaffOfferCopyWithImpl<$Res>
    implements $StaffOfferCopyWith<$Res> {
  _$StaffOfferCopyWithImpl(this._self, this._then);

  final StaffOffer _self;
  final $Res Function(StaffOffer) _then;

/// Create a copy of StaffOffer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? version = null,Object? state = null,Object? stateLabel = null,Object? deadline = freezed,Object? instalments = null,}) {
  return _then(StaffOffer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,stateLabel: null == stateLabel ? _self.stateLabel : stateLabel // ignore: cast_nullable_to_non_nullable
as String,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as String?,instalments: null == instalments ? _self.instalments : instalments // ignore: cast_nullable_to_non_nullable
as List<OfferInstalment>,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffOffer].
extension StaffOfferPatterns on StaffOffer {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffOffer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffOffer() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffOffer value)  $default,){
final _that = this;
switch (_that) {
case _StaffOffer():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffOffer value)?  $default,){
final _that = this;
switch (_that) {
case _StaffOffer() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int version,  String state, @JsonKey(name: 'state_label')  String stateLabel,  String? deadline,  List<OfferInstalment> instalments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffOffer() when $default != null:
return $default(_that.id,_that.version,_that.state,_that.stateLabel,_that.deadline,_that.instalments);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int version,  String state, @JsonKey(name: 'state_label')  String stateLabel,  String? deadline,  List<OfferInstalment> instalments)  $default,) {final _that = this;
switch (_that) {
case _StaffOffer():
return $default(_that.id,_that.version,_that.state,_that.stateLabel,_that.deadline,_that.instalments);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int version,  String state, @JsonKey(name: 'state_label')  String stateLabel,  String? deadline,  List<OfferInstalment> instalments)?  $default,) {final _that = this;
switch (_that) {
case _StaffOffer() when $default != null:
return $default(_that.id,_that.version,_that.state,_that.stateLabel,_that.deadline,_that.instalments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffOffer implements StaffOffer {
  const _StaffOffer({required this.id, this.version = 1, this.state = '', @JsonKey(name: 'state_label') this.stateLabel = '', this.deadline,  List<OfferInstalment> instalments = const <OfferInstalment>[]}): _instalments = instalments;
  factory _StaffOffer.fromJson(Map<String, dynamic> json) => _$StaffOfferFromJson(json);

@override final  int id;
@override@JsonKey() final  int version;
@override@JsonKey() final  String state;
@override@JsonKey(name: 'state_label') final  String stateLabel;
@override final  String? deadline;
 final  List<OfferInstalment> _instalments;
@override@JsonKey() List<OfferInstalment> get instalments {
  if (_instalments is EqualUnmodifiableListView) return _instalments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_instalments);
}


/// Create a copy of StaffOffer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffOfferCopyWith<_StaffOffer> get copyWith => __$StaffOfferCopyWithImpl<_StaffOffer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffOfferToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffOffer&&(identical(other.id, id) || other.id == id)&&(identical(other.version, version) || other.version == version)&&(identical(other.state, state) || other.state == state)&&(identical(other.stateLabel, stateLabel) || other.stateLabel == stateLabel)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&const DeepCollectionEquality().equals(other.instalments, _instalments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,version,state,stateLabel,deadline,const DeepCollectionEquality().hash(_instalments));
}

@override
String toString() {
    return 'StaffOffer(id: $id, version: $version, state: $state, stateLabel: $stateLabel, deadline: $deadline, instalments: $instalments)';
}


}

/// @nodoc
abstract mixin class _$StaffOfferCopyWith<$Res> implements $StaffOfferCopyWith<$Res> {
  factory _$StaffOfferCopyWith(_StaffOffer value, $Res Function(_StaffOffer) _then) = __$StaffOfferCopyWithImpl;
@override @useResult
$Res call({
 int id, int version, String state,@JsonKey(name: 'state_label') String stateLabel, String? deadline, List<OfferInstalment> instalments
});




}
/// @nodoc
class __$StaffOfferCopyWithImpl<$Res>
    implements _$StaffOfferCopyWith<$Res> {
  __$StaffOfferCopyWithImpl(this._self, this._then);

  final _StaffOffer _self;
  final $Res Function(_StaffOffer) _then;

/// Create a copy of StaffOffer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? version = null,Object? state = null,Object? stateLabel = null,Object? deadline = freezed,Object? instalments = null,}) {
  return _then(_StaffOffer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,stateLabel: null == stateLabel ? _self.stateLabel : stateLabel // ignore: cast_nullable_to_non_nullable
as String,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as String?,instalments: null == instalments ? _self._instalments : instalments // ignore: cast_nullable_to_non_nullable
as List<OfferInstalment>,
  ));
}


}


/// @nodoc
mixin _$OfferInstalment {

 int get id; int get sequence; String get amount;@JsonKey(name: 'due_date') String? get dueDate; bool get paid; String get remaining;
/// Create a copy of OfferInstalment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferInstalmentCopyWith<OfferInstalment> get copyWith => _$OfferInstalmentCopyWithImpl<OfferInstalment>(this as OfferInstalment, _$identity);

  /// Serializes this OfferInstalment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OfferInstalment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfferInstalment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.sequence, _this.sequence) || other.sequence == _this.sequence)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.paid, _this.paid) || other.paid == _this.paid)&&(identical(other.remaining, _this.remaining) || other.remaining == _this.remaining));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OfferInstalment;
  return Object.hash(runtimeType,_this.id,_this.sequence,_this.amount,_this.dueDate,_this.paid,_this.remaining);
}

@override
String toString() {
  final _this = this as OfferInstalment;
  return 'OfferInstalment(id: ${_this.id}, sequence: ${_this.sequence}, amount: ${_this.amount}, dueDate: ${_this.dueDate}, paid: ${_this.paid}, remaining: ${_this.remaining})';
}


}

/// @nodoc
abstract mixin class $OfferInstalmentCopyWith<$Res>  {
  factory $OfferInstalmentCopyWith(OfferInstalment value, $Res Function(OfferInstalment) _then) = _$OfferInstalmentCopyWithImpl;
@useResult
$Res call({
 int id, int sequence, String amount,@JsonKey(name: 'due_date') String? dueDate, bool paid, String remaining
});




}
/// @nodoc
class _$OfferInstalmentCopyWithImpl<$Res>
    implements $OfferInstalmentCopyWith<$Res> {
  _$OfferInstalmentCopyWithImpl(this._self, this._then);

  final OfferInstalment _self;
  final $Res Function(OfferInstalment) _then;

/// Create a copy of OfferInstalment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sequence = null,Object? amount = null,Object? dueDate = freezed,Object? paid = null,Object? remaining = null,}) {
  return _then(OfferInstalment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OfferInstalment].
extension OfferInstalmentPatterns on OfferInstalment {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfferInstalment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfferInstalment() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfferInstalment value)  $default,){
final _that = this;
switch (_that) {
case _OfferInstalment():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfferInstalment value)?  $default,){
final _that = this;
switch (_that) {
case _OfferInstalment() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int sequence,  String amount, @JsonKey(name: 'due_date')  String? dueDate,  bool paid,  String remaining)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfferInstalment() when $default != null:
return $default(_that.id,_that.sequence,_that.amount,_that.dueDate,_that.paid,_that.remaining);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int sequence,  String amount, @JsonKey(name: 'due_date')  String? dueDate,  bool paid,  String remaining)  $default,) {final _that = this;
switch (_that) {
case _OfferInstalment():
return $default(_that.id,_that.sequence,_that.amount,_that.dueDate,_that.paid,_that.remaining);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int sequence,  String amount, @JsonKey(name: 'due_date')  String? dueDate,  bool paid,  String remaining)?  $default,) {final _that = this;
switch (_that) {
case _OfferInstalment() when $default != null:
return $default(_that.id,_that.sequence,_that.amount,_that.dueDate,_that.paid,_that.remaining);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OfferInstalment implements OfferInstalment {
  const _OfferInstalment({required this.id, this.sequence = 1, this.amount = '', @JsonKey(name: 'due_date') this.dueDate, this.paid = false, this.remaining = '0'});
  factory _OfferInstalment.fromJson(Map<String, dynamic> json) => _$OfferInstalmentFromJson(json);

@override final  int id;
@override@JsonKey() final  int sequence;
@override@JsonKey() final  String amount;
@override@JsonKey(name: 'due_date') final  String? dueDate;
@override@JsonKey() final  bool paid;
@override@JsonKey() final  String remaining;

/// Create a copy of OfferInstalment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferInstalmentCopyWith<_OfferInstalment> get copyWith => __$OfferInstalmentCopyWithImpl<_OfferInstalment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfferInstalmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfferInstalment&&(identical(other.id, id) || other.id == id)&&(identical(other.sequence, sequence) || other.sequence == sequence)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.remaining, remaining) || other.remaining == remaining));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,sequence,amount,dueDate,paid,remaining);
}

@override
String toString() {
    return 'OfferInstalment(id: $id, sequence: $sequence, amount: $amount, dueDate: $dueDate, paid: $paid, remaining: $remaining)';
}


}

/// @nodoc
abstract mixin class _$OfferInstalmentCopyWith<$Res> implements $OfferInstalmentCopyWith<$Res> {
  factory _$OfferInstalmentCopyWith(_OfferInstalment value, $Res Function(_OfferInstalment) _then) = __$OfferInstalmentCopyWithImpl;
@override @useResult
$Res call({
 int id, int sequence, String amount,@JsonKey(name: 'due_date') String? dueDate, bool paid, String remaining
});




}
/// @nodoc
class __$OfferInstalmentCopyWithImpl<$Res>
    implements _$OfferInstalmentCopyWith<$Res> {
  __$OfferInstalmentCopyWithImpl(this._self, this._then);

  final _OfferInstalment _self;
  final $Res Function(_OfferInstalment) _then;

/// Create a copy of OfferInstalment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sequence = null,Object? amount = null,Object? dueDate = freezed,Object? paid = null,Object? remaining = null,}) {
  return _then(_OfferInstalment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
