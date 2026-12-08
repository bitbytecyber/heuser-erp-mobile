// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'homework_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeworkEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeworkEvent()';
}


}

/// @nodoc
class $HomeworkEventCopyWith<$Res>  {
$HomeworkEventCopyWith(HomeworkEvent _, $Res Function(HomeworkEvent) __);
}


/// Adds pattern-matching-related methods to [HomeworkEvent].
extension HomeworkEventPatterns on HomeworkEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HomeworkStarted value)?  started,TResult Function( HomeworkRefreshed value)?  refreshed,TResult Function( HomeworkHandedIn value)?  handedIn,TResult Function( HomeworkTabChanged value)?  tabChanged,TResult Function( HomeworkSubjectChanged value)?  subjectChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HomeworkStarted() when started != null:
return started(_that);case HomeworkRefreshed() when refreshed != null:
return refreshed(_that);case HomeworkHandedIn() when handedIn != null:
return handedIn(_that);case HomeworkTabChanged() when tabChanged != null:
return tabChanged(_that);case HomeworkSubjectChanged() when subjectChanged != null:
return subjectChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HomeworkStarted value)  started,required TResult Function( HomeworkRefreshed value)  refreshed,required TResult Function( HomeworkHandedIn value)  handedIn,required TResult Function( HomeworkTabChanged value)  tabChanged,required TResult Function( HomeworkSubjectChanged value)  subjectChanged,}){
final _that = this;
switch (_that) {
case HomeworkStarted():
return started(_that);case HomeworkRefreshed():
return refreshed(_that);case HomeworkHandedIn():
return handedIn(_that);case HomeworkTabChanged():
return tabChanged(_that);case HomeworkSubjectChanged():
return subjectChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HomeworkStarted value)?  started,TResult? Function( HomeworkRefreshed value)?  refreshed,TResult? Function( HomeworkHandedIn value)?  handedIn,TResult? Function( HomeworkTabChanged value)?  tabChanged,TResult? Function( HomeworkSubjectChanged value)?  subjectChanged,}){
final _that = this;
switch (_that) {
case HomeworkStarted() when started != null:
return started(_that);case HomeworkRefreshed() when refreshed != null:
return refreshed(_that);case HomeworkHandedIn() when handedIn != null:
return handedIn(_that);case HomeworkTabChanged() when tabChanged != null:
return tabChanged(_that);case HomeworkSubjectChanged() when subjectChanged != null:
return subjectChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( HomeworkItem item)?  handedIn,TResult Function( HomeworkFilter tab)?  tabChanged,TResult Function( int? course)?  subjectChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HomeworkStarted() when started != null:
return started();case HomeworkRefreshed() when refreshed != null:
return refreshed();case HomeworkHandedIn() when handedIn != null:
return handedIn(_that.item);case HomeworkTabChanged() when tabChanged != null:
return tabChanged(_that.tab);case HomeworkSubjectChanged() when subjectChanged != null:
return subjectChanged(_that.course);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( HomeworkItem item)  handedIn,required TResult Function( HomeworkFilter tab)  tabChanged,required TResult Function( int? course)  subjectChanged,}) {final _that = this;
switch (_that) {
case HomeworkStarted():
return started();case HomeworkRefreshed():
return refreshed();case HomeworkHandedIn():
return handedIn(_that.item);case HomeworkTabChanged():
return tabChanged(_that.tab);case HomeworkSubjectChanged():
return subjectChanged(_that.course);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( HomeworkItem item)?  handedIn,TResult? Function( HomeworkFilter tab)?  tabChanged,TResult? Function( int? course)?  subjectChanged,}) {final _that = this;
switch (_that) {
case HomeworkStarted() when started != null:
return started();case HomeworkRefreshed() when refreshed != null:
return refreshed();case HomeworkHandedIn() when handedIn != null:
return handedIn(_that.item);case HomeworkTabChanged() when tabChanged != null:
return tabChanged(_that.tab);case HomeworkSubjectChanged() when subjectChanged != null:
return subjectChanged(_that.course);case _:
  return null;

}
}

}

/// @nodoc


class HomeworkStarted implements HomeworkEvent {
  const HomeworkStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeworkEvent.started()';
}


}




/// @nodoc


class HomeworkRefreshed implements HomeworkEvent {
  const HomeworkRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeworkEvent.refreshed()';
}


}




/// @nodoc


class HomeworkHandedIn implements HomeworkEvent {
  const HomeworkHandedIn(this.item);
  

 final  HomeworkItem item;

/// Create a copy of HomeworkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkHandedInCopyWith<HomeworkHandedIn> get copyWith => _$HomeworkHandedInCopyWithImpl<HomeworkHandedIn>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkHandedIn&&(identical(other.item, item) || other.item == item));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item);
}

@override
String toString() {
    return 'HomeworkEvent.handedIn(item: $item)';
}


}

/// @nodoc
abstract mixin class $HomeworkHandedInCopyWith<$Res> implements $HomeworkEventCopyWith<$Res> {
  factory $HomeworkHandedInCopyWith(HomeworkHandedIn value, $Res Function(HomeworkHandedIn) _then) = _$HomeworkHandedInCopyWithImpl;
@useResult
$Res call({
 HomeworkItem item
});


$HomeworkItemCopyWith<$Res> get item;

}
/// @nodoc
class _$HomeworkHandedInCopyWithImpl<$Res>
    implements $HomeworkHandedInCopyWith<$Res> {
  _$HomeworkHandedInCopyWithImpl(this._self, this._then);

  final HomeworkHandedIn _self;
  final $Res Function(HomeworkHandedIn) _then;

/// Create a copy of HomeworkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? item = null,}) {
  return _then(HomeworkHandedIn(
null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as HomeworkItem,
  ));
}

/// Create a copy of HomeworkEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkItemCopyWith<$Res> get item {
  
  return $HomeworkItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc


class HomeworkTabChanged implements HomeworkEvent {
  const HomeworkTabChanged(this.tab);
  

 final  HomeworkFilter tab;

/// Create a copy of HomeworkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkTabChangedCopyWith<HomeworkTabChanged> get copyWith => _$HomeworkTabChangedCopyWithImpl<HomeworkTabChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkTabChanged&&(identical(other.tab, tab) || other.tab == tab));
}


@override
int get hashCode {
    return Object.hash(runtimeType,tab);
}

@override
String toString() {
    return 'HomeworkEvent.tabChanged(tab: $tab)';
}


}

/// @nodoc
abstract mixin class $HomeworkTabChangedCopyWith<$Res> implements $HomeworkEventCopyWith<$Res> {
  factory $HomeworkTabChangedCopyWith(HomeworkTabChanged value, $Res Function(HomeworkTabChanged) _then) = _$HomeworkTabChangedCopyWithImpl;
@useResult
$Res call({
 HomeworkFilter tab
});




}
/// @nodoc
class _$HomeworkTabChangedCopyWithImpl<$Res>
    implements $HomeworkTabChangedCopyWith<$Res> {
  _$HomeworkTabChangedCopyWithImpl(this._self, this._then);

  final HomeworkTabChanged _self;
  final $Res Function(HomeworkTabChanged) _then;

/// Create a copy of HomeworkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tab = null,}) {
  return _then(HomeworkTabChanged(
null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as HomeworkFilter,
  ));
}


}

/// @nodoc


class HomeworkSubjectChanged implements HomeworkEvent {
  const HomeworkSubjectChanged(this.course);
  

 final  int? course;

/// Create a copy of HomeworkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkSubjectChangedCopyWith<HomeworkSubjectChanged> get copyWith => _$HomeworkSubjectChangedCopyWithImpl<HomeworkSubjectChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkSubjectChanged&&(identical(other.course, course) || other.course == course));
}


@override
int get hashCode {
    return Object.hash(runtimeType,course);
}

@override
String toString() {
    return 'HomeworkEvent.subjectChanged(course: $course)';
}


}

/// @nodoc
abstract mixin class $HomeworkSubjectChangedCopyWith<$Res> implements $HomeworkEventCopyWith<$Res> {
  factory $HomeworkSubjectChangedCopyWith(HomeworkSubjectChanged value, $Res Function(HomeworkSubjectChanged) _then) = _$HomeworkSubjectChangedCopyWithImpl;
@useResult
$Res call({
 int? course
});




}
/// @nodoc
class _$HomeworkSubjectChangedCopyWithImpl<$Res>
    implements $HomeworkSubjectChangedCopyWith<$Res> {
  _$HomeworkSubjectChangedCopyWithImpl(this._self, this._then);

  final HomeworkSubjectChanged _self;
  final $Res Function(HomeworkSubjectChanged) _then;

/// Create a copy of HomeworkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? course = freezed,}) {
  return _then(HomeworkSubjectChanged(
freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$HomeworkState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeworkState()';
}


}

/// @nodoc
class $HomeworkStateCopyWith<$Res>  {
$HomeworkStateCopyWith(HomeworkState _, $Res Function(HomeworkState) __);
}


/// Adds pattern-matching-related methods to [HomeworkState].
extension HomeworkStatePatterns on HomeworkState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HomeworkLoading value)?  loading,TResult Function( HomeworkReady value)?  ready,TResult Function( HomeworkFailed value)?  failure,TResult Function( HomeworkRestricted value)?  restricted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HomeworkLoading() when loading != null:
return loading(_that);case HomeworkReady() when ready != null:
return ready(_that);case HomeworkFailed() when failure != null:
return failure(_that);case HomeworkRestricted() when restricted != null:
return restricted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HomeworkLoading value)  loading,required TResult Function( HomeworkReady value)  ready,required TResult Function( HomeworkFailed value)  failure,required TResult Function( HomeworkRestricted value)  restricted,}){
final _that = this;
switch (_that) {
case HomeworkLoading():
return loading(_that);case HomeworkReady():
return ready(_that);case HomeworkFailed():
return failure(_that);case HomeworkRestricted():
return restricted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HomeworkLoading value)?  loading,TResult? Function( HomeworkReady value)?  ready,TResult? Function( HomeworkFailed value)?  failure,TResult? Function( HomeworkRestricted value)?  restricted,}){
final _that = this;
switch (_that) {
case HomeworkLoading() when loading != null:
return loading(_that);case HomeworkReady() when ready != null:
return ready(_that);case HomeworkFailed() when failure != null:
return failure(_that);case HomeworkRestricted() when restricted != null:
return restricted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( HomeworkList list,  HomeworkFilter tab,  int? course,  bool refreshing,  Failure? failure)?  ready,TResult Function( Failure failure)?  failure,TResult Function( Restriction restriction)?  restricted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HomeworkLoading() when loading != null:
return loading();case HomeworkReady() when ready != null:
return ready(_that.list,_that.tab,_that.course,_that.refreshing,_that.failure);case HomeworkFailed() when failure != null:
return failure(_that.failure);case HomeworkRestricted() when restricted != null:
return restricted(_that.restriction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( HomeworkList list,  HomeworkFilter tab,  int? course,  bool refreshing,  Failure? failure)  ready,required TResult Function( Failure failure)  failure,required TResult Function( Restriction restriction)  restricted,}) {final _that = this;
switch (_that) {
case HomeworkLoading():
return loading();case HomeworkReady():
return ready(_that.list,_that.tab,_that.course,_that.refreshing,_that.failure);case HomeworkFailed():
return failure(_that.failure);case HomeworkRestricted():
return restricted(_that.restriction);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( HomeworkList list,  HomeworkFilter tab,  int? course,  bool refreshing,  Failure? failure)?  ready,TResult? Function( Failure failure)?  failure,TResult? Function( Restriction restriction)?  restricted,}) {final _that = this;
switch (_that) {
case HomeworkLoading() when loading != null:
return loading();case HomeworkReady() when ready != null:
return ready(_that.list,_that.tab,_that.course,_that.refreshing,_that.failure);case HomeworkFailed() when failure != null:
return failure(_that.failure);case HomeworkRestricted() when restricted != null:
return restricted(_that.restriction);case _:
  return null;

}
}

}

/// @nodoc


class HomeworkLoading implements HomeworkState {
  const HomeworkLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeworkState.loading()';
}


}




/// @nodoc


class HomeworkReady implements HomeworkState {
  const HomeworkReady({required this.list, this.tab = HomeworkFilter.toDo, this.course, this.refreshing = false, this.failure});
  

 final  HomeworkList list;
@JsonKey() final  HomeworkFilter tab;
 final  int? course;
@JsonKey() final  bool refreshing;
 final  Failure? failure;

/// Create a copy of HomeworkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkReadyCopyWith<HomeworkReady> get copyWith => _$HomeworkReadyCopyWithImpl<HomeworkReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkReady&&(identical(other.list, list) || other.list == list)&&(identical(other.tab, tab) || other.tab == tab)&&(identical(other.course, course) || other.course == course)&&(identical(other.refreshing, refreshing) || other.refreshing == refreshing)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,list,tab,course,refreshing,failure);
}

@override
String toString() {
    return 'HomeworkState.ready(list: $list, tab: $tab, course: $course, refreshing: $refreshing, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $HomeworkReadyCopyWith<$Res> implements $HomeworkStateCopyWith<$Res> {
  factory $HomeworkReadyCopyWith(HomeworkReady value, $Res Function(HomeworkReady) _then) = _$HomeworkReadyCopyWithImpl;
@useResult
$Res call({
 HomeworkList list, HomeworkFilter tab, int? course, bool refreshing, Failure? failure
});


$HomeworkListCopyWith<$Res> get list;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$HomeworkReadyCopyWithImpl<$Res>
    implements $HomeworkReadyCopyWith<$Res> {
  _$HomeworkReadyCopyWithImpl(this._self, this._then);

  final HomeworkReady _self;
  final $Res Function(HomeworkReady) _then;

/// Create a copy of HomeworkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? list = null,Object? tab = null,Object? course = freezed,Object? refreshing = null,Object? failure = freezed,}) {
  return _then(HomeworkReady(
list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as HomeworkList,tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as HomeworkFilter,course: freezed == course ? _self.course : course // ignore: cast_nullable_to_non_nullable
as int?,refreshing: null == refreshing ? _self.refreshing : refreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of HomeworkState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkListCopyWith<$Res> get list {
  
  return $HomeworkListCopyWith<$Res>(_self.list, (value) {
    return _then(_self.copyWith(list: value));
  });
}/// Create a copy of HomeworkState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class HomeworkFailed implements HomeworkState {
  const HomeworkFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of HomeworkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkFailedCopyWith<HomeworkFailed> get copyWith => _$HomeworkFailedCopyWithImpl<HomeworkFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'HomeworkState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $HomeworkFailedCopyWith<$Res> implements $HomeworkStateCopyWith<$Res> {
  factory $HomeworkFailedCopyWith(HomeworkFailed value, $Res Function(HomeworkFailed) _then) = _$HomeworkFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$HomeworkFailedCopyWithImpl<$Res>
    implements $HomeworkFailedCopyWith<$Res> {
  _$HomeworkFailedCopyWithImpl(this._self, this._then);

  final HomeworkFailed _self;
  final $Res Function(HomeworkFailed) _then;

/// Create a copy of HomeworkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(HomeworkFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of HomeworkState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class HomeworkRestricted implements HomeworkState {
  const HomeworkRestricted(this.restriction);
  

 final  Restriction restriction;

/// Create a copy of HomeworkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkRestrictedCopyWith<HomeworkRestricted> get copyWith => _$HomeworkRestrictedCopyWithImpl<HomeworkRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkRestricted&&(identical(other.restriction, restriction) || other.restriction == restriction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,restriction);
}

@override
String toString() {
    return 'HomeworkState.restricted(restriction: $restriction)';
}


}

/// @nodoc
abstract mixin class $HomeworkRestrictedCopyWith<$Res> implements $HomeworkStateCopyWith<$Res> {
  factory $HomeworkRestrictedCopyWith(HomeworkRestricted value, $Res Function(HomeworkRestricted) _then) = _$HomeworkRestrictedCopyWithImpl;
@useResult
$Res call({
 Restriction restriction
});


$RestrictionCopyWith<$Res> get restriction;

}
/// @nodoc
class _$HomeworkRestrictedCopyWithImpl<$Res>
    implements $HomeworkRestrictedCopyWith<$Res> {
  _$HomeworkRestrictedCopyWithImpl(this._self, this._then);

  final HomeworkRestricted _self;
  final $Res Function(HomeworkRestricted) _then;

/// Create a copy of HomeworkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? restriction = null,}) {
  return _then(HomeworkRestricted(
null == restriction ? _self.restriction : restriction // ignore: cast_nullable_to_non_nullable
as Restriction,
  ));
}

/// Create a copy of HomeworkState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RestrictionCopyWith<$Res> get restriction {
  
  return $RestrictionCopyWith<$Res>(_self.restriction, (value) {
    return _then(_self.copyWith(restriction: value));
  });
}
}

// dart format on
