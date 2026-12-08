// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sitting_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SittingEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SittingEvent()';
}


}

/// @nodoc
class $SittingEventCopyWith<$Res>  {
$SittingEventCopyWith(SittingEvent _, $Res Function(SittingEvent) __);
}


/// Adds pattern-matching-related methods to [SittingEvent].
extension SittingEventPatterns on SittingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SittingStarted value)?  started,TResult Function( SittingRefreshed value)?  refreshed,TResult Function( SittingPicked value)?  picked,TResult Function( SittingKeyed value)?  keyed,TResult Function( SittingAbsentToggled value)?  absentToggled,TResult Function( SittingAdvanced value)?  advanced,TResult Function( SittingSectionShown value)?  sectionShown,TResult Function( SittingOnlyLeftToggled value)?  onlyLeftToggled,TResult Function( SittingSaved value)?  saved,TResult Function( SittingConnectivityChanged value)?  connectivityChanged,TResult Function( SittingSectionSubmitted value)?  sectionSubmitted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SittingStarted() when started != null:
return started(_that);case SittingRefreshed() when refreshed != null:
return refreshed(_that);case SittingPicked() when picked != null:
return picked(_that);case SittingKeyed() when keyed != null:
return keyed(_that);case SittingAbsentToggled() when absentToggled != null:
return absentToggled(_that);case SittingAdvanced() when advanced != null:
return advanced(_that);case SittingSectionShown() when sectionShown != null:
return sectionShown(_that);case SittingOnlyLeftToggled() when onlyLeftToggled != null:
return onlyLeftToggled(_that);case SittingSaved() when saved != null:
return saved(_that);case SittingConnectivityChanged() when connectivityChanged != null:
return connectivityChanged(_that);case SittingSectionSubmitted() when sectionSubmitted != null:
return sectionSubmitted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SittingStarted value)  started,required TResult Function( SittingRefreshed value)  refreshed,required TResult Function( SittingPicked value)  picked,required TResult Function( SittingKeyed value)  keyed,required TResult Function( SittingAbsentToggled value)  absentToggled,required TResult Function( SittingAdvanced value)  advanced,required TResult Function( SittingSectionShown value)  sectionShown,required TResult Function( SittingOnlyLeftToggled value)  onlyLeftToggled,required TResult Function( SittingSaved value)  saved,required TResult Function( SittingConnectivityChanged value)  connectivityChanged,required TResult Function( SittingSectionSubmitted value)  sectionSubmitted,}){
final _that = this;
switch (_that) {
case SittingStarted():
return started(_that);case SittingRefreshed():
return refreshed(_that);case SittingPicked():
return picked(_that);case SittingKeyed():
return keyed(_that);case SittingAbsentToggled():
return absentToggled(_that);case SittingAdvanced():
return advanced(_that);case SittingSectionShown():
return sectionShown(_that);case SittingOnlyLeftToggled():
return onlyLeftToggled(_that);case SittingSaved():
return saved(_that);case SittingConnectivityChanged():
return connectivityChanged(_that);case SittingSectionSubmitted():
return sectionSubmitted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SittingStarted value)?  started,TResult? Function( SittingRefreshed value)?  refreshed,TResult? Function( SittingPicked value)?  picked,TResult? Function( SittingKeyed value)?  keyed,TResult? Function( SittingAbsentToggled value)?  absentToggled,TResult? Function( SittingAdvanced value)?  advanced,TResult? Function( SittingSectionShown value)?  sectionShown,TResult? Function( SittingOnlyLeftToggled value)?  onlyLeftToggled,TResult? Function( SittingSaved value)?  saved,TResult? Function( SittingConnectivityChanged value)?  connectivityChanged,TResult? Function( SittingSectionSubmitted value)?  sectionSubmitted,}){
final _that = this;
switch (_that) {
case SittingStarted() when started != null:
return started(_that);case SittingRefreshed() when refreshed != null:
return refreshed(_that);case SittingPicked() when picked != null:
return picked(_that);case SittingKeyed() when keyed != null:
return keyed(_that);case SittingAbsentToggled() when absentToggled != null:
return absentToggled(_that);case SittingAdvanced() when advanced != null:
return advanced(_that);case SittingSectionShown() when sectionShown != null:
return sectionShown(_that);case SittingOnlyLeftToggled() when onlyLeftToggled != null:
return onlyLeftToggled(_that);case SittingSaved() when saved != null:
return saved(_that);case SittingConnectivityChanged() when connectivityChanged != null:
return connectivityChanged(_that);case SittingSectionSubmitted() when sectionSubmitted != null:
return sectionSubmitted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( int? student)?  picked,TResult Function( String key)?  keyed,TResult Function()?  absentToggled,TResult Function()?  advanced,TResult Function( int? group)?  sectionShown,TResult Function()?  onlyLeftToggled,TResult Function( bool auto)?  saved,TResult Function( bool online)?  connectivityChanged,TResult Function( int group)?  sectionSubmitted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SittingStarted() when started != null:
return started();case SittingRefreshed() when refreshed != null:
return refreshed();case SittingPicked() when picked != null:
return picked(_that.student);case SittingKeyed() when keyed != null:
return keyed(_that.key);case SittingAbsentToggled() when absentToggled != null:
return absentToggled();case SittingAdvanced() when advanced != null:
return advanced();case SittingSectionShown() when sectionShown != null:
return sectionShown(_that.group);case SittingOnlyLeftToggled() when onlyLeftToggled != null:
return onlyLeftToggled();case SittingSaved() when saved != null:
return saved(_that.auto);case SittingConnectivityChanged() when connectivityChanged != null:
return connectivityChanged(_that.online);case SittingSectionSubmitted() when sectionSubmitted != null:
return sectionSubmitted(_that.group);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( int? student)  picked,required TResult Function( String key)  keyed,required TResult Function()  absentToggled,required TResult Function()  advanced,required TResult Function( int? group)  sectionShown,required TResult Function()  onlyLeftToggled,required TResult Function( bool auto)  saved,required TResult Function( bool online)  connectivityChanged,required TResult Function( int group)  sectionSubmitted,}) {final _that = this;
switch (_that) {
case SittingStarted():
return started();case SittingRefreshed():
return refreshed();case SittingPicked():
return picked(_that.student);case SittingKeyed():
return keyed(_that.key);case SittingAbsentToggled():
return absentToggled();case SittingAdvanced():
return advanced();case SittingSectionShown():
return sectionShown(_that.group);case SittingOnlyLeftToggled():
return onlyLeftToggled();case SittingSaved():
return saved(_that.auto);case SittingConnectivityChanged():
return connectivityChanged(_that.online);case SittingSectionSubmitted():
return sectionSubmitted(_that.group);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( int? student)?  picked,TResult? Function( String key)?  keyed,TResult? Function()?  absentToggled,TResult? Function()?  advanced,TResult? Function( int? group)?  sectionShown,TResult? Function()?  onlyLeftToggled,TResult? Function( bool auto)?  saved,TResult? Function( bool online)?  connectivityChanged,TResult? Function( int group)?  sectionSubmitted,}) {final _that = this;
switch (_that) {
case SittingStarted() when started != null:
return started();case SittingRefreshed() when refreshed != null:
return refreshed();case SittingPicked() when picked != null:
return picked(_that.student);case SittingKeyed() when keyed != null:
return keyed(_that.key);case SittingAbsentToggled() when absentToggled != null:
return absentToggled();case SittingAdvanced() when advanced != null:
return advanced();case SittingSectionShown() when sectionShown != null:
return sectionShown(_that.group);case SittingOnlyLeftToggled() when onlyLeftToggled != null:
return onlyLeftToggled();case SittingSaved() when saved != null:
return saved(_that.auto);case SittingConnectivityChanged() when connectivityChanged != null:
return connectivityChanged(_that.online);case SittingSectionSubmitted() when sectionSubmitted != null:
return sectionSubmitted(_that.group);case _:
  return null;

}
}

}

/// @nodoc


class SittingStarted implements SittingEvent {
  const SittingStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SittingEvent.started()';
}


}




/// @nodoc


class SittingRefreshed implements SittingEvent {
  const SittingRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SittingEvent.refreshed()';
}


}




/// @nodoc


class SittingPicked implements SittingEvent {
  const SittingPicked(this.student);
  

 final  int? student;

/// Create a copy of SittingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SittingPickedCopyWith<SittingPicked> get copyWith => _$SittingPickedCopyWithImpl<SittingPicked>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingPicked&&(identical(other.student, student) || other.student == student));
}


@override
int get hashCode {
    return Object.hash(runtimeType,student);
}

@override
String toString() {
    return 'SittingEvent.picked(student: $student)';
}


}

/// @nodoc
abstract mixin class $SittingPickedCopyWith<$Res> implements $SittingEventCopyWith<$Res> {
  factory $SittingPickedCopyWith(SittingPicked value, $Res Function(SittingPicked) _then) = _$SittingPickedCopyWithImpl;
@useResult
$Res call({
 int? student
});




}
/// @nodoc
class _$SittingPickedCopyWithImpl<$Res>
    implements $SittingPickedCopyWith<$Res> {
  _$SittingPickedCopyWithImpl(this._self, this._then);

  final SittingPicked _self;
  final $Res Function(SittingPicked) _then;

/// Create a copy of SittingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? student = freezed,}) {
  return _then(SittingPicked(
freezed == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class SittingKeyed implements SittingEvent {
  const SittingKeyed(this.key);
  

 final  String key;

/// Create a copy of SittingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SittingKeyedCopyWith<SittingKeyed> get copyWith => _$SittingKeyedCopyWithImpl<SittingKeyed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingKeyed&&(identical(other.key, key) || other.key == key));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key);
}

@override
String toString() {
    return 'SittingEvent.keyed(key: $key)';
}


}

/// @nodoc
abstract mixin class $SittingKeyedCopyWith<$Res> implements $SittingEventCopyWith<$Res> {
  factory $SittingKeyedCopyWith(SittingKeyed value, $Res Function(SittingKeyed) _then) = _$SittingKeyedCopyWithImpl;
@useResult
$Res call({
 String key
});




}
/// @nodoc
class _$SittingKeyedCopyWithImpl<$Res>
    implements $SittingKeyedCopyWith<$Res> {
  _$SittingKeyedCopyWithImpl(this._self, this._then);

  final SittingKeyed _self;
  final $Res Function(SittingKeyed) _then;

/// Create a copy of SittingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,}) {
  return _then(SittingKeyed(
null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SittingAbsentToggled implements SittingEvent {
  const SittingAbsentToggled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingAbsentToggled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SittingEvent.absentToggled()';
}


}




/// @nodoc


class SittingAdvanced implements SittingEvent {
  const SittingAdvanced();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingAdvanced);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SittingEvent.advanced()';
}


}




/// @nodoc


class SittingSectionShown implements SittingEvent {
  const SittingSectionShown(this.group);
  

 final  int? group;

/// Create a copy of SittingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SittingSectionShownCopyWith<SittingSectionShown> get copyWith => _$SittingSectionShownCopyWithImpl<SittingSectionShown>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingSectionShown&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode {
    return Object.hash(runtimeType,group);
}

@override
String toString() {
    return 'SittingEvent.sectionShown(group: $group)';
}


}

/// @nodoc
abstract mixin class $SittingSectionShownCopyWith<$Res> implements $SittingEventCopyWith<$Res> {
  factory $SittingSectionShownCopyWith(SittingSectionShown value, $Res Function(SittingSectionShown) _then) = _$SittingSectionShownCopyWithImpl;
@useResult
$Res call({
 int? group
});




}
/// @nodoc
class _$SittingSectionShownCopyWithImpl<$Res>
    implements $SittingSectionShownCopyWith<$Res> {
  _$SittingSectionShownCopyWithImpl(this._self, this._then);

  final SittingSectionShown _self;
  final $Res Function(SittingSectionShown) _then;

/// Create a copy of SittingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = freezed,}) {
  return _then(SittingSectionShown(
freezed == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class SittingOnlyLeftToggled implements SittingEvent {
  const SittingOnlyLeftToggled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingOnlyLeftToggled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SittingEvent.onlyLeftToggled()';
}


}




/// @nodoc


class SittingSaved implements SittingEvent {
  const SittingSaved({this.auto = false});
  

@JsonKey() final  bool auto;

/// Create a copy of SittingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SittingSavedCopyWith<SittingSaved> get copyWith => _$SittingSavedCopyWithImpl<SittingSaved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingSaved&&(identical(other.auto, auto) || other.auto == auto));
}


@override
int get hashCode {
    return Object.hash(runtimeType,auto);
}

@override
String toString() {
    return 'SittingEvent.saved(auto: $auto)';
}


}

/// @nodoc
abstract mixin class $SittingSavedCopyWith<$Res> implements $SittingEventCopyWith<$Res> {
  factory $SittingSavedCopyWith(SittingSaved value, $Res Function(SittingSaved) _then) = _$SittingSavedCopyWithImpl;
@useResult
$Res call({
 bool auto
});




}
/// @nodoc
class _$SittingSavedCopyWithImpl<$Res>
    implements $SittingSavedCopyWith<$Res> {
  _$SittingSavedCopyWithImpl(this._self, this._then);

  final SittingSaved _self;
  final $Res Function(SittingSaved) _then;

/// Create a copy of SittingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? auto = null,}) {
  return _then(SittingSaved(
auto: null == auto ? _self.auto : auto // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SittingConnectivityChanged implements SittingEvent {
  const SittingConnectivityChanged({required this.online});
  

 final  bool online;

/// Create a copy of SittingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SittingConnectivityChangedCopyWith<SittingConnectivityChanged> get copyWith => _$SittingConnectivityChangedCopyWithImpl<SittingConnectivityChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingConnectivityChanged&&(identical(other.online, online) || other.online == online));
}


@override
int get hashCode {
    return Object.hash(runtimeType,online);
}

@override
String toString() {
    return 'SittingEvent.connectivityChanged(online: $online)';
}


}

/// @nodoc
abstract mixin class $SittingConnectivityChangedCopyWith<$Res> implements $SittingEventCopyWith<$Res> {
  factory $SittingConnectivityChangedCopyWith(SittingConnectivityChanged value, $Res Function(SittingConnectivityChanged) _then) = _$SittingConnectivityChangedCopyWithImpl;
@useResult
$Res call({
 bool online
});




}
/// @nodoc
class _$SittingConnectivityChangedCopyWithImpl<$Res>
    implements $SittingConnectivityChangedCopyWith<$Res> {
  _$SittingConnectivityChangedCopyWithImpl(this._self, this._then);

  final SittingConnectivityChanged _self;
  final $Res Function(SittingConnectivityChanged) _then;

/// Create a copy of SittingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? online = null,}) {
  return _then(SittingConnectivityChanged(
online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SittingSectionSubmitted implements SittingEvent {
  const SittingSectionSubmitted(this.group);
  

 final  int group;

/// Create a copy of SittingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SittingSectionSubmittedCopyWith<SittingSectionSubmitted> get copyWith => _$SittingSectionSubmittedCopyWithImpl<SittingSectionSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingSectionSubmitted&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode {
    return Object.hash(runtimeType,group);
}

@override
String toString() {
    return 'SittingEvent.sectionSubmitted(group: $group)';
}


}

/// @nodoc
abstract mixin class $SittingSectionSubmittedCopyWith<$Res> implements $SittingEventCopyWith<$Res> {
  factory $SittingSectionSubmittedCopyWith(SittingSectionSubmitted value, $Res Function(SittingSectionSubmitted) _then) = _$SittingSectionSubmittedCopyWithImpl;
@useResult
$Res call({
 int group
});




}
/// @nodoc
class _$SittingSectionSubmittedCopyWithImpl<$Res>
    implements $SittingSectionSubmittedCopyWith<$Res> {
  _$SittingSectionSubmittedCopyWithImpl(this._self, this._then);

  final SittingSectionSubmitted _self;
  final $Res Function(SittingSectionSubmitted) _then;

/// Create a copy of SittingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = null,}) {
  return _then(SittingSectionSubmitted(
null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SittingState {

 bool get loading; bool get refreshing; SittingDetail? get sitting; Failure? get loadFailure; Failure? get refreshFailure;/// Rows typed here (each as it stands on the phone).
 Map<int, ScoreEntry> get draft;/// The row the pad types into.
 int? get cursor;/// The section shown (`null`: all of the caller's).
 int? get section; bool get onlyLeft; MarksSend get send; Failure? get sendFailure;/// The row the server refused, when it said which.
 int? get refusedStudent; ScoresSaved? get saved;/// Bumped when the pad refuses a key (above the maximum, a third
/// decimal), for the page's haptic and hint.
 int get refusedKeys;/// The last key was refused (the pad says why until the next key).
 bool get keyRefused;/// The section on its way to the Head of Academics.
 int? get submitting; Failure? get submitFailure;/// The section the Head of Academics now has.
 int? get submitted;
/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SittingStateCopyWith<SittingState> get copyWith => _$SittingStateCopyWithImpl<SittingState>(this as SittingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SittingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SittingState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.refreshing, _this.refreshing) || other.refreshing == _this.refreshing)&&(identical(other.sitting, _this.sitting) || other.sitting == _this.sitting)&&(identical(other.loadFailure, _this.loadFailure) || other.loadFailure == _this.loadFailure)&&(identical(other.refreshFailure, _this.refreshFailure) || other.refreshFailure == _this.refreshFailure)&&const DeepCollectionEquality().equals(other.draft, _this.draft)&&(identical(other.cursor, _this.cursor) || other.cursor == _this.cursor)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.onlyLeft, _this.onlyLeft) || other.onlyLeft == _this.onlyLeft)&&(identical(other.send, _this.send) || other.send == _this.send)&&(identical(other.sendFailure, _this.sendFailure) || other.sendFailure == _this.sendFailure)&&(identical(other.refusedStudent, _this.refusedStudent) || other.refusedStudent == _this.refusedStudent)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&(identical(other.refusedKeys, _this.refusedKeys) || other.refusedKeys == _this.refusedKeys)&&(identical(other.keyRefused, _this.keyRefused) || other.keyRefused == _this.keyRefused)&&(identical(other.submitting, _this.submitting) || other.submitting == _this.submitting)&&(identical(other.submitFailure, _this.submitFailure) || other.submitFailure == _this.submitFailure)&&(identical(other.submitted, _this.submitted) || other.submitted == _this.submitted));
}


@override
int get hashCode {
  final _this = this as SittingState;
  return Object.hash(runtimeType,_this.loading,_this.refreshing,_this.sitting,_this.loadFailure,_this.refreshFailure,const DeepCollectionEquality().hash(_this.draft),_this.cursor,_this.section,_this.onlyLeft,_this.send,_this.sendFailure,_this.refusedStudent,_this.saved,_this.refusedKeys,_this.keyRefused,_this.submitting,_this.submitFailure,_this.submitted);
}

@override
String toString() {
  final _this = this as SittingState;
  return 'SittingState(loading: ${_this.loading}, refreshing: ${_this.refreshing}, sitting: ${_this.sitting}, loadFailure: ${_this.loadFailure}, refreshFailure: ${_this.refreshFailure}, draft: ${_this.draft}, cursor: ${_this.cursor}, section: ${_this.section}, onlyLeft: ${_this.onlyLeft}, send: ${_this.send}, sendFailure: ${_this.sendFailure}, refusedStudent: ${_this.refusedStudent}, saved: ${_this.saved}, refusedKeys: ${_this.refusedKeys}, keyRefused: ${_this.keyRefused}, submitting: ${_this.submitting}, submitFailure: ${_this.submitFailure}, submitted: ${_this.submitted})';
}


}

/// @nodoc
abstract mixin class $SittingStateCopyWith<$Res>  {
  factory $SittingStateCopyWith(SittingState value, $Res Function(SittingState) _then) = _$SittingStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool refreshing, SittingDetail? sitting, Failure? loadFailure, Failure? refreshFailure, Map<int, ScoreEntry> draft, int? cursor, int? section, bool onlyLeft, MarksSend send, Failure? sendFailure, int? refusedStudent, ScoresSaved? saved, int refusedKeys, bool keyRefused, int? submitting, Failure? submitFailure, int? submitted
});


$SittingDetailCopyWith<$Res>? get sitting;$FailureCopyWith<$Res>? get loadFailure;$FailureCopyWith<$Res>? get refreshFailure;$FailureCopyWith<$Res>? get sendFailure;$FailureCopyWith<$Res>? get submitFailure;

}
/// @nodoc
class _$SittingStateCopyWithImpl<$Res>
    implements $SittingStateCopyWith<$Res> {
  _$SittingStateCopyWithImpl(this._self, this._then);

  final SittingState _self;
  final $Res Function(SittingState) _then;

/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? refreshing = null,Object? sitting = freezed,Object? loadFailure = freezed,Object? refreshFailure = freezed,Object? draft = null,Object? cursor = freezed,Object? section = freezed,Object? onlyLeft = null,Object? send = null,Object? sendFailure = freezed,Object? refusedStudent = freezed,Object? saved = freezed,Object? refusedKeys = null,Object? keyRefused = null,Object? submitting = freezed,Object? submitFailure = freezed,Object? submitted = freezed,}) {
  return _then(SittingState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,sitting: freezed == sitting ? _self.sitting : sitting // ignore: cast_nullable_to_non_nullable
as SittingDetail?,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refreshFailure: freezed == refreshFailure ? _self.refreshFailure : refreshFailure // ignore: cast_nullable_to_non_nullable
as Failure?,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as Map<int, ScoreEntry>,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as int?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as int?,onlyLeft: null == onlyLeft ? _self.onlyLeft : onlyLeft // ignore: cast_nullable_to_non_nullable
as bool,send: null == send ? _self.send : send // ignore: cast_nullable_to_non_nullable
as MarksSend,sendFailure: freezed == sendFailure ? _self.sendFailure : sendFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refusedStudent: freezed == refusedStudent ? _self.refusedStudent : refusedStudent // ignore: cast_nullable_to_non_nullable
as int?,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as ScoresSaved?,refusedKeys: null == refusedKeys ? _self.refusedKeys : refusedKeys // ignore: cast_nullable_to_non_nullable
as int,keyRefused: null == keyRefused ? _self.keyRefused : keyRefused // ignore: cast_nullable_to_non_nullable
as bool,submitting: freezed == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as int?,submitFailure: freezed == submitFailure ? _self.submitFailure : submitFailure // ignore: cast_nullable_to_non_nullable
as Failure?,submitted: freezed == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SittingDetailCopyWith<$Res>? get sitting {
    if (_self.sitting == null) {
    return null;
  }

  return $SittingDetailCopyWith<$Res>(_self.sitting!, (value) {
    return _then(_self.copyWith(sitting: value));
  });
}/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get loadFailure {
    if (_self.loadFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.loadFailure!, (value) {
    return _then(_self.copyWith(loadFailure: value));
  });
}/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get refreshFailure {
    if (_self.refreshFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.refreshFailure!, (value) {
    return _then(_self.copyWith(refreshFailure: value));
  });
}/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get sendFailure {
    if (_self.sendFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.sendFailure!, (value) {
    return _then(_self.copyWith(sendFailure: value));
  });
}/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get submitFailure {
    if (_self.submitFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.submitFailure!, (value) {
    return _then(_self.copyWith(submitFailure: value));
  });
}
}


/// Adds pattern-matching-related methods to [SittingState].
extension SittingStatePatterns on SittingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SittingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SittingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SittingState value)  $default,){
final _that = this;
switch (_that) {
case _SittingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SittingState value)?  $default,){
final _that = this;
switch (_that) {
case _SittingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool refreshing,  SittingDetail? sitting,  Failure? loadFailure,  Failure? refreshFailure,  Map<int, ScoreEntry> draft,  int? cursor,  int? section,  bool onlyLeft,  MarksSend send,  Failure? sendFailure,  int? refusedStudent,  ScoresSaved? saved,  int refusedKeys,  bool keyRefused,  int? submitting,  Failure? submitFailure,  int? submitted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SittingState() when $default != null:
return $default(_that.loading,_that.refreshing,_that.sitting,_that.loadFailure,_that.refreshFailure,_that.draft,_that.cursor,_that.section,_that.onlyLeft,_that.send,_that.sendFailure,_that.refusedStudent,_that.saved,_that.refusedKeys,_that.keyRefused,_that.submitting,_that.submitFailure,_that.submitted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool refreshing,  SittingDetail? sitting,  Failure? loadFailure,  Failure? refreshFailure,  Map<int, ScoreEntry> draft,  int? cursor,  int? section,  bool onlyLeft,  MarksSend send,  Failure? sendFailure,  int? refusedStudent,  ScoresSaved? saved,  int refusedKeys,  bool keyRefused,  int? submitting,  Failure? submitFailure,  int? submitted)  $default,) {final _that = this;
switch (_that) {
case _SittingState():
return $default(_that.loading,_that.refreshing,_that.sitting,_that.loadFailure,_that.refreshFailure,_that.draft,_that.cursor,_that.section,_that.onlyLeft,_that.send,_that.sendFailure,_that.refusedStudent,_that.saved,_that.refusedKeys,_that.keyRefused,_that.submitting,_that.submitFailure,_that.submitted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool refreshing,  SittingDetail? sitting,  Failure? loadFailure,  Failure? refreshFailure,  Map<int, ScoreEntry> draft,  int? cursor,  int? section,  bool onlyLeft,  MarksSend send,  Failure? sendFailure,  int? refusedStudent,  ScoresSaved? saved,  int refusedKeys,  bool keyRefused,  int? submitting,  Failure? submitFailure,  int? submitted)?  $default,) {final _that = this;
switch (_that) {
case _SittingState() when $default != null:
return $default(_that.loading,_that.refreshing,_that.sitting,_that.loadFailure,_that.refreshFailure,_that.draft,_that.cursor,_that.section,_that.onlyLeft,_that.send,_that.sendFailure,_that.refusedStudent,_that.saved,_that.refusedKeys,_that.keyRefused,_that.submitting,_that.submitFailure,_that.submitted);case _:
  return null;

}
}

}

/// @nodoc


class _SittingState extends SittingState {
  const _SittingState({this.loading = true, this.refreshing = false, this.sitting, this.loadFailure, this.refreshFailure,  Map<int, ScoreEntry> draft = const <int, ScoreEntry>{}, this.cursor, this.section, this.onlyLeft = false, this.send = MarksSend.idle, this.sendFailure, this.refusedStudent, this.saved, this.refusedKeys = 0, this.keyRefused = false, this.submitting, this.submitFailure, this.submitted}): _draft = draft,super._();
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool refreshing;
@override final  SittingDetail? sitting;
@override final  Failure? loadFailure;
@override final  Failure? refreshFailure;
/// Rows typed here (each as it stands on the phone).
 final  Map<int, ScoreEntry> _draft;
/// Rows typed here (each as it stands on the phone).
@override@JsonKey() Map<int, ScoreEntry> get draft {
  if (_draft is EqualUnmodifiableMapView) return _draft;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_draft);
}

/// The row the pad types into.
@override final  int? cursor;
/// The section shown (`null`: all of the caller's).
@override final  int? section;
@override@JsonKey() final  bool onlyLeft;
@override@JsonKey() final  MarksSend send;
@override final  Failure? sendFailure;
/// The row the server refused, when it said which.
@override final  int? refusedStudent;
@override final  ScoresSaved? saved;
/// Bumped when the pad refuses a key (above the maximum, a third
/// decimal), for the page's haptic and hint.
@override@JsonKey() final  int refusedKeys;
/// The last key was refused (the pad says why until the next key).
@override@JsonKey() final  bool keyRefused;
/// The section on its way to the Head of Academics.
@override final  int? submitting;
@override final  Failure? submitFailure;
/// The section the Head of Academics now has.
@override final  int? submitted;

/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SittingStateCopyWith<_SittingState> get copyWith => __$SittingStateCopyWithImpl<_SittingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SittingState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.sitting, sitting) || other.sitting == sitting)&&(identical(other.loadFailure, loadFailure) || other.loadFailure == loadFailure)&&(identical(other.refreshFailure, refreshFailure) || other.refreshFailure == refreshFailure)&&const DeepCollectionEquality().equals(other.draft, _draft)&&(identical(other.cursor, cursor) || other.cursor == cursor)&&(identical(other.section, section) || other.section == section)&&(identical(other.onlyLeft, onlyLeft) || other.onlyLeft == onlyLeft)&&(identical(other.send, send) || other.send == send)&&(identical(other.sendFailure, sendFailure) || other.sendFailure == sendFailure)&&(identical(other.refusedStudent, refusedStudent) || other.refusedStudent == refusedStudent)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.refusedKeys, refusedKeys) || other.refusedKeys == refusedKeys)&&(identical(other.keyRefused, keyRefused) || other.keyRefused == keyRefused)&&(identical(other.submitting, submitting) || other.submitting == submitting)&&(identical(other.submitFailure, submitFailure) || other.submitFailure == submitFailure)&&(identical(other.submitted, submitted) || other.submitted == submitted));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loading,refreshing,sitting,loadFailure,refreshFailure,const DeepCollectionEquality().hash(_draft),cursor,section,onlyLeft,send,sendFailure,refusedStudent,saved,refusedKeys,keyRefused,submitting,submitFailure,submitted);
}

@override
String toString() {
    return 'SittingState(loading: $loading, refreshing: $refreshing, sitting: $sitting, loadFailure: $loadFailure, refreshFailure: $refreshFailure, draft: $draft, cursor: $cursor, section: $section, onlyLeft: $onlyLeft, send: $send, sendFailure: $sendFailure, refusedStudent: $refusedStudent, saved: $saved, refusedKeys: $refusedKeys, keyRefused: $keyRefused, submitting: $submitting, submitFailure: $submitFailure, submitted: $submitted)';
}


}

/// @nodoc
abstract mixin class _$SittingStateCopyWith<$Res> implements $SittingStateCopyWith<$Res> {
  factory _$SittingStateCopyWith(_SittingState value, $Res Function(_SittingState) _then) = __$SittingStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool refreshing, SittingDetail? sitting, Failure? loadFailure, Failure? refreshFailure, Map<int, ScoreEntry> draft, int? cursor, int? section, bool onlyLeft, MarksSend send, Failure? sendFailure, int? refusedStudent, ScoresSaved? saved, int refusedKeys, bool keyRefused, int? submitting, Failure? submitFailure, int? submitted
});


@override $SittingDetailCopyWith<$Res>? get sitting;@override $FailureCopyWith<$Res>? get loadFailure;@override $FailureCopyWith<$Res>? get refreshFailure;@override $FailureCopyWith<$Res>? get sendFailure;@override $FailureCopyWith<$Res>? get submitFailure;

}
/// @nodoc
class __$SittingStateCopyWithImpl<$Res>
    implements _$SittingStateCopyWith<$Res> {
  __$SittingStateCopyWithImpl(this._self, this._then);

  final _SittingState _self;
  final $Res Function(_SittingState) _then;

/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? refreshing = null,Object? sitting = freezed,Object? loadFailure = freezed,Object? refreshFailure = freezed,Object? draft = null,Object? cursor = freezed,Object? section = freezed,Object? onlyLeft = null,Object? send = null,Object? sendFailure = freezed,Object? refusedStudent = freezed,Object? saved = freezed,Object? refusedKeys = null,Object? keyRefused = null,Object? submitting = freezed,Object? submitFailure = freezed,Object? submitted = freezed,}) {
  return _then(_SittingState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,sitting: freezed == sitting ? _self.sitting : sitting // ignore: cast_nullable_to_non_nullable
as SittingDetail?,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refreshFailure: freezed == refreshFailure ? _self.refreshFailure : refreshFailure // ignore: cast_nullable_to_non_nullable
as Failure?,draft: null == draft ? _self._draft : draft // ignore: cast_nullable_to_non_nullable
as Map<int, ScoreEntry>,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as int?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as int?,onlyLeft: null == onlyLeft ? _self.onlyLeft : onlyLeft // ignore: cast_nullable_to_non_nullable
as bool,send: null == send ? _self.send : send // ignore: cast_nullable_to_non_nullable
as MarksSend,sendFailure: freezed == sendFailure ? _self.sendFailure : sendFailure // ignore: cast_nullable_to_non_nullable
as Failure?,refusedStudent: freezed == refusedStudent ? _self.refusedStudent : refusedStudent // ignore: cast_nullable_to_non_nullable
as int?,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as ScoresSaved?,refusedKeys: null == refusedKeys ? _self.refusedKeys : refusedKeys // ignore: cast_nullable_to_non_nullable
as int,keyRefused: null == keyRefused ? _self.keyRefused : keyRefused // ignore: cast_nullable_to_non_nullable
as bool,submitting: freezed == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as int?,submitFailure: freezed == submitFailure ? _self.submitFailure : submitFailure // ignore: cast_nullable_to_non_nullable
as Failure?,submitted: freezed == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SittingDetailCopyWith<$Res>? get sitting {
    if (_self.sitting == null) {
    return null;
  }

  return $SittingDetailCopyWith<$Res>(_self.sitting!, (value) {
    return _then(_self.copyWith(sitting: value));
  });
}/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get loadFailure {
    if (_self.loadFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.loadFailure!, (value) {
    return _then(_self.copyWith(loadFailure: value));
  });
}/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get refreshFailure {
    if (_self.refreshFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.refreshFailure!, (value) {
    return _then(_self.copyWith(refreshFailure: value));
  });
}/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get sendFailure {
    if (_self.sendFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.sendFailure!, (value) {
    return _then(_self.copyWith(sendFailure: value));
  });
}/// Create a copy of SittingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get submitFailure {
    if (_self.submitFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.submitFailure!, (value) {
    return _then(_self.copyWith(submitFailure: value));
  });
}
}

// dart format on
