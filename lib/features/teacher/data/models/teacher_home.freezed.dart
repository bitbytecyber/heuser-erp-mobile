// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_home.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeacherHome {

 String get day; TeachingContext get context; List<MyClass> get classes; MyClass? get nextClass; SessionsDay? get registers; HomeworkBoard? get homework; QuestionSummary? get questions;
/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeacherHomeCopyWith<TeacherHome> get copyWith => _$TeacherHomeCopyWithImpl<TeacherHome>(this as TeacherHome, _$identity);

  /// Serializes this TeacherHome to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TeacherHome;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherHome&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.context, _this.context) || other.context == _this.context)&&const DeepCollectionEquality().equals(other.classes, _this.classes)&&(identical(other.nextClass, _this.nextClass) || other.nextClass == _this.nextClass)&&(identical(other.registers, _this.registers) || other.registers == _this.registers)&&(identical(other.homework, _this.homework) || other.homework == _this.homework)&&(identical(other.questions, _this.questions) || other.questions == _this.questions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TeacherHome;
  return Object.hash(runtimeType,_this.day,_this.context,const DeepCollectionEquality().hash(_this.classes),_this.nextClass,_this.registers,_this.homework,_this.questions);
}

@override
String toString() {
  final _this = this as TeacherHome;
  return 'TeacherHome(day: ${_this.day}, context: ${_this.context}, classes: ${_this.classes}, nextClass: ${_this.nextClass}, registers: ${_this.registers}, homework: ${_this.homework}, questions: ${_this.questions})';
}


}

/// @nodoc
abstract mixin class $TeacherHomeCopyWith<$Res>  {
  factory $TeacherHomeCopyWith(TeacherHome value, $Res Function(TeacherHome) _then) = _$TeacherHomeCopyWithImpl;
@useResult
$Res call({
 String day, TeachingContext context, List<MyClass> classes, MyClass? nextClass, SessionsDay? registers, HomeworkBoard? homework, QuestionSummary? questions
});


$TeachingContextCopyWith<$Res> get context;$MyClassCopyWith<$Res>? get nextClass;$SessionsDayCopyWith<$Res>? get registers;$HomeworkBoardCopyWith<$Res>? get homework;$QuestionSummaryCopyWith<$Res>? get questions;

}
/// @nodoc
class _$TeacherHomeCopyWithImpl<$Res>
    implements $TeacherHomeCopyWith<$Res> {
  _$TeacherHomeCopyWithImpl(this._self, this._then);

  final TeacherHome _self;
  final $Res Function(TeacherHome) _then;

/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? context = null,Object? classes = null,Object? nextClass = freezed,Object? registers = freezed,Object? homework = freezed,Object? questions = freezed,}) {
  return _then(TeacherHome(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as TeachingContext,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as List<MyClass>,nextClass: freezed == nextClass ? _self.nextClass : nextClass // ignore: cast_nullable_to_non_nullable
as MyClass?,registers: freezed == registers ? _self.registers : registers // ignore: cast_nullable_to_non_nullable
as SessionsDay?,homework: freezed == homework ? _self.homework : homework // ignore: cast_nullable_to_non_nullable
as HomeworkBoard?,questions: freezed == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as QuestionSummary?,
  ));
}
/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeachingContextCopyWith<$Res> get context {
  
  return $TeachingContextCopyWith<$Res>(_self.context, (value) {
    return _then(_self.copyWith(context: value));
  });
}/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MyClassCopyWith<$Res>? get nextClass {
    if (_self.nextClass == null) {
    return null;
  }

  return $MyClassCopyWith<$Res>(_self.nextClass!, (value) {
    return _then(_self.copyWith(nextClass: value));
  });
}/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionsDayCopyWith<$Res>? get registers {
    if (_self.registers == null) {
    return null;
  }

  return $SessionsDayCopyWith<$Res>(_self.registers!, (value) {
    return _then(_self.copyWith(registers: value));
  });
}/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkBoardCopyWith<$Res>? get homework {
    if (_self.homework == null) {
    return null;
  }

  return $HomeworkBoardCopyWith<$Res>(_self.homework!, (value) {
    return _then(_self.copyWith(homework: value));
  });
}/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestionSummaryCopyWith<$Res>? get questions {
    if (_self.questions == null) {
    return null;
  }

  return $QuestionSummaryCopyWith<$Res>(_self.questions!, (value) {
    return _then(_self.copyWith(questions: value));
  });
}
}


/// Adds pattern-matching-related methods to [TeacherHome].
extension TeacherHomePatterns on TeacherHome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeacherHome value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeacherHome() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeacherHome value)  $default,){
final _that = this;
switch (_that) {
case _TeacherHome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeacherHome value)?  $default,){
final _that = this;
switch (_that) {
case _TeacherHome() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String day,  TeachingContext context,  List<MyClass> classes,  MyClass? nextClass,  SessionsDay? registers,  HomeworkBoard? homework,  QuestionSummary? questions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeacherHome() when $default != null:
return $default(_that.day,_that.context,_that.classes,_that.nextClass,_that.registers,_that.homework,_that.questions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String day,  TeachingContext context,  List<MyClass> classes,  MyClass? nextClass,  SessionsDay? registers,  HomeworkBoard? homework,  QuestionSummary? questions)  $default,) {final _that = this;
switch (_that) {
case _TeacherHome():
return $default(_that.day,_that.context,_that.classes,_that.nextClass,_that.registers,_that.homework,_that.questions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String day,  TeachingContext context,  List<MyClass> classes,  MyClass? nextClass,  SessionsDay? registers,  HomeworkBoard? homework,  QuestionSummary? questions)?  $default,) {final _that = this;
switch (_that) {
case _TeacherHome() when $default != null:
return $default(_that.day,_that.context,_that.classes,_that.nextClass,_that.registers,_that.homework,_that.questions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeacherHome implements TeacherHome {
  const _TeacherHome({required this.day, required this.context,  List<MyClass> classes = const <MyClass>[], this.nextClass, this.registers, this.homework, this.questions}): _classes = classes;
  factory _TeacherHome.fromJson(Map<String, dynamic> json) => _$TeacherHomeFromJson(json);

@override final  String day;
@override final  TeachingContext context;
 final  List<MyClass> _classes;
@override@JsonKey() List<MyClass> get classes {
  if (_classes is EqualUnmodifiableListView) return _classes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_classes);
}

@override final  MyClass? nextClass;
@override final  SessionsDay? registers;
@override final  HomeworkBoard? homework;
@override final  QuestionSummary? questions;

/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeacherHomeCopyWith<_TeacherHome> get copyWith => __$TeacherHomeCopyWithImpl<_TeacherHome>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeacherHomeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeacherHome&&(identical(other.day, day) || other.day == day)&&(identical(other.context, context) || other.context == context)&&const DeepCollectionEquality().equals(other.classes, _classes)&&(identical(other.nextClass, nextClass) || other.nextClass == nextClass)&&(identical(other.registers, registers) || other.registers == registers)&&(identical(other.homework, homework) || other.homework == homework)&&(identical(other.questions, questions) || other.questions == questions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,day,context,const DeepCollectionEquality().hash(_classes),nextClass,registers,homework,questions);
}

@override
String toString() {
    return 'TeacherHome(day: $day, context: $context, classes: $classes, nextClass: $nextClass, registers: $registers, homework: $homework, questions: $questions)';
}


}

/// @nodoc
abstract mixin class _$TeacherHomeCopyWith<$Res> implements $TeacherHomeCopyWith<$Res> {
  factory _$TeacherHomeCopyWith(_TeacherHome value, $Res Function(_TeacherHome) _then) = __$TeacherHomeCopyWithImpl;
@override @useResult
$Res call({
 String day, TeachingContext context, List<MyClass> classes, MyClass? nextClass, SessionsDay? registers, HomeworkBoard? homework, QuestionSummary? questions
});


@override $TeachingContextCopyWith<$Res> get context;@override $MyClassCopyWith<$Res>? get nextClass;@override $SessionsDayCopyWith<$Res>? get registers;@override $HomeworkBoardCopyWith<$Res>? get homework;@override $QuestionSummaryCopyWith<$Res>? get questions;

}
/// @nodoc
class __$TeacherHomeCopyWithImpl<$Res>
    implements _$TeacherHomeCopyWith<$Res> {
  __$TeacherHomeCopyWithImpl(this._self, this._then);

  final _TeacherHome _self;
  final $Res Function(_TeacherHome) _then;

/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? context = null,Object? classes = null,Object? nextClass = freezed,Object? registers = freezed,Object? homework = freezed,Object? questions = freezed,}) {
  return _then(_TeacherHome(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as TeachingContext,classes: null == classes ? _self._classes : classes // ignore: cast_nullable_to_non_nullable
as List<MyClass>,nextClass: freezed == nextClass ? _self.nextClass : nextClass // ignore: cast_nullable_to_non_nullable
as MyClass?,registers: freezed == registers ? _self.registers : registers // ignore: cast_nullable_to_non_nullable
as SessionsDay?,homework: freezed == homework ? _self.homework : homework // ignore: cast_nullable_to_non_nullable
as HomeworkBoard?,questions: freezed == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as QuestionSummary?,
  ));
}

/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeachingContextCopyWith<$Res> get context {
  
  return $TeachingContextCopyWith<$Res>(_self.context, (value) {
    return _then(_self.copyWith(context: value));
  });
}/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MyClassCopyWith<$Res>? get nextClass {
    if (_self.nextClass == null) {
    return null;
  }

  return $MyClassCopyWith<$Res>(_self.nextClass!, (value) {
    return _then(_self.copyWith(nextClass: value));
  });
}/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionsDayCopyWith<$Res>? get registers {
    if (_self.registers == null) {
    return null;
  }

  return $SessionsDayCopyWith<$Res>(_self.registers!, (value) {
    return _then(_self.copyWith(registers: value));
  });
}/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeworkBoardCopyWith<$Res>? get homework {
    if (_self.homework == null) {
    return null;
  }

  return $HomeworkBoardCopyWith<$Res>(_self.homework!, (value) {
    return _then(_self.copyWith(homework: value));
  });
}/// Create a copy of TeacherHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestionSummaryCopyWith<$Res>? get questions {
    if (_self.questions == null) {
    return null;
  }

  return $QuestionSummaryCopyWith<$Res>(_self.questions!, (value) {
    return _then(_self.copyWith(questions: value));
  });
}
}

// dart format on
