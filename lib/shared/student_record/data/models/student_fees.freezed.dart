// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_fees.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentFees {

 bool get enabled; String get reason; String get currency; FeeTotals get household; List<FeeChild> get children;
/// Create a copy of StudentFees
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentFeesCopyWith<StudentFees> get copyWith => _$StudentFeesCopyWithImpl<StudentFees>(this as StudentFees, _$identity);

  /// Serializes this StudentFees to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentFees;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentFees&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.household, _this.household) || other.household == _this.household)&&const DeepCollectionEquality().equals(other.children, _this.children));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentFees;
  return Object.hash(runtimeType,_this.enabled,_this.reason,_this.currency,_this.household,const DeepCollectionEquality().hash(_this.children));
}

@override
String toString() {
  final _this = this as StudentFees;
  return 'StudentFees(enabled: ${_this.enabled}, reason: ${_this.reason}, currency: ${_this.currency}, household: ${_this.household}, children: ${_this.children})';
}


}

/// @nodoc
abstract mixin class $StudentFeesCopyWith<$Res>  {
  factory $StudentFeesCopyWith(StudentFees value, $Res Function(StudentFees) _then) = _$StudentFeesCopyWithImpl;
@useResult
$Res call({
 bool enabled, String reason, String currency, FeeTotals household, List<FeeChild> children
});


$FeeTotalsCopyWith<$Res> get household;

}
/// @nodoc
class _$StudentFeesCopyWithImpl<$Res>
    implements $StudentFeesCopyWith<$Res> {
  _$StudentFeesCopyWithImpl(this._self, this._then);

  final StudentFees _self;
  final $Res Function(StudentFees) _then;

/// Create a copy of StudentFees
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? reason = null,Object? currency = null,Object? household = null,Object? children = null,}) {
  return _then(StudentFees(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,household: null == household ? _self.household : household // ignore: cast_nullable_to_non_nullable
as FeeTotals,children: null == children ? _self.children : children // ignore: cast_nullable_to_non_nullable
as List<FeeChild>,
  ));
}
/// Create a copy of StudentFees
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeeTotalsCopyWith<$Res> get household {
  
  return $FeeTotalsCopyWith<$Res>(_self.household, (value) {
    return _then(_self.copyWith(household: value));
  });
}
}


/// Adds pattern-matching-related methods to [StudentFees].
extension StudentFeesPatterns on StudentFees {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentFees value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentFees() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentFees value)  $default,){
final _that = this;
switch (_that) {
case _StudentFees():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentFees value)?  $default,){
final _that = this;
switch (_that) {
case _StudentFees() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  String reason,  String currency,  FeeTotals household,  List<FeeChild> children)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentFees() when $default != null:
return $default(_that.enabled,_that.reason,_that.currency,_that.household,_that.children);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  String reason,  String currency,  FeeTotals household,  List<FeeChild> children)  $default,) {final _that = this;
switch (_that) {
case _StudentFees():
return $default(_that.enabled,_that.reason,_that.currency,_that.household,_that.children);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  String reason,  String currency,  FeeTotals household,  List<FeeChild> children)?  $default,) {final _that = this;
switch (_that) {
case _StudentFees() when $default != null:
return $default(_that.enabled,_that.reason,_that.currency,_that.household,_that.children);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentFees implements StudentFees {
  const _StudentFees({this.enabled = true, this.reason = '', this.currency = 'PKR', this.household = const FeeTotals(),  List<FeeChild> children = const <FeeChild>[]}): _children = children;
  factory _StudentFees.fromJson(Map<String, dynamic> json) => _$StudentFeesFromJson(json);

@override@JsonKey() final  bool enabled;
@override@JsonKey() final  String reason;
@override@JsonKey() final  String currency;
@override@JsonKey() final  FeeTotals household;
 final  List<FeeChild> _children;
@override@JsonKey() List<FeeChild> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}


/// Create a copy of StudentFees
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentFeesCopyWith<_StudentFees> get copyWith => __$StudentFeesCopyWithImpl<_StudentFees>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentFeesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentFees&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.household, household) || other.household == household)&&const DeepCollectionEquality().equals(other.children, _children));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,reason,currency,household,const DeepCollectionEquality().hash(_children));
}

@override
String toString() {
    return 'StudentFees(enabled: $enabled, reason: $reason, currency: $currency, household: $household, children: $children)';
}


}

/// @nodoc
abstract mixin class _$StudentFeesCopyWith<$Res> implements $StudentFeesCopyWith<$Res> {
  factory _$StudentFeesCopyWith(_StudentFees value, $Res Function(_StudentFees) _then) = __$StudentFeesCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, String reason, String currency, FeeTotals household, List<FeeChild> children
});


@override $FeeTotalsCopyWith<$Res> get household;

}
/// @nodoc
class __$StudentFeesCopyWithImpl<$Res>
    implements _$StudentFeesCopyWith<$Res> {
  __$StudentFeesCopyWithImpl(this._self, this._then);

  final _StudentFees _self;
  final $Res Function(_StudentFees) _then;

/// Create a copy of StudentFees
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? reason = null,Object? currency = null,Object? household = null,Object? children = null,}) {
  return _then(_StudentFees(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,household: null == household ? _self.household : household // ignore: cast_nullable_to_non_nullable
as FeeTotals,children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<FeeChild>,
  ));
}

/// Create a copy of StudentFees
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeeTotalsCopyWith<$Res> get household {
  
  return $FeeTotalsCopyWith<$Res>(_self.household, (value) {
    return _then(_self.copyWith(household: value));
  });
}
}


/// @nodoc
mixin _$FeeTotals {

 int get invoices; String get billed; String get concessions; String get paid; String get outstanding; String get overdue; String get credit;
/// Create a copy of FeeTotals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeeTotalsCopyWith<FeeTotals> get copyWith => _$FeeTotalsCopyWithImpl<FeeTotals>(this as FeeTotals, _$identity);

  /// Serializes this FeeTotals to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeeTotals;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeeTotals&&(identical(other.invoices, _this.invoices) || other.invoices == _this.invoices)&&(identical(other.billed, _this.billed) || other.billed == _this.billed)&&(identical(other.concessions, _this.concessions) || other.concessions == _this.concessions)&&(identical(other.paid, _this.paid) || other.paid == _this.paid)&&(identical(other.outstanding, _this.outstanding) || other.outstanding == _this.outstanding)&&(identical(other.overdue, _this.overdue) || other.overdue == _this.overdue)&&(identical(other.credit, _this.credit) || other.credit == _this.credit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeeTotals;
  return Object.hash(runtimeType,_this.invoices,_this.billed,_this.concessions,_this.paid,_this.outstanding,_this.overdue,_this.credit);
}

@override
String toString() {
  final _this = this as FeeTotals;
  return 'FeeTotals(invoices: ${_this.invoices}, billed: ${_this.billed}, concessions: ${_this.concessions}, paid: ${_this.paid}, outstanding: ${_this.outstanding}, overdue: ${_this.overdue}, credit: ${_this.credit})';
}


}

/// @nodoc
abstract mixin class $FeeTotalsCopyWith<$Res>  {
  factory $FeeTotalsCopyWith(FeeTotals value, $Res Function(FeeTotals) _then) = _$FeeTotalsCopyWithImpl;
@useResult
$Res call({
 int invoices, String billed, String concessions, String paid, String outstanding, String overdue, String credit
});




}
/// @nodoc
class _$FeeTotalsCopyWithImpl<$Res>
    implements $FeeTotalsCopyWith<$Res> {
  _$FeeTotalsCopyWithImpl(this._self, this._then);

  final FeeTotals _self;
  final $Res Function(FeeTotals) _then;

/// Create a copy of FeeTotals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? invoices = null,Object? billed = null,Object? concessions = null,Object? paid = null,Object? outstanding = null,Object? overdue = null,Object? credit = null,}) {
  return _then(FeeTotals(
invoices: null == invoices ? _self.invoices : invoices // ignore: cast_nullable_to_non_nullable
as int,billed: null == billed ? _self.billed : billed // ignore: cast_nullable_to_non_nullable
as String,concessions: null == concessions ? _self.concessions : concessions // ignore: cast_nullable_to_non_nullable
as String,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as String,outstanding: null == outstanding ? _self.outstanding : outstanding // ignore: cast_nullable_to_non_nullable
as String,overdue: null == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as String,credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FeeTotals].
extension FeeTotalsPatterns on FeeTotals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeeTotals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeeTotals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeeTotals value)  $default,){
final _that = this;
switch (_that) {
case _FeeTotals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeeTotals value)?  $default,){
final _that = this;
switch (_that) {
case _FeeTotals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int invoices,  String billed,  String concessions,  String paid,  String outstanding,  String overdue,  String credit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeeTotals() when $default != null:
return $default(_that.invoices,_that.billed,_that.concessions,_that.paid,_that.outstanding,_that.overdue,_that.credit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int invoices,  String billed,  String concessions,  String paid,  String outstanding,  String overdue,  String credit)  $default,) {final _that = this;
switch (_that) {
case _FeeTotals():
return $default(_that.invoices,_that.billed,_that.concessions,_that.paid,_that.outstanding,_that.overdue,_that.credit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int invoices,  String billed,  String concessions,  String paid,  String outstanding,  String overdue,  String credit)?  $default,) {final _that = this;
switch (_that) {
case _FeeTotals() when $default != null:
return $default(_that.invoices,_that.billed,_that.concessions,_that.paid,_that.outstanding,_that.overdue,_that.credit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeeTotals implements FeeTotals {
  const _FeeTotals({this.invoices = 0, this.billed = '0.00', this.concessions = '0.00', this.paid = '0.00', this.outstanding = '0.00', this.overdue = '0.00', this.credit = '0.00'});
  factory _FeeTotals.fromJson(Map<String, dynamic> json) => _$FeeTotalsFromJson(json);

@override@JsonKey() final  int invoices;
@override@JsonKey() final  String billed;
@override@JsonKey() final  String concessions;
@override@JsonKey() final  String paid;
@override@JsonKey() final  String outstanding;
@override@JsonKey() final  String overdue;
@override@JsonKey() final  String credit;

/// Create a copy of FeeTotals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeeTotalsCopyWith<_FeeTotals> get copyWith => __$FeeTotalsCopyWithImpl<_FeeTotals>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeeTotalsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeeTotals&&(identical(other.invoices, invoices) || other.invoices == invoices)&&(identical(other.billed, billed) || other.billed == billed)&&(identical(other.concessions, concessions) || other.concessions == concessions)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.outstanding, outstanding) || other.outstanding == outstanding)&&(identical(other.overdue, overdue) || other.overdue == overdue)&&(identical(other.credit, credit) || other.credit == credit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,invoices,billed,concessions,paid,outstanding,overdue,credit);
}

@override
String toString() {
    return 'FeeTotals(invoices: $invoices, billed: $billed, concessions: $concessions, paid: $paid, outstanding: $outstanding, overdue: $overdue, credit: $credit)';
}


}

/// @nodoc
abstract mixin class _$FeeTotalsCopyWith<$Res> implements $FeeTotalsCopyWith<$Res> {
  factory _$FeeTotalsCopyWith(_FeeTotals value, $Res Function(_FeeTotals) _then) = __$FeeTotalsCopyWithImpl;
@override @useResult
$Res call({
 int invoices, String billed, String concessions, String paid, String outstanding, String overdue, String credit
});




}
/// @nodoc
class __$FeeTotalsCopyWithImpl<$Res>
    implements _$FeeTotalsCopyWith<$Res> {
  __$FeeTotalsCopyWithImpl(this._self, this._then);

  final _FeeTotals _self;
  final $Res Function(_FeeTotals) _then;

/// Create a copy of FeeTotals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? invoices = null,Object? billed = null,Object? concessions = null,Object? paid = null,Object? outstanding = null,Object? overdue = null,Object? credit = null,}) {
  return _then(_FeeTotals(
invoices: null == invoices ? _self.invoices : invoices // ignore: cast_nullable_to_non_nullable
as int,billed: null == billed ? _self.billed : billed // ignore: cast_nullable_to_non_nullable
as String,concessions: null == concessions ? _self.concessions : concessions // ignore: cast_nullable_to_non_nullable
as String,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as String,outstanding: null == outstanding ? _self.outstanding : outstanding // ignore: cast_nullable_to_non_nullable
as String,overdue: null == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as String,credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FeeChild {

@JsonKey(name: 'student_id') int? get studentId; String get name;@JsonKey(name: 'std_id') String get stdId;@JsonKey(name: 'account_number') String get accountNumber; FeeTotals get totals; List<Invoice> get invoices;
/// Create a copy of FeeChild
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeeChildCopyWith<FeeChild> get copyWith => _$FeeChildCopyWithImpl<FeeChild>(this as FeeChild, _$identity);

  /// Serializes this FeeChild to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeeChild;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeeChild&&(identical(other.studentId, _this.studentId) || other.studentId == _this.studentId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.stdId, _this.stdId) || other.stdId == _this.stdId)&&(identical(other.accountNumber, _this.accountNumber) || other.accountNumber == _this.accountNumber)&&(identical(other.totals, _this.totals) || other.totals == _this.totals)&&const DeepCollectionEquality().equals(other.invoices, _this.invoices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeeChild;
  return Object.hash(runtimeType,_this.studentId,_this.name,_this.stdId,_this.accountNumber,_this.totals,const DeepCollectionEquality().hash(_this.invoices));
}

@override
String toString() {
  final _this = this as FeeChild;
  return 'FeeChild(studentId: ${_this.studentId}, name: ${_this.name}, stdId: ${_this.stdId}, accountNumber: ${_this.accountNumber}, totals: ${_this.totals}, invoices: ${_this.invoices})';
}


}

/// @nodoc
abstract mixin class $FeeChildCopyWith<$Res>  {
  factory $FeeChildCopyWith(FeeChild value, $Res Function(FeeChild) _then) = _$FeeChildCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'student_id') int? studentId, String name,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'account_number') String accountNumber, FeeTotals totals, List<Invoice> invoices
});


$FeeTotalsCopyWith<$Res> get totals;

}
/// @nodoc
class _$FeeChildCopyWithImpl<$Res>
    implements $FeeChildCopyWith<$Res> {
  _$FeeChildCopyWithImpl(this._self, this._then);

  final FeeChild _self;
  final $Res Function(FeeChild) _then;

/// Create a copy of FeeChild
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? studentId = freezed,Object? name = null,Object? stdId = null,Object? accountNumber = null,Object? totals = null,Object? invoices = null,}) {
  return _then(FeeChild(
studentId: freezed == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,accountNumber: null == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as FeeTotals,invoices: null == invoices ? _self.invoices : invoices // ignore: cast_nullable_to_non_nullable
as List<Invoice>,
  ));
}
/// Create a copy of FeeChild
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeeTotalsCopyWith<$Res> get totals {
  
  return $FeeTotalsCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [FeeChild].
extension FeeChildPatterns on FeeChild {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeeChild value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeeChild() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeeChild value)  $default,){
final _that = this;
switch (_that) {
case _FeeChild():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeeChild value)?  $default,){
final _that = this;
switch (_that) {
case _FeeChild() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'student_id')  int? studentId,  String name, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'account_number')  String accountNumber,  FeeTotals totals,  List<Invoice> invoices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeeChild() when $default != null:
return $default(_that.studentId,_that.name,_that.stdId,_that.accountNumber,_that.totals,_that.invoices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'student_id')  int? studentId,  String name, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'account_number')  String accountNumber,  FeeTotals totals,  List<Invoice> invoices)  $default,) {final _that = this;
switch (_that) {
case _FeeChild():
return $default(_that.studentId,_that.name,_that.stdId,_that.accountNumber,_that.totals,_that.invoices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'student_id')  int? studentId,  String name, @JsonKey(name: 'std_id')  String stdId, @JsonKey(name: 'account_number')  String accountNumber,  FeeTotals totals,  List<Invoice> invoices)?  $default,) {final _that = this;
switch (_that) {
case _FeeChild() when $default != null:
return $default(_that.studentId,_that.name,_that.stdId,_that.accountNumber,_that.totals,_that.invoices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeeChild implements FeeChild {
  const _FeeChild({@JsonKey(name: 'student_id') this.studentId, this.name = '', @JsonKey(name: 'std_id') this.stdId = '', @JsonKey(name: 'account_number') this.accountNumber = '', this.totals = const FeeTotals(),  List<Invoice> invoices = const <Invoice>[]}): _invoices = invoices;
  factory _FeeChild.fromJson(Map<String, dynamic> json) => _$FeeChildFromJson(json);

@override@JsonKey(name: 'student_id') final  int? studentId;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'std_id') final  String stdId;
@override@JsonKey(name: 'account_number') final  String accountNumber;
@override@JsonKey() final  FeeTotals totals;
 final  List<Invoice> _invoices;
@override@JsonKey() List<Invoice> get invoices {
  if (_invoices is EqualUnmodifiableListView) return _invoices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_invoices);
}


/// Create a copy of FeeChild
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeeChildCopyWith<_FeeChild> get copyWith => __$FeeChildCopyWithImpl<_FeeChild>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeeChildToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeeChild&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.name, name) || other.name == name)&&(identical(other.stdId, stdId) || other.stdId == stdId)&&(identical(other.accountNumber, accountNumber) || other.accountNumber == accountNumber)&&(identical(other.totals, totals) || other.totals == totals)&&const DeepCollectionEquality().equals(other.invoices, _invoices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,studentId,name,stdId,accountNumber,totals,const DeepCollectionEquality().hash(_invoices));
}

@override
String toString() {
    return 'FeeChild(studentId: $studentId, name: $name, stdId: $stdId, accountNumber: $accountNumber, totals: $totals, invoices: $invoices)';
}


}

/// @nodoc
abstract mixin class _$FeeChildCopyWith<$Res> implements $FeeChildCopyWith<$Res> {
  factory _$FeeChildCopyWith(_FeeChild value, $Res Function(_FeeChild) _then) = __$FeeChildCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'student_id') int? studentId, String name,@JsonKey(name: 'std_id') String stdId,@JsonKey(name: 'account_number') String accountNumber, FeeTotals totals, List<Invoice> invoices
});


@override $FeeTotalsCopyWith<$Res> get totals;

}
/// @nodoc
class __$FeeChildCopyWithImpl<$Res>
    implements _$FeeChildCopyWith<$Res> {
  __$FeeChildCopyWithImpl(this._self, this._then);

  final _FeeChild _self;
  final $Res Function(_FeeChild) _then;

/// Create a copy of FeeChild
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? studentId = freezed,Object? name = null,Object? stdId = null,Object? accountNumber = null,Object? totals = null,Object? invoices = null,}) {
  return _then(_FeeChild(
studentId: freezed == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stdId: null == stdId ? _self.stdId : stdId // ignore: cast_nullable_to_non_nullable
as String,accountNumber: null == accountNumber ? _self.accountNumber : accountNumber // ignore: cast_nullable_to_non_nullable
as String,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as FeeTotals,invoices: null == invoices ? _self._invoices : invoices // ignore: cast_nullable_to_non_nullable
as List<Invoice>,
  ));
}

/// Create a copy of FeeChild
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeeTotalsCopyWith<$Res> get totals {
  
  return $FeeTotalsCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// @nodoc
mixin _$Invoice {

 int get id;@JsonKey(name: 'invoice_number') String get invoiceNumber;@JsonKey(name: 'period_label') String get periodLabel;@JsonKey(name: 'issue_date') String? get issueDate;@JsonKey(name: 'due_date') String? get dueDate; String get status;@JsonKey(name: 'is_overdue') bool get isOverdue;@JsonKey(name: 'gross_amount') String get grossAmount;@JsonKey(name: 'concession_amount') String get concessionAmount;@JsonKey(name: 'net_amount') String get netAmount;@JsonKey(name: 'paid_amount') String get paidAmount;@JsonKey(name: 'outstanding_amount') String get outstandingAmount; List<InvoiceLine> get lines; List<FeePayment> get payments;
/// Create a copy of Invoice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceCopyWith<Invoice> get copyWith => _$InvoiceCopyWithImpl<Invoice>(this as Invoice, _$identity);

  /// Serializes this Invoice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Invoice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Invoice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.invoiceNumber, _this.invoiceNumber) || other.invoiceNumber == _this.invoiceNumber)&&(identical(other.periodLabel, _this.periodLabel) || other.periodLabel == _this.periodLabel)&&(identical(other.issueDate, _this.issueDate) || other.issueDate == _this.issueDate)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.isOverdue, _this.isOverdue) || other.isOverdue == _this.isOverdue)&&(identical(other.grossAmount, _this.grossAmount) || other.grossAmount == _this.grossAmount)&&(identical(other.concessionAmount, _this.concessionAmount) || other.concessionAmount == _this.concessionAmount)&&(identical(other.netAmount, _this.netAmount) || other.netAmount == _this.netAmount)&&(identical(other.paidAmount, _this.paidAmount) || other.paidAmount == _this.paidAmount)&&(identical(other.outstandingAmount, _this.outstandingAmount) || other.outstandingAmount == _this.outstandingAmount)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&const DeepCollectionEquality().equals(other.payments, _this.payments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Invoice;
  return Object.hash(runtimeType,_this.id,_this.invoiceNumber,_this.periodLabel,_this.issueDate,_this.dueDate,_this.status,_this.isOverdue,_this.grossAmount,_this.concessionAmount,_this.netAmount,_this.paidAmount,_this.outstandingAmount,const DeepCollectionEquality().hash(_this.lines),const DeepCollectionEquality().hash(_this.payments));
}

@override
String toString() {
  final _this = this as Invoice;
  return 'Invoice(id: ${_this.id}, invoiceNumber: ${_this.invoiceNumber}, periodLabel: ${_this.periodLabel}, issueDate: ${_this.issueDate}, dueDate: ${_this.dueDate}, status: ${_this.status}, isOverdue: ${_this.isOverdue}, grossAmount: ${_this.grossAmount}, concessionAmount: ${_this.concessionAmount}, netAmount: ${_this.netAmount}, paidAmount: ${_this.paidAmount}, outstandingAmount: ${_this.outstandingAmount}, lines: ${_this.lines}, payments: ${_this.payments})';
}


}

/// @nodoc
abstract mixin class $InvoiceCopyWith<$Res>  {
  factory $InvoiceCopyWith(Invoice value, $Res Function(Invoice) _then) = _$InvoiceCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'invoice_number') String invoiceNumber,@JsonKey(name: 'period_label') String periodLabel,@JsonKey(name: 'issue_date') String? issueDate,@JsonKey(name: 'due_date') String? dueDate, String status,@JsonKey(name: 'is_overdue') bool isOverdue,@JsonKey(name: 'gross_amount') String grossAmount,@JsonKey(name: 'concession_amount') String concessionAmount,@JsonKey(name: 'net_amount') String netAmount,@JsonKey(name: 'paid_amount') String paidAmount,@JsonKey(name: 'outstanding_amount') String outstandingAmount, List<InvoiceLine> lines, List<FeePayment> payments
});




}
/// @nodoc
class _$InvoiceCopyWithImpl<$Res>
    implements $InvoiceCopyWith<$Res> {
  _$InvoiceCopyWithImpl(this._self, this._then);

  final Invoice _self;
  final $Res Function(Invoice) _then;

/// Create a copy of Invoice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? invoiceNumber = null,Object? periodLabel = null,Object? issueDate = freezed,Object? dueDate = freezed,Object? status = null,Object? isOverdue = null,Object? grossAmount = null,Object? concessionAmount = null,Object? netAmount = null,Object? paidAmount = null,Object? outstandingAmount = null,Object? lines = null,Object? payments = null,}) {
  return _then(Invoice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,periodLabel: null == periodLabel ? _self.periodLabel : periodLabel // ignore: cast_nullable_to_non_nullable
as String,issueDate: freezed == issueDate ? _self.issueDate : issueDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,isOverdue: null == isOverdue ? _self.isOverdue : isOverdue // ignore: cast_nullable_to_non_nullable
as bool,grossAmount: null == grossAmount ? _self.grossAmount : grossAmount // ignore: cast_nullable_to_non_nullable
as String,concessionAmount: null == concessionAmount ? _self.concessionAmount : concessionAmount // ignore: cast_nullable_to_non_nullable
as String,netAmount: null == netAmount ? _self.netAmount : netAmount // ignore: cast_nullable_to_non_nullable
as String,paidAmount: null == paidAmount ? _self.paidAmount : paidAmount // ignore: cast_nullable_to_non_nullable
as String,outstandingAmount: null == outstandingAmount ? _self.outstandingAmount : outstandingAmount // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<InvoiceLine>,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as List<FeePayment>,
  ));
}

}


/// Adds pattern-matching-related methods to [Invoice].
extension InvoicePatterns on Invoice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Invoice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Invoice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Invoice value)  $default,){
final _that = this;
switch (_that) {
case _Invoice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Invoice value)?  $default,){
final _that = this;
switch (_that) {
case _Invoice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'invoice_number')  String invoiceNumber, @JsonKey(name: 'period_label')  String periodLabel, @JsonKey(name: 'issue_date')  String? issueDate, @JsonKey(name: 'due_date')  String? dueDate,  String status, @JsonKey(name: 'is_overdue')  bool isOverdue, @JsonKey(name: 'gross_amount')  String grossAmount, @JsonKey(name: 'concession_amount')  String concessionAmount, @JsonKey(name: 'net_amount')  String netAmount, @JsonKey(name: 'paid_amount')  String paidAmount, @JsonKey(name: 'outstanding_amount')  String outstandingAmount,  List<InvoiceLine> lines,  List<FeePayment> payments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Invoice() when $default != null:
return $default(_that.id,_that.invoiceNumber,_that.periodLabel,_that.issueDate,_that.dueDate,_that.status,_that.isOverdue,_that.grossAmount,_that.concessionAmount,_that.netAmount,_that.paidAmount,_that.outstandingAmount,_that.lines,_that.payments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'invoice_number')  String invoiceNumber, @JsonKey(name: 'period_label')  String periodLabel, @JsonKey(name: 'issue_date')  String? issueDate, @JsonKey(name: 'due_date')  String? dueDate,  String status, @JsonKey(name: 'is_overdue')  bool isOverdue, @JsonKey(name: 'gross_amount')  String grossAmount, @JsonKey(name: 'concession_amount')  String concessionAmount, @JsonKey(name: 'net_amount')  String netAmount, @JsonKey(name: 'paid_amount')  String paidAmount, @JsonKey(name: 'outstanding_amount')  String outstandingAmount,  List<InvoiceLine> lines,  List<FeePayment> payments)  $default,) {final _that = this;
switch (_that) {
case _Invoice():
return $default(_that.id,_that.invoiceNumber,_that.periodLabel,_that.issueDate,_that.dueDate,_that.status,_that.isOverdue,_that.grossAmount,_that.concessionAmount,_that.netAmount,_that.paidAmount,_that.outstandingAmount,_that.lines,_that.payments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'invoice_number')  String invoiceNumber, @JsonKey(name: 'period_label')  String periodLabel, @JsonKey(name: 'issue_date')  String? issueDate, @JsonKey(name: 'due_date')  String? dueDate,  String status, @JsonKey(name: 'is_overdue')  bool isOverdue, @JsonKey(name: 'gross_amount')  String grossAmount, @JsonKey(name: 'concession_amount')  String concessionAmount, @JsonKey(name: 'net_amount')  String netAmount, @JsonKey(name: 'paid_amount')  String paidAmount, @JsonKey(name: 'outstanding_amount')  String outstandingAmount,  List<InvoiceLine> lines,  List<FeePayment> payments)?  $default,) {final _that = this;
switch (_that) {
case _Invoice() when $default != null:
return $default(_that.id,_that.invoiceNumber,_that.periodLabel,_that.issueDate,_that.dueDate,_that.status,_that.isOverdue,_that.grossAmount,_that.concessionAmount,_that.netAmount,_that.paidAmount,_that.outstandingAmount,_that.lines,_that.payments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Invoice implements Invoice {
  const _Invoice({required this.id, @JsonKey(name: 'invoice_number') this.invoiceNumber = '', @JsonKey(name: 'period_label') this.periodLabel = '', @JsonKey(name: 'issue_date') this.issueDate, @JsonKey(name: 'due_date') this.dueDate, this.status = '', @JsonKey(name: 'is_overdue') this.isOverdue = false, @JsonKey(name: 'gross_amount') this.grossAmount = '0.00', @JsonKey(name: 'concession_amount') this.concessionAmount = '0.00', @JsonKey(name: 'net_amount') this.netAmount = '0.00', @JsonKey(name: 'paid_amount') this.paidAmount = '0.00', @JsonKey(name: 'outstanding_amount') this.outstandingAmount = '0.00',  List<InvoiceLine> lines = const <InvoiceLine>[],  List<FeePayment> payments = const <FeePayment>[]}): _lines = lines,_payments = payments;
  factory _Invoice.fromJson(Map<String, dynamic> json) => _$InvoiceFromJson(json);

@override final  int id;
@override@JsonKey(name: 'invoice_number') final  String invoiceNumber;
@override@JsonKey(name: 'period_label') final  String periodLabel;
@override@JsonKey(name: 'issue_date') final  String? issueDate;
@override@JsonKey(name: 'due_date') final  String? dueDate;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'is_overdue') final  bool isOverdue;
@override@JsonKey(name: 'gross_amount') final  String grossAmount;
@override@JsonKey(name: 'concession_amount') final  String concessionAmount;
@override@JsonKey(name: 'net_amount') final  String netAmount;
@override@JsonKey(name: 'paid_amount') final  String paidAmount;
@override@JsonKey(name: 'outstanding_amount') final  String outstandingAmount;
 final  List<InvoiceLine> _lines;
@override@JsonKey() List<InvoiceLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

 final  List<FeePayment> _payments;
@override@JsonKey() List<FeePayment> get payments {
  if (_payments is EqualUnmodifiableListView) return _payments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_payments);
}


/// Create a copy of Invoice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceCopyWith<_Invoice> get copyWith => __$InvoiceCopyWithImpl<_Invoice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvoiceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Invoice&&(identical(other.id, id) || other.id == id)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.periodLabel, periodLabel) || other.periodLabel == periodLabel)&&(identical(other.issueDate, issueDate) || other.issueDate == issueDate)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.isOverdue, isOverdue) || other.isOverdue == isOverdue)&&(identical(other.grossAmount, grossAmount) || other.grossAmount == grossAmount)&&(identical(other.concessionAmount, concessionAmount) || other.concessionAmount == concessionAmount)&&(identical(other.netAmount, netAmount) || other.netAmount == netAmount)&&(identical(other.paidAmount, paidAmount) || other.paidAmount == paidAmount)&&(identical(other.outstandingAmount, outstandingAmount) || other.outstandingAmount == outstandingAmount)&&const DeepCollectionEquality().equals(other.lines, _lines)&&const DeepCollectionEquality().equals(other.payments, _payments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,invoiceNumber,periodLabel,issueDate,dueDate,status,isOverdue,grossAmount,concessionAmount,netAmount,paidAmount,outstandingAmount,const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_payments));
}

@override
String toString() {
    return 'Invoice(id: $id, invoiceNumber: $invoiceNumber, periodLabel: $periodLabel, issueDate: $issueDate, dueDate: $dueDate, status: $status, isOverdue: $isOverdue, grossAmount: $grossAmount, concessionAmount: $concessionAmount, netAmount: $netAmount, paidAmount: $paidAmount, outstandingAmount: $outstandingAmount, lines: $lines, payments: $payments)';
}


}

/// @nodoc
abstract mixin class _$InvoiceCopyWith<$Res> implements $InvoiceCopyWith<$Res> {
  factory _$InvoiceCopyWith(_Invoice value, $Res Function(_Invoice) _then) = __$InvoiceCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'invoice_number') String invoiceNumber,@JsonKey(name: 'period_label') String periodLabel,@JsonKey(name: 'issue_date') String? issueDate,@JsonKey(name: 'due_date') String? dueDate, String status,@JsonKey(name: 'is_overdue') bool isOverdue,@JsonKey(name: 'gross_amount') String grossAmount,@JsonKey(name: 'concession_amount') String concessionAmount,@JsonKey(name: 'net_amount') String netAmount,@JsonKey(name: 'paid_amount') String paidAmount,@JsonKey(name: 'outstanding_amount') String outstandingAmount, List<InvoiceLine> lines, List<FeePayment> payments
});




}
/// @nodoc
class __$InvoiceCopyWithImpl<$Res>
    implements _$InvoiceCopyWith<$Res> {
  __$InvoiceCopyWithImpl(this._self, this._then);

  final _Invoice _self;
  final $Res Function(_Invoice) _then;

/// Create a copy of Invoice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? invoiceNumber = null,Object? periodLabel = null,Object? issueDate = freezed,Object? dueDate = freezed,Object? status = null,Object? isOverdue = null,Object? grossAmount = null,Object? concessionAmount = null,Object? netAmount = null,Object? paidAmount = null,Object? outstandingAmount = null,Object? lines = null,Object? payments = null,}) {
  return _then(_Invoice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,periodLabel: null == periodLabel ? _self.periodLabel : periodLabel // ignore: cast_nullable_to_non_nullable
as String,issueDate: freezed == issueDate ? _self.issueDate : issueDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,isOverdue: null == isOverdue ? _self.isOverdue : isOverdue // ignore: cast_nullable_to_non_nullable
as bool,grossAmount: null == grossAmount ? _self.grossAmount : grossAmount // ignore: cast_nullable_to_non_nullable
as String,concessionAmount: null == concessionAmount ? _self.concessionAmount : concessionAmount // ignore: cast_nullable_to_non_nullable
as String,netAmount: null == netAmount ? _self.netAmount : netAmount // ignore: cast_nullable_to_non_nullable
as String,paidAmount: null == paidAmount ? _self.paidAmount : paidAmount // ignore: cast_nullable_to_non_nullable
as String,outstandingAmount: null == outstandingAmount ? _self.outstandingAmount : outstandingAmount // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<InvoiceLine>,payments: null == payments ? _self._payments : payments // ignore: cast_nullable_to_non_nullable
as List<FeePayment>,
  ));
}


}


/// @nodoc
mixin _$InvoiceLine {

@JsonKey(name: 'fee_head') String get feeHead; String get description;@JsonKey(name: 'gross_amount') String get grossAmount;@JsonKey(name: 'concession_amount') String get concessionAmount;@JsonKey(name: 'net_amount') String get netAmount;
/// Create a copy of InvoiceLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceLineCopyWith<InvoiceLine> get copyWith => _$InvoiceLineCopyWithImpl<InvoiceLine>(this as InvoiceLine, _$identity);

  /// Serializes this InvoiceLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InvoiceLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvoiceLine&&(identical(other.feeHead, _this.feeHead) || other.feeHead == _this.feeHead)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.grossAmount, _this.grossAmount) || other.grossAmount == _this.grossAmount)&&(identical(other.concessionAmount, _this.concessionAmount) || other.concessionAmount == _this.concessionAmount)&&(identical(other.netAmount, _this.netAmount) || other.netAmount == _this.netAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InvoiceLine;
  return Object.hash(runtimeType,_this.feeHead,_this.description,_this.grossAmount,_this.concessionAmount,_this.netAmount);
}

@override
String toString() {
  final _this = this as InvoiceLine;
  return 'InvoiceLine(feeHead: ${_this.feeHead}, description: ${_this.description}, grossAmount: ${_this.grossAmount}, concessionAmount: ${_this.concessionAmount}, netAmount: ${_this.netAmount})';
}


}

/// @nodoc
abstract mixin class $InvoiceLineCopyWith<$Res>  {
  factory $InvoiceLineCopyWith(InvoiceLine value, $Res Function(InvoiceLine) _then) = _$InvoiceLineCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'fee_head') String feeHead, String description,@JsonKey(name: 'gross_amount') String grossAmount,@JsonKey(name: 'concession_amount') String concessionAmount,@JsonKey(name: 'net_amount') String netAmount
});




}
/// @nodoc
class _$InvoiceLineCopyWithImpl<$Res>
    implements $InvoiceLineCopyWith<$Res> {
  _$InvoiceLineCopyWithImpl(this._self, this._then);

  final InvoiceLine _self;
  final $Res Function(InvoiceLine) _then;

/// Create a copy of InvoiceLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? feeHead = null,Object? description = null,Object? grossAmount = null,Object? concessionAmount = null,Object? netAmount = null,}) {
  return _then(InvoiceLine(
feeHead: null == feeHead ? _self.feeHead : feeHead // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,grossAmount: null == grossAmount ? _self.grossAmount : grossAmount // ignore: cast_nullable_to_non_nullable
as String,concessionAmount: null == concessionAmount ? _self.concessionAmount : concessionAmount // ignore: cast_nullable_to_non_nullable
as String,netAmount: null == netAmount ? _self.netAmount : netAmount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InvoiceLine].
extension InvoiceLinePatterns on InvoiceLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvoiceLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvoiceLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvoiceLine value)  $default,){
final _that = this;
switch (_that) {
case _InvoiceLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvoiceLine value)?  $default,){
final _that = this;
switch (_that) {
case _InvoiceLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'fee_head')  String feeHead,  String description, @JsonKey(name: 'gross_amount')  String grossAmount, @JsonKey(name: 'concession_amount')  String concessionAmount, @JsonKey(name: 'net_amount')  String netAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvoiceLine() when $default != null:
return $default(_that.feeHead,_that.description,_that.grossAmount,_that.concessionAmount,_that.netAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'fee_head')  String feeHead,  String description, @JsonKey(name: 'gross_amount')  String grossAmount, @JsonKey(name: 'concession_amount')  String concessionAmount, @JsonKey(name: 'net_amount')  String netAmount)  $default,) {final _that = this;
switch (_that) {
case _InvoiceLine():
return $default(_that.feeHead,_that.description,_that.grossAmount,_that.concessionAmount,_that.netAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'fee_head')  String feeHead,  String description, @JsonKey(name: 'gross_amount')  String grossAmount, @JsonKey(name: 'concession_amount')  String concessionAmount, @JsonKey(name: 'net_amount')  String netAmount)?  $default,) {final _that = this;
switch (_that) {
case _InvoiceLine() when $default != null:
return $default(_that.feeHead,_that.description,_that.grossAmount,_that.concessionAmount,_that.netAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InvoiceLine implements InvoiceLine {
  const _InvoiceLine({@JsonKey(name: 'fee_head') this.feeHead = '', this.description = '', @JsonKey(name: 'gross_amount') this.grossAmount = '0.00', @JsonKey(name: 'concession_amount') this.concessionAmount = '0.00', @JsonKey(name: 'net_amount') this.netAmount = '0.00'});
  factory _InvoiceLine.fromJson(Map<String, dynamic> json) => _$InvoiceLineFromJson(json);

@override@JsonKey(name: 'fee_head') final  String feeHead;
@override@JsonKey() final  String description;
@override@JsonKey(name: 'gross_amount') final  String grossAmount;
@override@JsonKey(name: 'concession_amount') final  String concessionAmount;
@override@JsonKey(name: 'net_amount') final  String netAmount;

/// Create a copy of InvoiceLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceLineCopyWith<_InvoiceLine> get copyWith => __$InvoiceLineCopyWithImpl<_InvoiceLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InvoiceLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvoiceLine&&(identical(other.feeHead, feeHead) || other.feeHead == feeHead)&&(identical(other.description, description) || other.description == description)&&(identical(other.grossAmount, grossAmount) || other.grossAmount == grossAmount)&&(identical(other.concessionAmount, concessionAmount) || other.concessionAmount == concessionAmount)&&(identical(other.netAmount, netAmount) || other.netAmount == netAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,feeHead,description,grossAmount,concessionAmount,netAmount);
}

@override
String toString() {
    return 'InvoiceLine(feeHead: $feeHead, description: $description, grossAmount: $grossAmount, concessionAmount: $concessionAmount, netAmount: $netAmount)';
}


}

/// @nodoc
abstract mixin class _$InvoiceLineCopyWith<$Res> implements $InvoiceLineCopyWith<$Res> {
  factory _$InvoiceLineCopyWith(_InvoiceLine value, $Res Function(_InvoiceLine) _then) = __$InvoiceLineCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'fee_head') String feeHead, String description,@JsonKey(name: 'gross_amount') String grossAmount,@JsonKey(name: 'concession_amount') String concessionAmount,@JsonKey(name: 'net_amount') String netAmount
});




}
/// @nodoc
class __$InvoiceLineCopyWithImpl<$Res>
    implements _$InvoiceLineCopyWith<$Res> {
  __$InvoiceLineCopyWithImpl(this._self, this._then);

  final _InvoiceLine _self;
  final $Res Function(_InvoiceLine) _then;

/// Create a copy of InvoiceLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? feeHead = null,Object? description = null,Object? grossAmount = null,Object? concessionAmount = null,Object? netAmount = null,}) {
  return _then(_InvoiceLine(
feeHead: null == feeHead ? _self.feeHead : feeHead // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,grossAmount: null == grossAmount ? _self.grossAmount : grossAmount // ignore: cast_nullable_to_non_nullable
as String,concessionAmount: null == concessionAmount ? _self.concessionAmount : concessionAmount // ignore: cast_nullable_to_non_nullable
as String,netAmount: null == netAmount ? _self.netAmount : netAmount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FeePayment {

@JsonKey(name: 'payment_number') String get paymentNumber;@JsonKey(name: 'receipt_number') String get receiptNumber; String get method; String get amount;@JsonKey(name: 'received_date') String? get receivedDate;
/// Create a copy of FeePayment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeePaymentCopyWith<FeePayment> get copyWith => _$FeePaymentCopyWithImpl<FeePayment>(this as FeePayment, _$identity);

  /// Serializes this FeePayment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeePayment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeePayment&&(identical(other.paymentNumber, _this.paymentNumber) || other.paymentNumber == _this.paymentNumber)&&(identical(other.receiptNumber, _this.receiptNumber) || other.receiptNumber == _this.receiptNumber)&&(identical(other.method, _this.method) || other.method == _this.method)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.receivedDate, _this.receivedDate) || other.receivedDate == _this.receivedDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeePayment;
  return Object.hash(runtimeType,_this.paymentNumber,_this.receiptNumber,_this.method,_this.amount,_this.receivedDate);
}

@override
String toString() {
  final _this = this as FeePayment;
  return 'FeePayment(paymentNumber: ${_this.paymentNumber}, receiptNumber: ${_this.receiptNumber}, method: ${_this.method}, amount: ${_this.amount}, receivedDate: ${_this.receivedDate})';
}


}

/// @nodoc
abstract mixin class $FeePaymentCopyWith<$Res>  {
  factory $FeePaymentCopyWith(FeePayment value, $Res Function(FeePayment) _then) = _$FeePaymentCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'payment_number') String paymentNumber,@JsonKey(name: 'receipt_number') String receiptNumber, String method, String amount,@JsonKey(name: 'received_date') String? receivedDate
});




}
/// @nodoc
class _$FeePaymentCopyWithImpl<$Res>
    implements $FeePaymentCopyWith<$Res> {
  _$FeePaymentCopyWithImpl(this._self, this._then);

  final FeePayment _self;
  final $Res Function(FeePayment) _then;

/// Create a copy of FeePayment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paymentNumber = null,Object? receiptNumber = null,Object? method = null,Object? amount = null,Object? receivedDate = freezed,}) {
  return _then(FeePayment(
paymentNumber: null == paymentNumber ? _self.paymentNumber : paymentNumber // ignore: cast_nullable_to_non_nullable
as String,receiptNumber: null == receiptNumber ? _self.receiptNumber : receiptNumber // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,receivedDate: freezed == receivedDate ? _self.receivedDate : receivedDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FeePayment].
extension FeePaymentPatterns on FeePayment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeePayment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeePayment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeePayment value)  $default,){
final _that = this;
switch (_that) {
case _FeePayment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeePayment value)?  $default,){
final _that = this;
switch (_that) {
case _FeePayment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'payment_number')  String paymentNumber, @JsonKey(name: 'receipt_number')  String receiptNumber,  String method,  String amount, @JsonKey(name: 'received_date')  String? receivedDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeePayment() when $default != null:
return $default(_that.paymentNumber,_that.receiptNumber,_that.method,_that.amount,_that.receivedDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'payment_number')  String paymentNumber, @JsonKey(name: 'receipt_number')  String receiptNumber,  String method,  String amount, @JsonKey(name: 'received_date')  String? receivedDate)  $default,) {final _that = this;
switch (_that) {
case _FeePayment():
return $default(_that.paymentNumber,_that.receiptNumber,_that.method,_that.amount,_that.receivedDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'payment_number')  String paymentNumber, @JsonKey(name: 'receipt_number')  String receiptNumber,  String method,  String amount, @JsonKey(name: 'received_date')  String? receivedDate)?  $default,) {final _that = this;
switch (_that) {
case _FeePayment() when $default != null:
return $default(_that.paymentNumber,_that.receiptNumber,_that.method,_that.amount,_that.receivedDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeePayment implements FeePayment {
  const _FeePayment({@JsonKey(name: 'payment_number') this.paymentNumber = '', @JsonKey(name: 'receipt_number') this.receiptNumber = '', this.method = '', this.amount = '0.00', @JsonKey(name: 'received_date') this.receivedDate});
  factory _FeePayment.fromJson(Map<String, dynamic> json) => _$FeePaymentFromJson(json);

@override@JsonKey(name: 'payment_number') final  String paymentNumber;
@override@JsonKey(name: 'receipt_number') final  String receiptNumber;
@override@JsonKey() final  String method;
@override@JsonKey() final  String amount;
@override@JsonKey(name: 'received_date') final  String? receivedDate;

/// Create a copy of FeePayment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeePaymentCopyWith<_FeePayment> get copyWith => __$FeePaymentCopyWithImpl<_FeePayment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeePaymentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeePayment&&(identical(other.paymentNumber, paymentNumber) || other.paymentNumber == paymentNumber)&&(identical(other.receiptNumber, receiptNumber) || other.receiptNumber == receiptNumber)&&(identical(other.method, method) || other.method == method)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.receivedDate, receivedDate) || other.receivedDate == receivedDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,paymentNumber,receiptNumber,method,amount,receivedDate);
}

@override
String toString() {
    return 'FeePayment(paymentNumber: $paymentNumber, receiptNumber: $receiptNumber, method: $method, amount: $amount, receivedDate: $receivedDate)';
}


}

/// @nodoc
abstract mixin class _$FeePaymentCopyWith<$Res> implements $FeePaymentCopyWith<$Res> {
  factory _$FeePaymentCopyWith(_FeePayment value, $Res Function(_FeePayment) _then) = __$FeePaymentCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'payment_number') String paymentNumber,@JsonKey(name: 'receipt_number') String receiptNumber, String method, String amount,@JsonKey(name: 'received_date') String? receivedDate
});




}
/// @nodoc
class __$FeePaymentCopyWithImpl<$Res>
    implements _$FeePaymentCopyWith<$Res> {
  __$FeePaymentCopyWithImpl(this._self, this._then);

  final _FeePayment _self;
  final $Res Function(_FeePayment) _then;

/// Create a copy of FeePayment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paymentNumber = null,Object? receiptNumber = null,Object? method = null,Object? amount = null,Object? receivedDate = freezed,}) {
  return _then(_FeePayment(
paymentNumber: null == paymentNumber ? _self.paymentNumber : paymentNumber // ignore: cast_nullable_to_non_nullable
as String,receiptNumber: null == receiptNumber ? _self.receiptNumber : receiptNumber // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,receivedDate: freezed == receivedDate ? _self.receivedDate : receivedDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
