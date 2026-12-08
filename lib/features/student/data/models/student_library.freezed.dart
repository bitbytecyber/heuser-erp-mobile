// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_library.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LibraryLoans {

 int get count; List<LibraryLoan> get items;@JsonKey(name: 'total_overdue') int get totalOverdue;/// Fines not yet settled with finance, as a decimal string (`"40.00"`).
@JsonKey(name: 'unpaid_fines') String get unpaidFines; List<LibraryLoan> get history;
/// Create a copy of LibraryLoans
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryLoansCopyWith<LibraryLoans> get copyWith => _$LibraryLoansCopyWithImpl<LibraryLoans>(this as LibraryLoans, _$identity);

  /// Serializes this LibraryLoans to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibraryLoans;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryLoans&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.totalOverdue, _this.totalOverdue) || other.totalOverdue == _this.totalOverdue)&&(identical(other.unpaidFines, _this.unpaidFines) || other.unpaidFines == _this.unpaidFines)&&const DeepCollectionEquality().equals(other.history, _this.history));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibraryLoans;
  return Object.hash(runtimeType,_this.count,const DeepCollectionEquality().hash(_this.items),_this.totalOverdue,_this.unpaidFines,const DeepCollectionEquality().hash(_this.history));
}

@override
String toString() {
  final _this = this as LibraryLoans;
  return 'LibraryLoans(count: ${_this.count}, items: ${_this.items}, totalOverdue: ${_this.totalOverdue}, unpaidFines: ${_this.unpaidFines}, history: ${_this.history})';
}


}

/// @nodoc
abstract mixin class $LibraryLoansCopyWith<$Res>  {
  factory $LibraryLoansCopyWith(LibraryLoans value, $Res Function(LibraryLoans) _then) = _$LibraryLoansCopyWithImpl;
@useResult
$Res call({
 int count, List<LibraryLoan> items,@JsonKey(name: 'total_overdue') int totalOverdue,@JsonKey(name: 'unpaid_fines') String unpaidFines, List<LibraryLoan> history
});




}
/// @nodoc
class _$LibraryLoansCopyWithImpl<$Res>
    implements $LibraryLoansCopyWith<$Res> {
  _$LibraryLoansCopyWithImpl(this._self, this._then);

  final LibraryLoans _self;
  final $Res Function(LibraryLoans) _then;

/// Create a copy of LibraryLoans
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? items = null,Object? totalOverdue = null,Object? unpaidFines = null,Object? history = null,}) {
  return _then(LibraryLoans(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<LibraryLoan>,totalOverdue: null == totalOverdue ? _self.totalOverdue : totalOverdue // ignore: cast_nullable_to_non_nullable
as int,unpaidFines: null == unpaidFines ? _self.unpaidFines : unpaidFines // ignore: cast_nullable_to_non_nullable
as String,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<LibraryLoan>,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryLoans].
extension LibraryLoansPatterns on LibraryLoans {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryLoans value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryLoans() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryLoans value)  $default,){
final _that = this;
switch (_that) {
case _LibraryLoans():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryLoans value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryLoans() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  List<LibraryLoan> items, @JsonKey(name: 'total_overdue')  int totalOverdue, @JsonKey(name: 'unpaid_fines')  String unpaidFines,  List<LibraryLoan> history)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryLoans() when $default != null:
return $default(_that.count,_that.items,_that.totalOverdue,_that.unpaidFines,_that.history);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  List<LibraryLoan> items, @JsonKey(name: 'total_overdue')  int totalOverdue, @JsonKey(name: 'unpaid_fines')  String unpaidFines,  List<LibraryLoan> history)  $default,) {final _that = this;
switch (_that) {
case _LibraryLoans():
return $default(_that.count,_that.items,_that.totalOverdue,_that.unpaidFines,_that.history);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  List<LibraryLoan> items, @JsonKey(name: 'total_overdue')  int totalOverdue, @JsonKey(name: 'unpaid_fines')  String unpaidFines,  List<LibraryLoan> history)?  $default,) {final _that = this;
switch (_that) {
case _LibraryLoans() when $default != null:
return $default(_that.count,_that.items,_that.totalOverdue,_that.unpaidFines,_that.history);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryLoans implements LibraryLoans {
  const _LibraryLoans({this.count = 0,  List<LibraryLoan> items = const <LibraryLoan>[], @JsonKey(name: 'total_overdue') this.totalOverdue = 0, @JsonKey(name: 'unpaid_fines') this.unpaidFines = '0.00',  List<LibraryLoan> history = const <LibraryLoan>[]}): _items = items,_history = history;
  factory _LibraryLoans.fromJson(Map<String, dynamic> json) => _$LibraryLoansFromJson(json);

@override@JsonKey() final  int count;
 final  List<LibraryLoan> _items;
@override@JsonKey() List<LibraryLoan> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(name: 'total_overdue') final  int totalOverdue;
/// Fines not yet settled with finance, as a decimal string (`"40.00"`).
@override@JsonKey(name: 'unpaid_fines') final  String unpaidFines;
 final  List<LibraryLoan> _history;
@override@JsonKey() List<LibraryLoan> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


/// Create a copy of LibraryLoans
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryLoansCopyWith<_LibraryLoans> get copyWith => __$LibraryLoansCopyWithImpl<_LibraryLoans>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryLoansToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryLoans&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.totalOverdue, totalOverdue) || other.totalOverdue == totalOverdue)&&(identical(other.unpaidFines, unpaidFines) || other.unpaidFines == unpaidFines)&&const DeepCollectionEquality().equals(other.history, _history));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_items),totalOverdue,unpaidFines,const DeepCollectionEquality().hash(_history));
}

@override
String toString() {
    return 'LibraryLoans(count: $count, items: $items, totalOverdue: $totalOverdue, unpaidFines: $unpaidFines, history: $history)';
}


}

/// @nodoc
abstract mixin class _$LibraryLoansCopyWith<$Res> implements $LibraryLoansCopyWith<$Res> {
  factory _$LibraryLoansCopyWith(_LibraryLoans value, $Res Function(_LibraryLoans) _then) = __$LibraryLoansCopyWithImpl;
@override @useResult
$Res call({
 int count, List<LibraryLoan> items,@JsonKey(name: 'total_overdue') int totalOverdue,@JsonKey(name: 'unpaid_fines') String unpaidFines, List<LibraryLoan> history
});




}
/// @nodoc
class __$LibraryLoansCopyWithImpl<$Res>
    implements _$LibraryLoansCopyWith<$Res> {
  __$LibraryLoansCopyWithImpl(this._self, this._then);

  final _LibraryLoans _self;
  final $Res Function(_LibraryLoans) _then;

/// Create a copy of LibraryLoans
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? items = null,Object? totalOverdue = null,Object? unpaidFines = null,Object? history = null,}) {
  return _then(_LibraryLoans(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<LibraryLoan>,totalOverdue: null == totalOverdue ? _self.totalOverdue : totalOverdue // ignore: cast_nullable_to_non_nullable
as int,unpaidFines: null == unpaidFines ? _self.unpaidFines : unpaidFines // ignore: cast_nullable_to_non_nullable
as String,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<LibraryLoan>,
  ));
}


}


/// @nodoc
mixin _$LibraryLoan {

@JsonKey(name: 'due_date') String get dueDate; String get title; String get author;@JsonKey(name: 'issue_date') String? get issueDate;@JsonKey(name: 'return_date') String? get returnDate; String get status;@JsonKey(name: 'is_overdue') bool get isOverdue;@JsonKey(name: 'returned_late') bool get returnedLate;@JsonKey(name: 'fine_amount') String get fineAmount;@JsonKey(name: 'fine_paid') bool get finePaid;
/// Create a copy of LibraryLoan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryLoanCopyWith<LibraryLoan> get copyWith => _$LibraryLoanCopyWithImpl<LibraryLoan>(this as LibraryLoan, _$identity);

  /// Serializes this LibraryLoan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LibraryLoan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryLoan&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.issueDate, _this.issueDate) || other.issueDate == _this.issueDate)&&(identical(other.returnDate, _this.returnDate) || other.returnDate == _this.returnDate)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.isOverdue, _this.isOverdue) || other.isOverdue == _this.isOverdue)&&(identical(other.returnedLate, _this.returnedLate) || other.returnedLate == _this.returnedLate)&&(identical(other.fineAmount, _this.fineAmount) || other.fineAmount == _this.fineAmount)&&(identical(other.finePaid, _this.finePaid) || other.finePaid == _this.finePaid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LibraryLoan;
  return Object.hash(runtimeType,_this.dueDate,_this.title,_this.author,_this.issueDate,_this.returnDate,_this.status,_this.isOverdue,_this.returnedLate,_this.fineAmount,_this.finePaid);
}

@override
String toString() {
  final _this = this as LibraryLoan;
  return 'LibraryLoan(dueDate: ${_this.dueDate}, title: ${_this.title}, author: ${_this.author}, issueDate: ${_this.issueDate}, returnDate: ${_this.returnDate}, status: ${_this.status}, isOverdue: ${_this.isOverdue}, returnedLate: ${_this.returnedLate}, fineAmount: ${_this.fineAmount}, finePaid: ${_this.finePaid})';
}


}

/// @nodoc
abstract mixin class $LibraryLoanCopyWith<$Res>  {
  factory $LibraryLoanCopyWith(LibraryLoan value, $Res Function(LibraryLoan) _then) = _$LibraryLoanCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'due_date') String dueDate, String title, String author,@JsonKey(name: 'issue_date') String? issueDate,@JsonKey(name: 'return_date') String? returnDate, String status,@JsonKey(name: 'is_overdue') bool isOverdue,@JsonKey(name: 'returned_late') bool returnedLate,@JsonKey(name: 'fine_amount') String fineAmount,@JsonKey(name: 'fine_paid') bool finePaid
});




}
/// @nodoc
class _$LibraryLoanCopyWithImpl<$Res>
    implements $LibraryLoanCopyWith<$Res> {
  _$LibraryLoanCopyWithImpl(this._self, this._then);

  final LibraryLoan _self;
  final $Res Function(LibraryLoan) _then;

/// Create a copy of LibraryLoan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dueDate = null,Object? title = null,Object? author = null,Object? issueDate = freezed,Object? returnDate = freezed,Object? status = null,Object? isOverdue = null,Object? returnedLate = null,Object? fineAmount = null,Object? finePaid = null,}) {
  return _then(LibraryLoan(
dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,issueDate: freezed == issueDate ? _self.issueDate : issueDate // ignore: cast_nullable_to_non_nullable
as String?,returnDate: freezed == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,isOverdue: null == isOverdue ? _self.isOverdue : isOverdue // ignore: cast_nullable_to_non_nullable
as bool,returnedLate: null == returnedLate ? _self.returnedLate : returnedLate // ignore: cast_nullable_to_non_nullable
as bool,fineAmount: null == fineAmount ? _self.fineAmount : fineAmount // ignore: cast_nullable_to_non_nullable
as String,finePaid: null == finePaid ? _self.finePaid : finePaid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryLoan].
extension LibraryLoanPatterns on LibraryLoan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryLoan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryLoan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryLoan value)  $default,){
final _that = this;
switch (_that) {
case _LibraryLoan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryLoan value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryLoan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'due_date')  String dueDate,  String title,  String author, @JsonKey(name: 'issue_date')  String? issueDate, @JsonKey(name: 'return_date')  String? returnDate,  String status, @JsonKey(name: 'is_overdue')  bool isOverdue, @JsonKey(name: 'returned_late')  bool returnedLate, @JsonKey(name: 'fine_amount')  String fineAmount, @JsonKey(name: 'fine_paid')  bool finePaid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryLoan() when $default != null:
return $default(_that.dueDate,_that.title,_that.author,_that.issueDate,_that.returnDate,_that.status,_that.isOverdue,_that.returnedLate,_that.fineAmount,_that.finePaid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'due_date')  String dueDate,  String title,  String author, @JsonKey(name: 'issue_date')  String? issueDate, @JsonKey(name: 'return_date')  String? returnDate,  String status, @JsonKey(name: 'is_overdue')  bool isOverdue, @JsonKey(name: 'returned_late')  bool returnedLate, @JsonKey(name: 'fine_amount')  String fineAmount, @JsonKey(name: 'fine_paid')  bool finePaid)  $default,) {final _that = this;
switch (_that) {
case _LibraryLoan():
return $default(_that.dueDate,_that.title,_that.author,_that.issueDate,_that.returnDate,_that.status,_that.isOverdue,_that.returnedLate,_that.fineAmount,_that.finePaid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'due_date')  String dueDate,  String title,  String author, @JsonKey(name: 'issue_date')  String? issueDate, @JsonKey(name: 'return_date')  String? returnDate,  String status, @JsonKey(name: 'is_overdue')  bool isOverdue, @JsonKey(name: 'returned_late')  bool returnedLate, @JsonKey(name: 'fine_amount')  String fineAmount, @JsonKey(name: 'fine_paid')  bool finePaid)?  $default,) {final _that = this;
switch (_that) {
case _LibraryLoan() when $default != null:
return $default(_that.dueDate,_that.title,_that.author,_that.issueDate,_that.returnDate,_that.status,_that.isOverdue,_that.returnedLate,_that.fineAmount,_that.finePaid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LibraryLoan implements LibraryLoan {
  const _LibraryLoan({@JsonKey(name: 'due_date') required this.dueDate, this.title = '', this.author = '', @JsonKey(name: 'issue_date') this.issueDate, @JsonKey(name: 'return_date') this.returnDate, this.status = 'issued', @JsonKey(name: 'is_overdue') this.isOverdue = false, @JsonKey(name: 'returned_late') this.returnedLate = false, @JsonKey(name: 'fine_amount') this.fineAmount = '0.00', @JsonKey(name: 'fine_paid') this.finePaid = false});
  factory _LibraryLoan.fromJson(Map<String, dynamic> json) => _$LibraryLoanFromJson(json);

@override@JsonKey(name: 'due_date') final  String dueDate;
@override@JsonKey() final  String title;
@override@JsonKey() final  String author;
@override@JsonKey(name: 'issue_date') final  String? issueDate;
@override@JsonKey(name: 'return_date') final  String? returnDate;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'is_overdue') final  bool isOverdue;
@override@JsonKey(name: 'returned_late') final  bool returnedLate;
@override@JsonKey(name: 'fine_amount') final  String fineAmount;
@override@JsonKey(name: 'fine_paid') final  bool finePaid;

/// Create a copy of LibraryLoan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryLoanCopyWith<_LibraryLoan> get copyWith => __$LibraryLoanCopyWithImpl<_LibraryLoan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LibraryLoanToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryLoan&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.issueDate, issueDate) || other.issueDate == issueDate)&&(identical(other.returnDate, returnDate) || other.returnDate == returnDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.isOverdue, isOverdue) || other.isOverdue == isOverdue)&&(identical(other.returnedLate, returnedLate) || other.returnedLate == returnedLate)&&(identical(other.fineAmount, fineAmount) || other.fineAmount == fineAmount)&&(identical(other.finePaid, finePaid) || other.finePaid == finePaid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dueDate,title,author,issueDate,returnDate,status,isOverdue,returnedLate,fineAmount,finePaid);
}

@override
String toString() {
    return 'LibraryLoan(dueDate: $dueDate, title: $title, author: $author, issueDate: $issueDate, returnDate: $returnDate, status: $status, isOverdue: $isOverdue, returnedLate: $returnedLate, fineAmount: $fineAmount, finePaid: $finePaid)';
}


}

/// @nodoc
abstract mixin class _$LibraryLoanCopyWith<$Res> implements $LibraryLoanCopyWith<$Res> {
  factory _$LibraryLoanCopyWith(_LibraryLoan value, $Res Function(_LibraryLoan) _then) = __$LibraryLoanCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'due_date') String dueDate, String title, String author,@JsonKey(name: 'issue_date') String? issueDate,@JsonKey(name: 'return_date') String? returnDate, String status,@JsonKey(name: 'is_overdue') bool isOverdue,@JsonKey(name: 'returned_late') bool returnedLate,@JsonKey(name: 'fine_amount') String fineAmount,@JsonKey(name: 'fine_paid') bool finePaid
});




}
/// @nodoc
class __$LibraryLoanCopyWithImpl<$Res>
    implements _$LibraryLoanCopyWith<$Res> {
  __$LibraryLoanCopyWithImpl(this._self, this._then);

  final _LibraryLoan _self;
  final $Res Function(_LibraryLoan) _then;

/// Create a copy of LibraryLoan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dueDate = null,Object? title = null,Object? author = null,Object? issueDate = freezed,Object? returnDate = freezed,Object? status = null,Object? isOverdue = null,Object? returnedLate = null,Object? fineAmount = null,Object? finePaid = null,}) {
  return _then(_LibraryLoan(
dueDate: null == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,issueDate: freezed == issueDate ? _self.issueDate : issueDate // ignore: cast_nullable_to_non_nullable
as String?,returnDate: freezed == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,isOverdue: null == isOverdue ? _self.isOverdue : isOverdue // ignore: cast_nullable_to_non_nullable
as bool,returnedLate: null == returnedLate ? _self.returnedLate : returnedLate // ignore: cast_nullable_to_non_nullable
as bool,fineAmount: null == fineAmount ? _self.fineAmount : fineAmount // ignore: cast_nullable_to_non_nullable
as String,finePaid: null == finePaid ? _self.finePaid : finePaid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CatalogPage {

 int get count; List<CatalogBook> get items;
/// Create a copy of CatalogPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogPageCopyWith<CatalogPage> get copyWith => _$CatalogPageCopyWithImpl<CatalogPage>(this as CatalogPage, _$identity);

  /// Serializes this CatalogPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogPage&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogPage;
  return Object.hash(runtimeType,_this.count,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as CatalogPage;
  return 'CatalogPage(count: ${_this.count}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $CatalogPageCopyWith<$Res>  {
  factory $CatalogPageCopyWith(CatalogPage value, $Res Function(CatalogPage) _then) = _$CatalogPageCopyWithImpl;
@useResult
$Res call({
 int count, List<CatalogBook> items
});




}
/// @nodoc
class _$CatalogPageCopyWithImpl<$Res>
    implements $CatalogPageCopyWith<$Res> {
  _$CatalogPageCopyWithImpl(this._self, this._then);

  final CatalogPage _self;
  final $Res Function(CatalogPage) _then;

/// Create a copy of CatalogPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? items = null,}) {
  return _then(CatalogPage(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CatalogBook>,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogPage].
extension CatalogPagePatterns on CatalogPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogPage value)  $default,){
final _that = this;
switch (_that) {
case _CatalogPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogPage value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  List<CatalogBook> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogPage() when $default != null:
return $default(_that.count,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  List<CatalogBook> items)  $default,) {final _that = this;
switch (_that) {
case _CatalogPage():
return $default(_that.count,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  List<CatalogBook> items)?  $default,) {final _that = this;
switch (_that) {
case _CatalogPage() when $default != null:
return $default(_that.count,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogPage implements CatalogPage {
  const _CatalogPage({this.count = 0,  List<CatalogBook> items = const <CatalogBook>[]}): _items = items;
  factory _CatalogPage.fromJson(Map<String, dynamic> json) => _$CatalogPageFromJson(json);

@override@JsonKey() final  int count;
 final  List<CatalogBook> _items;
@override@JsonKey() List<CatalogBook> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of CatalogPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogPageCopyWith<_CatalogPage> get copyWith => __$CatalogPageCopyWithImpl<_CatalogPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogPage&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'CatalogPage(count: $count, items: $items)';
}


}

/// @nodoc
abstract mixin class _$CatalogPageCopyWith<$Res> implements $CatalogPageCopyWith<$Res> {
  factory _$CatalogPageCopyWith(_CatalogPage value, $Res Function(_CatalogPage) _then) = __$CatalogPageCopyWithImpl;
@override @useResult
$Res call({
 int count, List<CatalogBook> items
});




}
/// @nodoc
class __$CatalogPageCopyWithImpl<$Res>
    implements _$CatalogPageCopyWith<$Res> {
  __$CatalogPageCopyWithImpl(this._self, this._then);

  final _CatalogPage _self;
  final $Res Function(_CatalogPage) _then;

/// Create a copy of CatalogPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? items = null,}) {
  return _then(_CatalogPage(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CatalogBook>,
  ));
}


}


/// @nodoc
mixin _$CatalogBook {

 int get id; String get title; String get author;@JsonKey(name: 'classification_no') String get classificationNo;@JsonKey(name: 'accession_no') String get accessionNo; int get available;@JsonKey(name: 'total_stock') int get totalStock;
/// Create a copy of CatalogBook
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogBookCopyWith<CatalogBook> get copyWith => _$CatalogBookCopyWithImpl<CatalogBook>(this as CatalogBook, _$identity);

  /// Serializes this CatalogBook to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogBook;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogBook&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.classificationNo, _this.classificationNo) || other.classificationNo == _this.classificationNo)&&(identical(other.accessionNo, _this.accessionNo) || other.accessionNo == _this.accessionNo)&&(identical(other.available, _this.available) || other.available == _this.available)&&(identical(other.totalStock, _this.totalStock) || other.totalStock == _this.totalStock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogBook;
  return Object.hash(runtimeType,_this.id,_this.title,_this.author,_this.classificationNo,_this.accessionNo,_this.available,_this.totalStock);
}

@override
String toString() {
  final _this = this as CatalogBook;
  return 'CatalogBook(id: ${_this.id}, title: ${_this.title}, author: ${_this.author}, classificationNo: ${_this.classificationNo}, accessionNo: ${_this.accessionNo}, available: ${_this.available}, totalStock: ${_this.totalStock})';
}


}

/// @nodoc
abstract mixin class $CatalogBookCopyWith<$Res>  {
  factory $CatalogBookCopyWith(CatalogBook value, $Res Function(CatalogBook) _then) = _$CatalogBookCopyWithImpl;
@useResult
$Res call({
 int id, String title, String author,@JsonKey(name: 'classification_no') String classificationNo,@JsonKey(name: 'accession_no') String accessionNo, int available,@JsonKey(name: 'total_stock') int totalStock
});




}
/// @nodoc
class _$CatalogBookCopyWithImpl<$Res>
    implements $CatalogBookCopyWith<$Res> {
  _$CatalogBookCopyWithImpl(this._self, this._then);

  final CatalogBook _self;
  final $Res Function(CatalogBook) _then;

/// Create a copy of CatalogBook
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? author = null,Object? classificationNo = null,Object? accessionNo = null,Object? available = null,Object? totalStock = null,}) {
  return _then(CatalogBook(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,classificationNo: null == classificationNo ? _self.classificationNo : classificationNo // ignore: cast_nullable_to_non_nullable
as String,accessionNo: null == accessionNo ? _self.accessionNo : accessionNo // ignore: cast_nullable_to_non_nullable
as String,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,totalStock: null == totalStock ? _self.totalStock : totalStock // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogBook].
extension CatalogBookPatterns on CatalogBook {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogBook value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogBook() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogBook value)  $default,){
final _that = this;
switch (_that) {
case _CatalogBook():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogBook value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogBook() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String author, @JsonKey(name: 'classification_no')  String classificationNo, @JsonKey(name: 'accession_no')  String accessionNo,  int available, @JsonKey(name: 'total_stock')  int totalStock)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogBook() when $default != null:
return $default(_that.id,_that.title,_that.author,_that.classificationNo,_that.accessionNo,_that.available,_that.totalStock);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String author, @JsonKey(name: 'classification_no')  String classificationNo, @JsonKey(name: 'accession_no')  String accessionNo,  int available, @JsonKey(name: 'total_stock')  int totalStock)  $default,) {final _that = this;
switch (_that) {
case _CatalogBook():
return $default(_that.id,_that.title,_that.author,_that.classificationNo,_that.accessionNo,_that.available,_that.totalStock);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String author, @JsonKey(name: 'classification_no')  String classificationNo, @JsonKey(name: 'accession_no')  String accessionNo,  int available, @JsonKey(name: 'total_stock')  int totalStock)?  $default,) {final _that = this;
switch (_that) {
case _CatalogBook() when $default != null:
return $default(_that.id,_that.title,_that.author,_that.classificationNo,_that.accessionNo,_that.available,_that.totalStock);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogBook implements CatalogBook {
  const _CatalogBook({required this.id, this.title = '', this.author = '', @JsonKey(name: 'classification_no') this.classificationNo = '', @JsonKey(name: 'accession_no') this.accessionNo = '', this.available = 0, @JsonKey(name: 'total_stock') this.totalStock = 0});
  factory _CatalogBook.fromJson(Map<String, dynamic> json) => _$CatalogBookFromJson(json);

@override final  int id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String author;
@override@JsonKey(name: 'classification_no') final  String classificationNo;
@override@JsonKey(name: 'accession_no') final  String accessionNo;
@override@JsonKey() final  int available;
@override@JsonKey(name: 'total_stock') final  int totalStock;

/// Create a copy of CatalogBook
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogBookCopyWith<_CatalogBook> get copyWith => __$CatalogBookCopyWithImpl<_CatalogBook>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogBookToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogBook&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.classificationNo, classificationNo) || other.classificationNo == classificationNo)&&(identical(other.accessionNo, accessionNo) || other.accessionNo == accessionNo)&&(identical(other.available, available) || other.available == available)&&(identical(other.totalStock, totalStock) || other.totalStock == totalStock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,author,classificationNo,accessionNo,available,totalStock);
}

@override
String toString() {
    return 'CatalogBook(id: $id, title: $title, author: $author, classificationNo: $classificationNo, accessionNo: $accessionNo, available: $available, totalStock: $totalStock)';
}


}

/// @nodoc
abstract mixin class _$CatalogBookCopyWith<$Res> implements $CatalogBookCopyWith<$Res> {
  factory _$CatalogBookCopyWith(_CatalogBook value, $Res Function(_CatalogBook) _then) = __$CatalogBookCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String author,@JsonKey(name: 'classification_no') String classificationNo,@JsonKey(name: 'accession_no') String accessionNo, int available,@JsonKey(name: 'total_stock') int totalStock
});




}
/// @nodoc
class __$CatalogBookCopyWithImpl<$Res>
    implements _$CatalogBookCopyWith<$Res> {
  __$CatalogBookCopyWithImpl(this._self, this._then);

  final _CatalogBook _self;
  final $Res Function(_CatalogBook) _then;

/// Create a copy of CatalogBook
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? author = null,Object? classificationNo = null,Object? accessionNo = null,Object? available = null,Object? totalStock = null,}) {
  return _then(_CatalogBook(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,classificationNo: null == classificationNo ? _self.classificationNo : classificationNo // ignore: cast_nullable_to_non_nullable
as String,accessionNo: null == accessionNo ? _self.accessionNo : accessionNo // ignore: cast_nullable_to_non_nullable
as String,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,totalStock: null == totalStock ? _self.totalStock : totalStock // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
