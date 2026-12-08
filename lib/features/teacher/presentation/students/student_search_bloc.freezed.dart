// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StudentSearchEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentSearchEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StudentSearchEvent()';
}


}

/// @nodoc
class $StudentSearchEventCopyWith<$Res>  {
$StudentSearchEventCopyWith(StudentSearchEvent _, $Res Function(StudentSearchEvent) __);
}


/// Adds pattern-matching-related methods to [StudentSearchEvent].
extension StudentSearchEventPatterns on StudentSearchEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StudentSearchStarted value)?  started,TResult Function( StudentSearchQueryChanged value)?  queryChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StudentSearchStarted() when started != null:
return started(_that);case StudentSearchQueryChanged() when queryChanged != null:
return queryChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StudentSearchStarted value)  started,required TResult Function( StudentSearchQueryChanged value)  queryChanged,}){
final _that = this;
switch (_that) {
case StudentSearchStarted():
return started(_that);case StudentSearchQueryChanged():
return queryChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StudentSearchStarted value)?  started,TResult? Function( StudentSearchQueryChanged value)?  queryChanged,}){
final _that = this;
switch (_that) {
case StudentSearchStarted() when started != null:
return started(_that);case StudentSearchQueryChanged() when queryChanged != null:
return queryChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String query)?  queryChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StudentSearchStarted() when started != null:
return started();case StudentSearchQueryChanged() when queryChanged != null:
return queryChanged(_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String query)  queryChanged,}) {final _that = this;
switch (_that) {
case StudentSearchStarted():
return started();case StudentSearchQueryChanged():
return queryChanged(_that.query);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String query)?  queryChanged,}) {final _that = this;
switch (_that) {
case StudentSearchStarted() when started != null:
return started();case StudentSearchQueryChanged() when queryChanged != null:
return queryChanged(_that.query);case _:
  return null;

}
}

}

/// @nodoc


class StudentSearchStarted implements StudentSearchEvent {
  const StudentSearchStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentSearchStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StudentSearchEvent.started()';
}


}




/// @nodoc


class StudentSearchQueryChanged implements StudentSearchEvent {
  const StudentSearchQueryChanged(this.query);
  

 final  String query;

/// Create a copy of StudentSearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentSearchQueryChangedCopyWith<StudentSearchQueryChanged> get copyWith => _$StudentSearchQueryChangedCopyWithImpl<StudentSearchQueryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentSearchQueryChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'StudentSearchEvent.queryChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $StudentSearchQueryChangedCopyWith<$Res> implements $StudentSearchEventCopyWith<$Res> {
  factory $StudentSearchQueryChangedCopyWith(StudentSearchQueryChanged value, $Res Function(StudentSearchQueryChanged) _then) = _$StudentSearchQueryChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$StudentSearchQueryChangedCopyWithImpl<$Res>
    implements $StudentSearchQueryChangedCopyWith<$Res> {
  _$StudentSearchQueryChangedCopyWithImpl(this._self, this._then);

  final StudentSearchQueryChanged _self;
  final $Res Function(StudentSearchQueryChanged) _then;

/// Create a copy of StudentSearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(StudentSearchQueryChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$StudentSearchState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentSearchState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StudentSearchState()';
}


}

/// @nodoc
class $StudentSearchStateCopyWith<$Res>  {
$StudentSearchStateCopyWith(StudentSearchState _, $Res Function(StudentSearchState) __);
}


/// Adds pattern-matching-related methods to [StudentSearchState].
extension StudentSearchStatePatterns on StudentSearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StudentSearchLoading value)?  loading,TResult Function( StudentSearchResults value)?  results,TResult Function( StudentSearchFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StudentSearchLoading() when loading != null:
return loading(_that);case StudentSearchResults() when results != null:
return results(_that);case StudentSearchFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StudentSearchLoading value)  loading,required TResult Function( StudentSearchResults value)  results,required TResult Function( StudentSearchFailed value)  failed,}){
final _that = this;
switch (_that) {
case StudentSearchLoading():
return loading(_that);case StudentSearchResults():
return results(_that);case StudentSearchFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StudentSearchLoading value)?  loading,TResult? Function( StudentSearchResults value)?  results,TResult? Function( StudentSearchFailed value)?  failed,}){
final _that = this;
switch (_that) {
case StudentSearchLoading() when loading != null:
return loading(_that);case StudentSearchResults() when results != null:
return results(_that);case StudentSearchFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( String query,  List<StudentHit> hits)?  results,TResult Function( String query,  Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StudentSearchLoading() when loading != null:
return loading();case StudentSearchResults() when results != null:
return results(_that.query,_that.hits);case StudentSearchFailed() when failed != null:
return failed(_that.query,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( String query,  List<StudentHit> hits)  results,required TResult Function( String query,  Failure failure)  failed,}) {final _that = this;
switch (_that) {
case StudentSearchLoading():
return loading();case StudentSearchResults():
return results(_that.query,_that.hits);case StudentSearchFailed():
return failed(_that.query,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( String query,  List<StudentHit> hits)?  results,TResult? Function( String query,  Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case StudentSearchLoading() when loading != null:
return loading();case StudentSearchResults() when results != null:
return results(_that.query,_that.hits);case StudentSearchFailed() when failed != null:
return failed(_that.query,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class StudentSearchLoading implements StudentSearchState {
  const StudentSearchLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentSearchLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StudentSearchState.loading()';
}


}




/// @nodoc


class StudentSearchResults implements StudentSearchState {
  const StudentSearchResults(this.query,  List<StudentHit> hits): _hits = hits;
  

 final  String query;
 final  List<StudentHit> _hits;
 List<StudentHit> get hits {
  if (_hits is EqualUnmodifiableListView) return _hits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hits);
}


/// Create a copy of StudentSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentSearchResultsCopyWith<StudentSearchResults> get copyWith => _$StudentSearchResultsCopyWithImpl<StudentSearchResults>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentSearchResults&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.hits, _hits));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_hits));
}

@override
String toString() {
    return 'StudentSearchState.results(query: $query, hits: $hits)';
}


}

/// @nodoc
abstract mixin class $StudentSearchResultsCopyWith<$Res> implements $StudentSearchStateCopyWith<$Res> {
  factory $StudentSearchResultsCopyWith(StudentSearchResults value, $Res Function(StudentSearchResults) _then) = _$StudentSearchResultsCopyWithImpl;
@useResult
$Res call({
 String query, List<StudentHit> hits
});




}
/// @nodoc
class _$StudentSearchResultsCopyWithImpl<$Res>
    implements $StudentSearchResultsCopyWith<$Res> {
  _$StudentSearchResultsCopyWithImpl(this._self, this._then);

  final StudentSearchResults _self;
  final $Res Function(StudentSearchResults) _then;

/// Create a copy of StudentSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,Object? hits = null,}) {
  return _then(StudentSearchResults(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,null == hits ? _self._hits : hits // ignore: cast_nullable_to_non_nullable
as List<StudentHit>,
  ));
}


}

/// @nodoc


class StudentSearchFailed implements StudentSearchState {
  const StudentSearchFailed(this.query, this.failure);
  

 final  String query;
 final  Failure failure;

/// Create a copy of StudentSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentSearchFailedCopyWith<StudentSearchFailed> get copyWith => _$StudentSearchFailedCopyWithImpl<StudentSearchFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentSearchFailed&&(identical(other.query, query) || other.query == query)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,failure);
}

@override
String toString() {
    return 'StudentSearchState.failed(query: $query, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $StudentSearchFailedCopyWith<$Res> implements $StudentSearchStateCopyWith<$Res> {
  factory $StudentSearchFailedCopyWith(StudentSearchFailed value, $Res Function(StudentSearchFailed) _then) = _$StudentSearchFailedCopyWithImpl;
@useResult
$Res call({
 String query, Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$StudentSearchFailedCopyWithImpl<$Res>
    implements $StudentSearchFailedCopyWith<$Res> {
  _$StudentSearchFailedCopyWithImpl(this._self, this._then);

  final StudentSearchFailed _self;
  final $Res Function(StudentSearchFailed) _then;

/// Create a copy of StudentSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,Object? failure = null,}) {
  return _then(StudentSearchFailed(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of StudentSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
