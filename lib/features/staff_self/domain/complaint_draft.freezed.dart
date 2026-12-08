// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complaint_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ComplaintDraft {

 int? get complainant; String get complainantName; Map<int, String> get subjects; String get category; String get description; DateTime? get incidentOn;
/// Create a copy of ComplaintDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintDraftCopyWith<ComplaintDraft> get copyWith => _$ComplaintDraftCopyWithImpl<ComplaintDraft>(this as ComplaintDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ComplaintDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintDraft&&(identical(other.complainant, _this.complainant) || other.complainant == _this.complainant)&&(identical(other.complainantName, _this.complainantName) || other.complainantName == _this.complainantName)&&const DeepCollectionEquality().equals(other.subjects, _this.subjects)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.incidentOn, _this.incidentOn) || other.incidentOn == _this.incidentOn));
}


@override
int get hashCode {
  final _this = this as ComplaintDraft;
  return Object.hash(runtimeType,_this.complainant,_this.complainantName,const DeepCollectionEquality().hash(_this.subjects),_this.category,_this.description,_this.incidentOn);
}

@override
String toString() {
  final _this = this as ComplaintDraft;
  return 'ComplaintDraft(complainant: ${_this.complainant}, complainantName: ${_this.complainantName}, subjects: ${_this.subjects}, category: ${_this.category}, description: ${_this.description}, incidentOn: ${_this.incidentOn})';
}


}

/// @nodoc
abstract mixin class $ComplaintDraftCopyWith<$Res>  {
  factory $ComplaintDraftCopyWith(ComplaintDraft value, $Res Function(ComplaintDraft) _then) = _$ComplaintDraftCopyWithImpl;
@useResult
$Res call({
 int? complainant, String complainantName, Map<int, String> subjects, String category, String description, DateTime? incidentOn
});




}
/// @nodoc
class _$ComplaintDraftCopyWithImpl<$Res>
    implements $ComplaintDraftCopyWith<$Res> {
  _$ComplaintDraftCopyWithImpl(this._self, this._then);

  final ComplaintDraft _self;
  final $Res Function(ComplaintDraft) _then;

/// Create a copy of ComplaintDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? complainant = freezed,Object? complainantName = null,Object? subjects = null,Object? category = null,Object? description = null,Object? incidentOn = freezed,}) {
  return _then(ComplaintDraft(
complainant: freezed == complainant ? _self.complainant : complainant // ignore: cast_nullable_to_non_nullable
as int?,complainantName: null == complainantName ? _self.complainantName : complainantName // ignore: cast_nullable_to_non_nullable
as String,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as Map<int, String>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,incidentOn: freezed == incidentOn ? _self.incidentOn : incidentOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ComplaintDraft].
extension ComplaintDraftPatterns on ComplaintDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComplaintDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComplaintDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComplaintDraft value)  $default,){
final _that = this;
switch (_that) {
case _ComplaintDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComplaintDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ComplaintDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? complainant,  String complainantName,  Map<int, String> subjects,  String category,  String description,  DateTime? incidentOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComplaintDraft() when $default != null:
return $default(_that.complainant,_that.complainantName,_that.subjects,_that.category,_that.description,_that.incidentOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? complainant,  String complainantName,  Map<int, String> subjects,  String category,  String description,  DateTime? incidentOn)  $default,) {final _that = this;
switch (_that) {
case _ComplaintDraft():
return $default(_that.complainant,_that.complainantName,_that.subjects,_that.category,_that.description,_that.incidentOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? complainant,  String complainantName,  Map<int, String> subjects,  String category,  String description,  DateTime? incidentOn)?  $default,) {final _that = this;
switch (_that) {
case _ComplaintDraft() when $default != null:
return $default(_that.complainant,_that.complainantName,_that.subjects,_that.category,_that.description,_that.incidentOn);case _:
  return null;

}
}

}

/// @nodoc


class _ComplaintDraft extends ComplaintDraft {
  const _ComplaintDraft({this.complainant, this.complainantName = '',  Map<int, String> subjects = const <int, String>{}, this.category = 'other', this.description = '', this.incidentOn}): _subjects = subjects,super._();
  

@override final  int? complainant;
@override@JsonKey() final  String complainantName;
 final  Map<int, String> _subjects;
@override@JsonKey() Map<int, String> get subjects {
  if (_subjects is EqualUnmodifiableMapView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_subjects);
}

@override@JsonKey() final  String category;
@override@JsonKey() final  String description;
@override final  DateTime? incidentOn;

/// Create a copy of ComplaintDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComplaintDraftCopyWith<_ComplaintDraft> get copyWith => __$ComplaintDraftCopyWithImpl<_ComplaintDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComplaintDraft&&(identical(other.complainant, complainant) || other.complainant == complainant)&&(identical(other.complainantName, complainantName) || other.complainantName == complainantName)&&const DeepCollectionEquality().equals(other.subjects, _subjects)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.incidentOn, incidentOn) || other.incidentOn == incidentOn));
}


@override
int get hashCode {
    return Object.hash(runtimeType,complainant,complainantName,const DeepCollectionEquality().hash(_subjects),category,description,incidentOn);
}

@override
String toString() {
    return 'ComplaintDraft(complainant: $complainant, complainantName: $complainantName, subjects: $subjects, category: $category, description: $description, incidentOn: $incidentOn)';
}


}

/// @nodoc
abstract mixin class _$ComplaintDraftCopyWith<$Res> implements $ComplaintDraftCopyWith<$Res> {
  factory _$ComplaintDraftCopyWith(_ComplaintDraft value, $Res Function(_ComplaintDraft) _then) = __$ComplaintDraftCopyWithImpl;
@override @useResult
$Res call({
 int? complainant, String complainantName, Map<int, String> subjects, String category, String description, DateTime? incidentOn
});




}
/// @nodoc
class __$ComplaintDraftCopyWithImpl<$Res>
    implements _$ComplaintDraftCopyWith<$Res> {
  __$ComplaintDraftCopyWithImpl(this._self, this._then);

  final _ComplaintDraft _self;
  final $Res Function(_ComplaintDraft) _then;

/// Create a copy of ComplaintDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? complainant = freezed,Object? complainantName = null,Object? subjects = null,Object? category = null,Object? description = null,Object? incidentOn = freezed,}) {
  return _then(_ComplaintDraft(
complainant: freezed == complainant ? _self.complainant : complainant // ignore: cast_nullable_to_non_nullable
as int?,complainantName: null == complainantName ? _self.complainantName : complainantName // ignore: cast_nullable_to_non_nullable
as String,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as Map<int, String>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,incidentOn: freezed == incidentOn ? _self.incidentOn : incidentOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
