// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_leave.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaveBalance {

@JsonKey(name: 'leave_type') String get leaveType; String get code; String get name;@JsonKey(name: 'deducts_balance') bool get deductsBalance;@JsonKey(name: 'counts_as_paid') bool get countsAsPaid; String get opening; String get granted; String get remaining; String get used;
/// Create a copy of LeaveBalance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveBalanceCopyWith<LeaveBalance> get copyWith => _$LeaveBalanceCopyWithImpl<LeaveBalance>(this as LeaveBalance, _$identity);

  /// Serializes this LeaveBalance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaveBalance;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveBalance&&(identical(other.leaveType, _this.leaveType) || other.leaveType == _this.leaveType)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.deductsBalance, _this.deductsBalance) || other.deductsBalance == _this.deductsBalance)&&(identical(other.countsAsPaid, _this.countsAsPaid) || other.countsAsPaid == _this.countsAsPaid)&&(identical(other.opening, _this.opening) || other.opening == _this.opening)&&(identical(other.granted, _this.granted) || other.granted == _this.granted)&&(identical(other.remaining, _this.remaining) || other.remaining == _this.remaining)&&(identical(other.used, _this.used) || other.used == _this.used));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaveBalance;
  return Object.hash(runtimeType,_this.leaveType,_this.code,_this.name,_this.deductsBalance,_this.countsAsPaid,_this.opening,_this.granted,_this.remaining,_this.used);
}

@override
String toString() {
  final _this = this as LeaveBalance;
  return 'LeaveBalance(leaveType: ${_this.leaveType}, code: ${_this.code}, name: ${_this.name}, deductsBalance: ${_this.deductsBalance}, countsAsPaid: ${_this.countsAsPaid}, opening: ${_this.opening}, granted: ${_this.granted}, remaining: ${_this.remaining}, used: ${_this.used})';
}


}

/// @nodoc
abstract mixin class $LeaveBalanceCopyWith<$Res>  {
  factory $LeaveBalanceCopyWith(LeaveBalance value, $Res Function(LeaveBalance) _then) = _$LeaveBalanceCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'leave_type') String leaveType, String code, String name,@JsonKey(name: 'deducts_balance') bool deductsBalance,@JsonKey(name: 'counts_as_paid') bool countsAsPaid, String opening, String granted, String remaining, String used
});




}
/// @nodoc
class _$LeaveBalanceCopyWithImpl<$Res>
    implements $LeaveBalanceCopyWith<$Res> {
  _$LeaveBalanceCopyWithImpl(this._self, this._then);

  final LeaveBalance _self;
  final $Res Function(LeaveBalance) _then;

/// Create a copy of LeaveBalance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leaveType = null,Object? code = null,Object? name = null,Object? deductsBalance = null,Object? countsAsPaid = null,Object? opening = null,Object? granted = null,Object? remaining = null,Object? used = null,}) {
  return _then(LeaveBalance(
leaveType: null == leaveType ? _self.leaveType : leaveType // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,deductsBalance: null == deductsBalance ? _self.deductsBalance : deductsBalance // ignore: cast_nullable_to_non_nullable
as bool,countsAsPaid: null == countsAsPaid ? _self.countsAsPaid : countsAsPaid // ignore: cast_nullable_to_non_nullable
as bool,opening: null == opening ? _self.opening : opening // ignore: cast_nullable_to_non_nullable
as String,granted: null == granted ? _self.granted : granted // ignore: cast_nullable_to_non_nullable
as String,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as String,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveBalance].
extension LeaveBalancePatterns on LeaveBalance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveBalance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveBalance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveBalance value)  $default,){
final _that = this;
switch (_that) {
case _LeaveBalance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveBalance value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveBalance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'leave_type')  String leaveType,  String code,  String name, @JsonKey(name: 'deducts_balance')  bool deductsBalance, @JsonKey(name: 'counts_as_paid')  bool countsAsPaid,  String opening,  String granted,  String remaining,  String used)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveBalance() when $default != null:
return $default(_that.leaveType,_that.code,_that.name,_that.deductsBalance,_that.countsAsPaid,_that.opening,_that.granted,_that.remaining,_that.used);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'leave_type')  String leaveType,  String code,  String name, @JsonKey(name: 'deducts_balance')  bool deductsBalance, @JsonKey(name: 'counts_as_paid')  bool countsAsPaid,  String opening,  String granted,  String remaining,  String used)  $default,) {final _that = this;
switch (_that) {
case _LeaveBalance():
return $default(_that.leaveType,_that.code,_that.name,_that.deductsBalance,_that.countsAsPaid,_that.opening,_that.granted,_that.remaining,_that.used);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'leave_type')  String leaveType,  String code,  String name, @JsonKey(name: 'deducts_balance')  bool deductsBalance, @JsonKey(name: 'counts_as_paid')  bool countsAsPaid,  String opening,  String granted,  String remaining,  String used)?  $default,) {final _that = this;
switch (_that) {
case _LeaveBalance() when $default != null:
return $default(_that.leaveType,_that.code,_that.name,_that.deductsBalance,_that.countsAsPaid,_that.opening,_that.granted,_that.remaining,_that.used);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveBalance implements LeaveBalance {
  const _LeaveBalance({@JsonKey(name: 'leave_type') required this.leaveType, this.code = '', this.name = '', @JsonKey(name: 'deducts_balance') this.deductsBalance = true, @JsonKey(name: 'counts_as_paid') this.countsAsPaid = true, this.opening = '0', this.granted = '0', this.remaining = '0', this.used = '0'});
  factory _LeaveBalance.fromJson(Map<String, dynamic> json) => _$LeaveBalanceFromJson(json);

@override@JsonKey(name: 'leave_type') final  String leaveType;
@override@JsonKey() final  String code;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'deducts_balance') final  bool deductsBalance;
@override@JsonKey(name: 'counts_as_paid') final  bool countsAsPaid;
@override@JsonKey() final  String opening;
@override@JsonKey() final  String granted;
@override@JsonKey() final  String remaining;
@override@JsonKey() final  String used;

/// Create a copy of LeaveBalance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveBalanceCopyWith<_LeaveBalance> get copyWith => __$LeaveBalanceCopyWithImpl<_LeaveBalance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveBalanceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveBalance&&(identical(other.leaveType, leaveType) || other.leaveType == leaveType)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.deductsBalance, deductsBalance) || other.deductsBalance == deductsBalance)&&(identical(other.countsAsPaid, countsAsPaid) || other.countsAsPaid == countsAsPaid)&&(identical(other.opening, opening) || other.opening == opening)&&(identical(other.granted, granted) || other.granted == granted)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.used, used) || other.used == used));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,leaveType,code,name,deductsBalance,countsAsPaid,opening,granted,remaining,used);
}

@override
String toString() {
    return 'LeaveBalance(leaveType: $leaveType, code: $code, name: $name, deductsBalance: $deductsBalance, countsAsPaid: $countsAsPaid, opening: $opening, granted: $granted, remaining: $remaining, used: $used)';
}


}

/// @nodoc
abstract mixin class _$LeaveBalanceCopyWith<$Res> implements $LeaveBalanceCopyWith<$Res> {
  factory _$LeaveBalanceCopyWith(_LeaveBalance value, $Res Function(_LeaveBalance) _then) = __$LeaveBalanceCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'leave_type') String leaveType, String code, String name,@JsonKey(name: 'deducts_balance') bool deductsBalance,@JsonKey(name: 'counts_as_paid') bool countsAsPaid, String opening, String granted, String remaining, String used
});




}
/// @nodoc
class __$LeaveBalanceCopyWithImpl<$Res>
    implements _$LeaveBalanceCopyWith<$Res> {
  __$LeaveBalanceCopyWithImpl(this._self, this._then);

  final _LeaveBalance _self;
  final $Res Function(_LeaveBalance) _then;

/// Create a copy of LeaveBalance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leaveType = null,Object? code = null,Object? name = null,Object? deductsBalance = null,Object? countsAsPaid = null,Object? opening = null,Object? granted = null,Object? remaining = null,Object? used = null,}) {
  return _then(_LeaveBalance(
leaveType: null == leaveType ? _self.leaveType : leaveType // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,deductsBalance: null == deductsBalance ? _self.deductsBalance : deductsBalance // ignore: cast_nullable_to_non_nullable
as bool,countsAsPaid: null == countsAsPaid ? _self.countsAsPaid : countsAsPaid // ignore: cast_nullable_to_non_nullable
as bool,opening: null == opening ? _self.opening : opening // ignore: cast_nullable_to_non_nullable
as String,granted: null == granted ? _self.granted : granted // ignore: cast_nullable_to_non_nullable
as String,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as String,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PendingAdjustments {

 int get count;@JsonKey(name: 'days_owed') String get daysOwed;
/// Create a copy of PendingAdjustments
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingAdjustmentsCopyWith<PendingAdjustments> get copyWith => _$PendingAdjustmentsCopyWithImpl<PendingAdjustments>(this as PendingAdjustments, _$identity);

  /// Serializes this PendingAdjustments to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PendingAdjustments;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingAdjustments&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.daysOwed, _this.daysOwed) || other.daysOwed == _this.daysOwed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PendingAdjustments;
  return Object.hash(runtimeType,_this.count,_this.daysOwed);
}

@override
String toString() {
  final _this = this as PendingAdjustments;
  return 'PendingAdjustments(count: ${_this.count}, daysOwed: ${_this.daysOwed})';
}


}

/// @nodoc
abstract mixin class $PendingAdjustmentsCopyWith<$Res>  {
  factory $PendingAdjustmentsCopyWith(PendingAdjustments value, $Res Function(PendingAdjustments) _then) = _$PendingAdjustmentsCopyWithImpl;
@useResult
$Res call({
 int count,@JsonKey(name: 'days_owed') String daysOwed
});




}
/// @nodoc
class _$PendingAdjustmentsCopyWithImpl<$Res>
    implements $PendingAdjustmentsCopyWith<$Res> {
  _$PendingAdjustmentsCopyWithImpl(this._self, this._then);

  final PendingAdjustments _self;
  final $Res Function(PendingAdjustments) _then;

/// Create a copy of PendingAdjustments
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? daysOwed = null,}) {
  return _then(PendingAdjustments(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,daysOwed: null == daysOwed ? _self.daysOwed : daysOwed // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingAdjustments].
extension PendingAdjustmentsPatterns on PendingAdjustments {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingAdjustments value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingAdjustments() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingAdjustments value)  $default,){
final _that = this;
switch (_that) {
case _PendingAdjustments():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingAdjustments value)?  $default,){
final _that = this;
switch (_that) {
case _PendingAdjustments() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count, @JsonKey(name: 'days_owed')  String daysOwed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingAdjustments() when $default != null:
return $default(_that.count,_that.daysOwed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count, @JsonKey(name: 'days_owed')  String daysOwed)  $default,) {final _that = this;
switch (_that) {
case _PendingAdjustments():
return $default(_that.count,_that.daysOwed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count, @JsonKey(name: 'days_owed')  String daysOwed)?  $default,) {final _that = this;
switch (_that) {
case _PendingAdjustments() when $default != null:
return $default(_that.count,_that.daysOwed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingAdjustments implements PendingAdjustments {
  const _PendingAdjustments({this.count = 0, @JsonKey(name: 'days_owed') this.daysOwed = '0'});
  factory _PendingAdjustments.fromJson(Map<String, dynamic> json) => _$PendingAdjustmentsFromJson(json);

@override@JsonKey() final  int count;
@override@JsonKey(name: 'days_owed') final  String daysOwed;

/// Create a copy of PendingAdjustments
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingAdjustmentsCopyWith<_PendingAdjustments> get copyWith => __$PendingAdjustmentsCopyWithImpl<_PendingAdjustments>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingAdjustmentsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingAdjustments&&(identical(other.count, count) || other.count == count)&&(identical(other.daysOwed, daysOwed) || other.daysOwed == daysOwed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,daysOwed);
}

@override
String toString() {
    return 'PendingAdjustments(count: $count, daysOwed: $daysOwed)';
}


}

/// @nodoc
abstract mixin class _$PendingAdjustmentsCopyWith<$Res> implements $PendingAdjustmentsCopyWith<$Res> {
  factory _$PendingAdjustmentsCopyWith(_PendingAdjustments value, $Res Function(_PendingAdjustments) _then) = __$PendingAdjustmentsCopyWithImpl;
@override @useResult
$Res call({
 int count,@JsonKey(name: 'days_owed') String daysOwed
});




}
/// @nodoc
class __$PendingAdjustmentsCopyWithImpl<$Res>
    implements _$PendingAdjustmentsCopyWith<$Res> {
  __$PendingAdjustmentsCopyWithImpl(this._self, this._then);

  final _PendingAdjustments _self;
  final $Res Function(_PendingAdjustments) _then;

/// Create a copy of PendingAdjustments
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? daysOwed = null,}) {
  return _then(_PendingAdjustments(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,daysOwed: null == daysOwed ? _self.daysOwed : daysOwed // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LeaveAttendance {

@JsonKey(name: 'require_checkout') bool get requireCheckout;@JsonKey(name: 'pending_adjustments') PendingAdjustments get pendingAdjustments;
/// Create a copy of LeaveAttendance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveAttendanceCopyWith<LeaveAttendance> get copyWith => _$LeaveAttendanceCopyWithImpl<LeaveAttendance>(this as LeaveAttendance, _$identity);

  /// Serializes this LeaveAttendance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaveAttendance;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveAttendance&&(identical(other.requireCheckout, _this.requireCheckout) || other.requireCheckout == _this.requireCheckout)&&(identical(other.pendingAdjustments, _this.pendingAdjustments) || other.pendingAdjustments == _this.pendingAdjustments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaveAttendance;
  return Object.hash(runtimeType,_this.requireCheckout,_this.pendingAdjustments);
}

@override
String toString() {
  final _this = this as LeaveAttendance;
  return 'LeaveAttendance(requireCheckout: ${_this.requireCheckout}, pendingAdjustments: ${_this.pendingAdjustments})';
}


}

/// @nodoc
abstract mixin class $LeaveAttendanceCopyWith<$Res>  {
  factory $LeaveAttendanceCopyWith(LeaveAttendance value, $Res Function(LeaveAttendance) _then) = _$LeaveAttendanceCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'require_checkout') bool requireCheckout,@JsonKey(name: 'pending_adjustments') PendingAdjustments pendingAdjustments
});


$PendingAdjustmentsCopyWith<$Res> get pendingAdjustments;

}
/// @nodoc
class _$LeaveAttendanceCopyWithImpl<$Res>
    implements $LeaveAttendanceCopyWith<$Res> {
  _$LeaveAttendanceCopyWithImpl(this._self, this._then);

  final LeaveAttendance _self;
  final $Res Function(LeaveAttendance) _then;

/// Create a copy of LeaveAttendance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requireCheckout = null,Object? pendingAdjustments = null,}) {
  return _then(LeaveAttendance(
requireCheckout: null == requireCheckout ? _self.requireCheckout : requireCheckout // ignore: cast_nullable_to_non_nullable
as bool,pendingAdjustments: null == pendingAdjustments ? _self.pendingAdjustments : pendingAdjustments // ignore: cast_nullable_to_non_nullable
as PendingAdjustments,
  ));
}
/// Create a copy of LeaveAttendance
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PendingAdjustmentsCopyWith<$Res> get pendingAdjustments {
  
  return $PendingAdjustmentsCopyWith<$Res>(_self.pendingAdjustments, (value) {
    return _then(_self.copyWith(pendingAdjustments: value));
  });
}
}


/// Adds pattern-matching-related methods to [LeaveAttendance].
extension LeaveAttendancePatterns on LeaveAttendance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveAttendance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveAttendance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveAttendance value)  $default,){
final _that = this;
switch (_that) {
case _LeaveAttendance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveAttendance value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveAttendance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'require_checkout')  bool requireCheckout, @JsonKey(name: 'pending_adjustments')  PendingAdjustments pendingAdjustments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveAttendance() when $default != null:
return $default(_that.requireCheckout,_that.pendingAdjustments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'require_checkout')  bool requireCheckout, @JsonKey(name: 'pending_adjustments')  PendingAdjustments pendingAdjustments)  $default,) {final _that = this;
switch (_that) {
case _LeaveAttendance():
return $default(_that.requireCheckout,_that.pendingAdjustments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'require_checkout')  bool requireCheckout, @JsonKey(name: 'pending_adjustments')  PendingAdjustments pendingAdjustments)?  $default,) {final _that = this;
switch (_that) {
case _LeaveAttendance() when $default != null:
return $default(_that.requireCheckout,_that.pendingAdjustments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveAttendance implements LeaveAttendance {
  const _LeaveAttendance({@JsonKey(name: 'require_checkout') this.requireCheckout = false, @JsonKey(name: 'pending_adjustments') this.pendingAdjustments = const PendingAdjustments()});
  factory _LeaveAttendance.fromJson(Map<String, dynamic> json) => _$LeaveAttendanceFromJson(json);

@override@JsonKey(name: 'require_checkout') final  bool requireCheckout;
@override@JsonKey(name: 'pending_adjustments') final  PendingAdjustments pendingAdjustments;

/// Create a copy of LeaveAttendance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveAttendanceCopyWith<_LeaveAttendance> get copyWith => __$LeaveAttendanceCopyWithImpl<_LeaveAttendance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveAttendanceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveAttendance&&(identical(other.requireCheckout, requireCheckout) || other.requireCheckout == requireCheckout)&&(identical(other.pendingAdjustments, pendingAdjustments) || other.pendingAdjustments == pendingAdjustments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,requireCheckout,pendingAdjustments);
}

@override
String toString() {
    return 'LeaveAttendance(requireCheckout: $requireCheckout, pendingAdjustments: $pendingAdjustments)';
}


}

/// @nodoc
abstract mixin class _$LeaveAttendanceCopyWith<$Res> implements $LeaveAttendanceCopyWith<$Res> {
  factory _$LeaveAttendanceCopyWith(_LeaveAttendance value, $Res Function(_LeaveAttendance) _then) = __$LeaveAttendanceCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'require_checkout') bool requireCheckout,@JsonKey(name: 'pending_adjustments') PendingAdjustments pendingAdjustments
});


@override $PendingAdjustmentsCopyWith<$Res> get pendingAdjustments;

}
/// @nodoc
class __$LeaveAttendanceCopyWithImpl<$Res>
    implements _$LeaveAttendanceCopyWith<$Res> {
  __$LeaveAttendanceCopyWithImpl(this._self, this._then);

  final _LeaveAttendance _self;
  final $Res Function(_LeaveAttendance) _then;

/// Create a copy of LeaveAttendance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requireCheckout = null,Object? pendingAdjustments = null,}) {
  return _then(_LeaveAttendance(
requireCheckout: null == requireCheckout ? _self.requireCheckout : requireCheckout // ignore: cast_nullable_to_non_nullable
as bool,pendingAdjustments: null == pendingAdjustments ? _self.pendingAdjustments : pendingAdjustments // ignore: cast_nullable_to_non_nullable
as PendingAdjustments,
  ));
}

/// Create a copy of LeaveAttendance
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PendingAdjustmentsCopyWith<$Res> get pendingAdjustments {
  
  return $PendingAdjustmentsCopyWith<$Res>(_self.pendingAdjustments, (value) {
    return _then(_self.copyWith(pendingAdjustments: value));
  });
}
}


/// @nodoc
mixin _$LeaveCycle {

 String get start; String get end; String get label;
/// Create a copy of LeaveCycle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveCycleCopyWith<LeaveCycle> get copyWith => _$LeaveCycleCopyWithImpl<LeaveCycle>(this as LeaveCycle, _$identity);

  /// Serializes this LeaveCycle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaveCycle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveCycle&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaveCycle;
  return Object.hash(runtimeType,_this.start,_this.end,_this.label);
}

@override
String toString() {
  final _this = this as LeaveCycle;
  return 'LeaveCycle(start: ${_this.start}, end: ${_this.end}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $LeaveCycleCopyWith<$Res>  {
  factory $LeaveCycleCopyWith(LeaveCycle value, $Res Function(LeaveCycle) _then) = _$LeaveCycleCopyWithImpl;
@useResult
$Res call({
 String start, String end, String label
});




}
/// @nodoc
class _$LeaveCycleCopyWithImpl<$Res>
    implements $LeaveCycleCopyWith<$Res> {
  _$LeaveCycleCopyWithImpl(this._self, this._then);

  final LeaveCycle _self;
  final $Res Function(LeaveCycle) _then;

/// Create a copy of LeaveCycle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? end = null,Object? label = null,}) {
  return _then(LeaveCycle(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as String,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveCycle].
extension LeaveCyclePatterns on LeaveCycle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveCycle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveCycle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveCycle value)  $default,){
final _that = this;
switch (_that) {
case _LeaveCycle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveCycle value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveCycle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String start,  String end,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveCycle() when $default != null:
return $default(_that.start,_that.end,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String start,  String end,  String label)  $default,) {final _that = this;
switch (_that) {
case _LeaveCycle():
return $default(_that.start,_that.end,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String start,  String end,  String label)?  $default,) {final _that = this;
switch (_that) {
case _LeaveCycle() when $default != null:
return $default(_that.start,_that.end,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveCycle implements LeaveCycle {
  const _LeaveCycle({this.start = '', this.end = '', this.label = ''});
  factory _LeaveCycle.fromJson(Map<String, dynamic> json) => _$LeaveCycleFromJson(json);

@override@JsonKey() final  String start;
@override@JsonKey() final  String end;
@override@JsonKey() final  String label;

/// Create a copy of LeaveCycle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveCycleCopyWith<_LeaveCycle> get copyWith => __$LeaveCycleCopyWithImpl<_LeaveCycle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveCycleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveCycle&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,start,end,label);
}

@override
String toString() {
    return 'LeaveCycle(start: $start, end: $end, label: $label)';
}


}

/// @nodoc
abstract mixin class _$LeaveCycleCopyWith<$Res> implements $LeaveCycleCopyWith<$Res> {
  factory _$LeaveCycleCopyWith(_LeaveCycle value, $Res Function(_LeaveCycle) _then) = __$LeaveCycleCopyWithImpl;
@override @useResult
$Res call({
 String start, String end, String label
});




}
/// @nodoc
class __$LeaveCycleCopyWithImpl<$Res>
    implements _$LeaveCycleCopyWith<$Res> {
  __$LeaveCycleCopyWithImpl(this._self, this._then);

  final _LeaveCycle _self;
  final $Res Function(_LeaveCycle) _then;

/// Create a copy of LeaveCycle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? end = null,Object? label = null,}) {
  return _then(_LeaveCycle(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as String,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LeaveBalances {

 int get year; List<LeaveBalance> get balances;@JsonKey(name: 'on_roster') bool get onRoster; LeaveCycle? get cycle; LeaveAttendance? get attendance;
/// Create a copy of LeaveBalances
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveBalancesCopyWith<LeaveBalances> get copyWith => _$LeaveBalancesCopyWithImpl<LeaveBalances>(this as LeaveBalances, _$identity);

  /// Serializes this LeaveBalances to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaveBalances;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveBalances&&(identical(other.year, _this.year) || other.year == _this.year)&&const DeepCollectionEquality().equals(other.balances, _this.balances)&&(identical(other.onRoster, _this.onRoster) || other.onRoster == _this.onRoster)&&(identical(other.cycle, _this.cycle) || other.cycle == _this.cycle)&&(identical(other.attendance, _this.attendance) || other.attendance == _this.attendance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaveBalances;
  return Object.hash(runtimeType,_this.year,const DeepCollectionEquality().hash(_this.balances),_this.onRoster,_this.cycle,_this.attendance);
}

@override
String toString() {
  final _this = this as LeaveBalances;
  return 'LeaveBalances(year: ${_this.year}, balances: ${_this.balances}, onRoster: ${_this.onRoster}, cycle: ${_this.cycle}, attendance: ${_this.attendance})';
}


}

/// @nodoc
abstract mixin class $LeaveBalancesCopyWith<$Res>  {
  factory $LeaveBalancesCopyWith(LeaveBalances value, $Res Function(LeaveBalances) _then) = _$LeaveBalancesCopyWithImpl;
@useResult
$Res call({
 int year, List<LeaveBalance> balances,@JsonKey(name: 'on_roster') bool onRoster, LeaveCycle? cycle, LeaveAttendance? attendance
});


$LeaveCycleCopyWith<$Res>? get cycle;$LeaveAttendanceCopyWith<$Res>? get attendance;

}
/// @nodoc
class _$LeaveBalancesCopyWithImpl<$Res>
    implements $LeaveBalancesCopyWith<$Res> {
  _$LeaveBalancesCopyWithImpl(this._self, this._then);

  final LeaveBalances _self;
  final $Res Function(LeaveBalances) _then;

/// Create a copy of LeaveBalances
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? balances = null,Object? onRoster = null,Object? cycle = freezed,Object? attendance = freezed,}) {
  return _then(LeaveBalances(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,balances: null == balances ? _self.balances : balances // ignore: cast_nullable_to_non_nullable
as List<LeaveBalance>,onRoster: null == onRoster ? _self.onRoster : onRoster // ignore: cast_nullable_to_non_nullable
as bool,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as LeaveCycle?,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as LeaveAttendance?,
  ));
}
/// Create a copy of LeaveBalances
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveCycleCopyWith<$Res>? get cycle {
    if (_self.cycle == null) {
    return null;
  }

  return $LeaveCycleCopyWith<$Res>(_self.cycle!, (value) {
    return _then(_self.copyWith(cycle: value));
  });
}/// Create a copy of LeaveBalances
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveAttendanceCopyWith<$Res>? get attendance {
    if (_self.attendance == null) {
    return null;
  }

  return $LeaveAttendanceCopyWith<$Res>(_self.attendance!, (value) {
    return _then(_self.copyWith(attendance: value));
  });
}
}


/// Adds pattern-matching-related methods to [LeaveBalances].
extension LeaveBalancesPatterns on LeaveBalances {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveBalances value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveBalances() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveBalances value)  $default,){
final _that = this;
switch (_that) {
case _LeaveBalances():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveBalances value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveBalances() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  List<LeaveBalance> balances, @JsonKey(name: 'on_roster')  bool onRoster,  LeaveCycle? cycle,  LeaveAttendance? attendance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveBalances() when $default != null:
return $default(_that.year,_that.balances,_that.onRoster,_that.cycle,_that.attendance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  List<LeaveBalance> balances, @JsonKey(name: 'on_roster')  bool onRoster,  LeaveCycle? cycle,  LeaveAttendance? attendance)  $default,) {final _that = this;
switch (_that) {
case _LeaveBalances():
return $default(_that.year,_that.balances,_that.onRoster,_that.cycle,_that.attendance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  List<LeaveBalance> balances, @JsonKey(name: 'on_roster')  bool onRoster,  LeaveCycle? cycle,  LeaveAttendance? attendance)?  $default,) {final _that = this;
switch (_that) {
case _LeaveBalances() when $default != null:
return $default(_that.year,_that.balances,_that.onRoster,_that.cycle,_that.attendance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveBalances implements LeaveBalances {
  const _LeaveBalances({this.year = 0,  List<LeaveBalance> balances = const <LeaveBalance>[], @JsonKey(name: 'on_roster') this.onRoster = false, this.cycle, this.attendance}): _balances = balances;
  factory _LeaveBalances.fromJson(Map<String, dynamic> json) => _$LeaveBalancesFromJson(json);

@override@JsonKey() final  int year;
 final  List<LeaveBalance> _balances;
@override@JsonKey() List<LeaveBalance> get balances {
  if (_balances is EqualUnmodifiableListView) return _balances;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_balances);
}

@override@JsonKey(name: 'on_roster') final  bool onRoster;
@override final  LeaveCycle? cycle;
@override final  LeaveAttendance? attendance;

/// Create a copy of LeaveBalances
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveBalancesCopyWith<_LeaveBalances> get copyWith => __$LeaveBalancesCopyWithImpl<_LeaveBalances>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveBalancesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveBalances&&(identical(other.year, year) || other.year == year)&&const DeepCollectionEquality().equals(other.balances, _balances)&&(identical(other.onRoster, onRoster) || other.onRoster == onRoster)&&(identical(other.cycle, cycle) || other.cycle == cycle)&&(identical(other.attendance, attendance) || other.attendance == attendance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,year,const DeepCollectionEquality().hash(_balances),onRoster,cycle,attendance);
}

@override
String toString() {
    return 'LeaveBalances(year: $year, balances: $balances, onRoster: $onRoster, cycle: $cycle, attendance: $attendance)';
}


}

/// @nodoc
abstract mixin class _$LeaveBalancesCopyWith<$Res> implements $LeaveBalancesCopyWith<$Res> {
  factory _$LeaveBalancesCopyWith(_LeaveBalances value, $Res Function(_LeaveBalances) _then) = __$LeaveBalancesCopyWithImpl;
@override @useResult
$Res call({
 int year, List<LeaveBalance> balances,@JsonKey(name: 'on_roster') bool onRoster, LeaveCycle? cycle, LeaveAttendance? attendance
});


@override $LeaveCycleCopyWith<$Res>? get cycle;@override $LeaveAttendanceCopyWith<$Res>? get attendance;

}
/// @nodoc
class __$LeaveBalancesCopyWithImpl<$Res>
    implements _$LeaveBalancesCopyWith<$Res> {
  __$LeaveBalancesCopyWithImpl(this._self, this._then);

  final _LeaveBalances _self;
  final $Res Function(_LeaveBalances) _then;

/// Create a copy of LeaveBalances
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? balances = null,Object? onRoster = null,Object? cycle = freezed,Object? attendance = freezed,}) {
  return _then(_LeaveBalances(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,balances: null == balances ? _self._balances : balances // ignore: cast_nullable_to_non_nullable
as List<LeaveBalance>,onRoster: null == onRoster ? _self.onRoster : onRoster // ignore: cast_nullable_to_non_nullable
as bool,cycle: freezed == cycle ? _self.cycle : cycle // ignore: cast_nullable_to_non_nullable
as LeaveCycle?,attendance: freezed == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as LeaveAttendance?,
  ));
}

/// Create a copy of LeaveBalances
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveCycleCopyWith<$Res>? get cycle {
    if (_self.cycle == null) {
    return null;
  }

  return $LeaveCycleCopyWith<$Res>(_self.cycle!, (value) {
    return _then(_self.copyWith(cycle: value));
  });
}/// Create a copy of LeaveBalances
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveAttendanceCopyWith<$Res>? get attendance {
    if (_self.attendance == null) {
    return null;
  }

  return $LeaveAttendanceCopyWith<$Res>(_self.attendance!, (value) {
    return _then(_self.copyWith(attendance: value));
  });
}
}


/// @nodoc
mixin _$StaffLeaveType {

 String get id; String get code; String get name;@JsonKey(name: 'deducts_balance') bool get deductsBalance;
/// Create a copy of StaffLeaveType
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffLeaveTypeCopyWith<StaffLeaveType> get copyWith => _$StaffLeaveTypeCopyWithImpl<StaffLeaveType>(this as StaffLeaveType, _$identity);

  /// Serializes this StaffLeaveType to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffLeaveType;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffLeaveType&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.deductsBalance, _this.deductsBalance) || other.deductsBalance == _this.deductsBalance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffLeaveType;
  return Object.hash(runtimeType,_this.id,_this.code,_this.name,_this.deductsBalance);
}

@override
String toString() {
  final _this = this as StaffLeaveType;
  return 'StaffLeaveType(id: ${_this.id}, code: ${_this.code}, name: ${_this.name}, deductsBalance: ${_this.deductsBalance})';
}


}

/// @nodoc
abstract mixin class $StaffLeaveTypeCopyWith<$Res>  {
  factory $StaffLeaveTypeCopyWith(StaffLeaveType value, $Res Function(StaffLeaveType) _then) = _$StaffLeaveTypeCopyWithImpl;
@useResult
$Res call({
 String id, String code, String name,@JsonKey(name: 'deducts_balance') bool deductsBalance
});




}
/// @nodoc
class _$StaffLeaveTypeCopyWithImpl<$Res>
    implements $StaffLeaveTypeCopyWith<$Res> {
  _$StaffLeaveTypeCopyWithImpl(this._self, this._then);

  final StaffLeaveType _self;
  final $Res Function(StaffLeaveType) _then;

/// Create a copy of StaffLeaveType
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? name = null,Object? deductsBalance = null,}) {
  return _then(StaffLeaveType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,deductsBalance: null == deductsBalance ? _self.deductsBalance : deductsBalance // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffLeaveType].
extension StaffLeaveTypePatterns on StaffLeaveType {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffLeaveType value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffLeaveType() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffLeaveType value)  $default,){
final _that = this;
switch (_that) {
case _StaffLeaveType():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffLeaveType value)?  $default,){
final _that = this;
switch (_that) {
case _StaffLeaveType() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String name, @JsonKey(name: 'deducts_balance')  bool deductsBalance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffLeaveType() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.deductsBalance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String name, @JsonKey(name: 'deducts_balance')  bool deductsBalance)  $default,) {final _that = this;
switch (_that) {
case _StaffLeaveType():
return $default(_that.id,_that.code,_that.name,_that.deductsBalance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String name, @JsonKey(name: 'deducts_balance')  bool deductsBalance)?  $default,) {final _that = this;
switch (_that) {
case _StaffLeaveType() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.deductsBalance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffLeaveType implements StaffLeaveType {
  const _StaffLeaveType({required this.id, this.code = '', this.name = '', @JsonKey(name: 'deducts_balance') this.deductsBalance = true});
  factory _StaffLeaveType.fromJson(Map<String, dynamic> json) => _$StaffLeaveTypeFromJson(json);

@override final  String id;
@override@JsonKey() final  String code;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'deducts_balance') final  bool deductsBalance;

/// Create a copy of StaffLeaveType
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffLeaveTypeCopyWith<_StaffLeaveType> get copyWith => __$StaffLeaveTypeCopyWithImpl<_StaffLeaveType>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffLeaveTypeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffLeaveType&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.deductsBalance, deductsBalance) || other.deductsBalance == deductsBalance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,code,name,deductsBalance);
}

@override
String toString() {
    return 'StaffLeaveType(id: $id, code: $code, name: $name, deductsBalance: $deductsBalance)';
}


}

/// @nodoc
abstract mixin class _$StaffLeaveTypeCopyWith<$Res> implements $StaffLeaveTypeCopyWith<$Res> {
  factory _$StaffLeaveTypeCopyWith(_StaffLeaveType value, $Res Function(_StaffLeaveType) _then) = __$StaffLeaveTypeCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String name,@JsonKey(name: 'deducts_balance') bool deductsBalance
});




}
/// @nodoc
class __$StaffLeaveTypeCopyWithImpl<$Res>
    implements _$StaffLeaveTypeCopyWith<$Res> {
  __$StaffLeaveTypeCopyWithImpl(this._self, this._then);

  final _StaffLeaveType _self;
  final $Res Function(_StaffLeaveType) _then;

/// Create a copy of StaffLeaveType
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? name = null,Object? deductsBalance = null,}) {
  return _then(_StaffLeaveType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,deductsBalance: null == deductsBalance ? _self.deductsBalance : deductsBalance // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$StaffLeaveRequest {

 String get id;@JsonKey(name: 'leave_type') String? get leaveType;@JsonKey(name: 'leave_type_name') String get leaveTypeName;@JsonKey(name: 'from_date') String get fromDate;@JsonKey(name: 'to_date') String get toDate; num get days;@JsonKey(name: 'half_day') bool get halfDay; String get reason; String get status;@JsonKey(name: 'status_label') String get statusLabel;@JsonKey(name: 'decision_note') String get decisionNote;@JsonKey(name: 'decided_at') String? get decidedAt;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of StaffLeaveRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffLeaveRequestCopyWith<StaffLeaveRequest> get copyWith => _$StaffLeaveRequestCopyWithImpl<StaffLeaveRequest>(this as StaffLeaveRequest, _$identity);

  /// Serializes this StaffLeaveRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StaffLeaveRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffLeaveRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.leaveType, _this.leaveType) || other.leaveType == _this.leaveType)&&(identical(other.leaveTypeName, _this.leaveTypeName) || other.leaveTypeName == _this.leaveTypeName)&&(identical(other.fromDate, _this.fromDate) || other.fromDate == _this.fromDate)&&(identical(other.toDate, _this.toDate) || other.toDate == _this.toDate)&&(identical(other.days, _this.days) || other.days == _this.days)&&(identical(other.halfDay, _this.halfDay) || other.halfDay == _this.halfDay)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.decisionNote, _this.decisionNote) || other.decisionNote == _this.decisionNote)&&(identical(other.decidedAt, _this.decidedAt) || other.decidedAt == _this.decidedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StaffLeaveRequest;
  return Object.hash(runtimeType,_this.id,_this.leaveType,_this.leaveTypeName,_this.fromDate,_this.toDate,_this.days,_this.halfDay,_this.reason,_this.status,_this.statusLabel,_this.decisionNote,_this.decidedAt,_this.createdAt);
}

@override
String toString() {
  final _this = this as StaffLeaveRequest;
  return 'StaffLeaveRequest(id: ${_this.id}, leaveType: ${_this.leaveType}, leaveTypeName: ${_this.leaveTypeName}, fromDate: ${_this.fromDate}, toDate: ${_this.toDate}, days: ${_this.days}, halfDay: ${_this.halfDay}, reason: ${_this.reason}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, decisionNote: ${_this.decisionNote}, decidedAt: ${_this.decidedAt}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $StaffLeaveRequestCopyWith<$Res>  {
  factory $StaffLeaveRequestCopyWith(StaffLeaveRequest value, $Res Function(StaffLeaveRequest) _then) = _$StaffLeaveRequestCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'leave_type') String? leaveType,@JsonKey(name: 'leave_type_name') String leaveTypeName,@JsonKey(name: 'from_date') String fromDate,@JsonKey(name: 'to_date') String toDate, num days,@JsonKey(name: 'half_day') bool halfDay, String reason, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'decision_note') String decisionNote,@JsonKey(name: 'decided_at') String? decidedAt,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class _$StaffLeaveRequestCopyWithImpl<$Res>
    implements $StaffLeaveRequestCopyWith<$Res> {
  _$StaffLeaveRequestCopyWithImpl(this._self, this._then);

  final StaffLeaveRequest _self;
  final $Res Function(StaffLeaveRequest) _then;

/// Create a copy of StaffLeaveRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? leaveType = freezed,Object? leaveTypeName = null,Object? fromDate = null,Object? toDate = null,Object? days = null,Object? halfDay = null,Object? reason = null,Object? status = null,Object? statusLabel = null,Object? decisionNote = null,Object? decidedAt = freezed,Object? createdAt = freezed,}) {
  return _then(StaffLeaveRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,leaveType: freezed == leaveType ? _self.leaveType : leaveType // ignore: cast_nullable_to_non_nullable
as String?,leaveTypeName: null == leaveTypeName ? _self.leaveTypeName : leaveTypeName // ignore: cast_nullable_to_non_nullable
as String,fromDate: null == fromDate ? _self.fromDate : fromDate // ignore: cast_nullable_to_non_nullable
as String,toDate: null == toDate ? _self.toDate : toDate // ignore: cast_nullable_to_non_nullable
as String,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as num,halfDay: null == halfDay ? _self.halfDay : halfDay // ignore: cast_nullable_to_non_nullable
as bool,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,decisionNote: null == decisionNote ? _self.decisionNote : decisionNote // ignore: cast_nullable_to_non_nullable
as String,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffLeaveRequest].
extension StaffLeaveRequestPatterns on StaffLeaveRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffLeaveRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffLeaveRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffLeaveRequest value)  $default,){
final _that = this;
switch (_that) {
case _StaffLeaveRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffLeaveRequest value)?  $default,){
final _that = this;
switch (_that) {
case _StaffLeaveRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'leave_type')  String? leaveType, @JsonKey(name: 'leave_type_name')  String leaveTypeName, @JsonKey(name: 'from_date')  String fromDate, @JsonKey(name: 'to_date')  String toDate,  num days, @JsonKey(name: 'half_day')  bool halfDay,  String reason,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'decision_note')  String decisionNote, @JsonKey(name: 'decided_at')  String? decidedAt, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffLeaveRequest() when $default != null:
return $default(_that.id,_that.leaveType,_that.leaveTypeName,_that.fromDate,_that.toDate,_that.days,_that.halfDay,_that.reason,_that.status,_that.statusLabel,_that.decisionNote,_that.decidedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'leave_type')  String? leaveType, @JsonKey(name: 'leave_type_name')  String leaveTypeName, @JsonKey(name: 'from_date')  String fromDate, @JsonKey(name: 'to_date')  String toDate,  num days, @JsonKey(name: 'half_day')  bool halfDay,  String reason,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'decision_note')  String decisionNote, @JsonKey(name: 'decided_at')  String? decidedAt, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _StaffLeaveRequest():
return $default(_that.id,_that.leaveType,_that.leaveTypeName,_that.fromDate,_that.toDate,_that.days,_that.halfDay,_that.reason,_that.status,_that.statusLabel,_that.decisionNote,_that.decidedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'leave_type')  String? leaveType, @JsonKey(name: 'leave_type_name')  String leaveTypeName, @JsonKey(name: 'from_date')  String fromDate, @JsonKey(name: 'to_date')  String toDate,  num days, @JsonKey(name: 'half_day')  bool halfDay,  String reason,  String status, @JsonKey(name: 'status_label')  String statusLabel, @JsonKey(name: 'decision_note')  String decisionNote, @JsonKey(name: 'decided_at')  String? decidedAt, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _StaffLeaveRequest() when $default != null:
return $default(_that.id,_that.leaveType,_that.leaveTypeName,_that.fromDate,_that.toDate,_that.days,_that.halfDay,_that.reason,_that.status,_that.statusLabel,_that.decisionNote,_that.decidedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffLeaveRequest extends StaffLeaveRequest {
  const _StaffLeaveRequest({required this.id, @JsonKey(name: 'leave_type') this.leaveType, @JsonKey(name: 'leave_type_name') this.leaveTypeName = '', @JsonKey(name: 'from_date') this.fromDate = '', @JsonKey(name: 'to_date') this.toDate = '', this.days = 0, @JsonKey(name: 'half_day') this.halfDay = false, this.reason = '', this.status = 'pending', @JsonKey(name: 'status_label') this.statusLabel = '', @JsonKey(name: 'decision_note') this.decisionNote = '', @JsonKey(name: 'decided_at') this.decidedAt, @JsonKey(name: 'created_at') this.createdAt}): super._();
  factory _StaffLeaveRequest.fromJson(Map<String, dynamic> json) => _$StaffLeaveRequestFromJson(json);

@override final  String id;
@override@JsonKey(name: 'leave_type') final  String? leaveType;
@override@JsonKey(name: 'leave_type_name') final  String leaveTypeName;
@override@JsonKey(name: 'from_date') final  String fromDate;
@override@JsonKey(name: 'to_date') final  String toDate;
@override@JsonKey() final  num days;
@override@JsonKey(name: 'half_day') final  bool halfDay;
@override@JsonKey() final  String reason;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'status_label') final  String statusLabel;
@override@JsonKey(name: 'decision_note') final  String decisionNote;
@override@JsonKey(name: 'decided_at') final  String? decidedAt;
@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of StaffLeaveRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffLeaveRequestCopyWith<_StaffLeaveRequest> get copyWith => __$StaffLeaveRequestCopyWithImpl<_StaffLeaveRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffLeaveRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffLeaveRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.leaveType, leaveType) || other.leaveType == leaveType)&&(identical(other.leaveTypeName, leaveTypeName) || other.leaveTypeName == leaveTypeName)&&(identical(other.fromDate, fromDate) || other.fromDate == fromDate)&&(identical(other.toDate, toDate) || other.toDate == toDate)&&(identical(other.days, days) || other.days == days)&&(identical(other.halfDay, halfDay) || other.halfDay == halfDay)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.decisionNote, decisionNote) || other.decisionNote == decisionNote)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,leaveType,leaveTypeName,fromDate,toDate,days,halfDay,reason,status,statusLabel,decisionNote,decidedAt,createdAt);
}

@override
String toString() {
    return 'StaffLeaveRequest(id: $id, leaveType: $leaveType, leaveTypeName: $leaveTypeName, fromDate: $fromDate, toDate: $toDate, days: $days, halfDay: $halfDay, reason: $reason, status: $status, statusLabel: $statusLabel, decisionNote: $decisionNote, decidedAt: $decidedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$StaffLeaveRequestCopyWith<$Res> implements $StaffLeaveRequestCopyWith<$Res> {
  factory _$StaffLeaveRequestCopyWith(_StaffLeaveRequest value, $Res Function(_StaffLeaveRequest) _then) = __$StaffLeaveRequestCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'leave_type') String? leaveType,@JsonKey(name: 'leave_type_name') String leaveTypeName,@JsonKey(name: 'from_date') String fromDate,@JsonKey(name: 'to_date') String toDate, num days,@JsonKey(name: 'half_day') bool halfDay, String reason, String status,@JsonKey(name: 'status_label') String statusLabel,@JsonKey(name: 'decision_note') String decisionNote,@JsonKey(name: 'decided_at') String? decidedAt,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class __$StaffLeaveRequestCopyWithImpl<$Res>
    implements _$StaffLeaveRequestCopyWith<$Res> {
  __$StaffLeaveRequestCopyWithImpl(this._self, this._then);

  final _StaffLeaveRequest _self;
  final $Res Function(_StaffLeaveRequest) _then;

/// Create a copy of StaffLeaveRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? leaveType = freezed,Object? leaveTypeName = null,Object? fromDate = null,Object? toDate = null,Object? days = null,Object? halfDay = null,Object? reason = null,Object? status = null,Object? statusLabel = null,Object? decisionNote = null,Object? decidedAt = freezed,Object? createdAt = freezed,}) {
  return _then(_StaffLeaveRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,leaveType: freezed == leaveType ? _self.leaveType : leaveType // ignore: cast_nullable_to_non_nullable
as String?,leaveTypeName: null == leaveTypeName ? _self.leaveTypeName : leaveTypeName // ignore: cast_nullable_to_non_nullable
as String,fromDate: null == fromDate ? _self.fromDate : fromDate // ignore: cast_nullable_to_non_nullable
as String,toDate: null == toDate ? _self.toDate : toDate // ignore: cast_nullable_to_non_nullable
as String,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as num,halfDay: null == halfDay ? _self.halfDay : halfDay // ignore: cast_nullable_to_non_nullable
as bool,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,decisionNote: null == decisionNote ? _self.decisionNote : decisionNote // ignore: cast_nullable_to_non_nullable
as String,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MyLeave {

 LeaveBalances get balances; List<StaffLeaveRequest> get requests; List<StaffLeaveType> get types;
/// Create a copy of MyLeave
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyLeaveCopyWith<MyLeave> get copyWith => _$MyLeaveCopyWithImpl<MyLeave>(this as MyLeave, _$identity);

  /// Serializes this MyLeave to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MyLeave;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyLeave&&(identical(other.balances, _this.balances) || other.balances == _this.balances)&&const DeepCollectionEquality().equals(other.requests, _this.requests)&&const DeepCollectionEquality().equals(other.types, _this.types));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MyLeave;
  return Object.hash(runtimeType,_this.balances,const DeepCollectionEquality().hash(_this.requests),const DeepCollectionEquality().hash(_this.types));
}

@override
String toString() {
  final _this = this as MyLeave;
  return 'MyLeave(balances: ${_this.balances}, requests: ${_this.requests}, types: ${_this.types})';
}


}

/// @nodoc
abstract mixin class $MyLeaveCopyWith<$Res>  {
  factory $MyLeaveCopyWith(MyLeave value, $Res Function(MyLeave) _then) = _$MyLeaveCopyWithImpl;
@useResult
$Res call({
 LeaveBalances balances, List<StaffLeaveRequest> requests, List<StaffLeaveType> types
});


$LeaveBalancesCopyWith<$Res> get balances;

}
/// @nodoc
class _$MyLeaveCopyWithImpl<$Res>
    implements $MyLeaveCopyWith<$Res> {
  _$MyLeaveCopyWithImpl(this._self, this._then);

  final MyLeave _self;
  final $Res Function(MyLeave) _then;

/// Create a copy of MyLeave
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? balances = null,Object? requests = null,Object? types = null,}) {
  return _then(MyLeave(
balances: null == balances ? _self.balances : balances // ignore: cast_nullable_to_non_nullable
as LeaveBalances,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as List<StaffLeaveRequest>,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<StaffLeaveType>,
  ));
}
/// Create a copy of MyLeave
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveBalancesCopyWith<$Res> get balances {
  
  return $LeaveBalancesCopyWith<$Res>(_self.balances, (value) {
    return _then(_self.copyWith(balances: value));
  });
}
}


/// Adds pattern-matching-related methods to [MyLeave].
extension MyLeavePatterns on MyLeave {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyLeave value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyLeave() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyLeave value)  $default,){
final _that = this;
switch (_that) {
case _MyLeave():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyLeave value)?  $default,){
final _that = this;
switch (_that) {
case _MyLeave() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LeaveBalances balances,  List<StaffLeaveRequest> requests,  List<StaffLeaveType> types)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyLeave() when $default != null:
return $default(_that.balances,_that.requests,_that.types);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LeaveBalances balances,  List<StaffLeaveRequest> requests,  List<StaffLeaveType> types)  $default,) {final _that = this;
switch (_that) {
case _MyLeave():
return $default(_that.balances,_that.requests,_that.types);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LeaveBalances balances,  List<StaffLeaveRequest> requests,  List<StaffLeaveType> types)?  $default,) {final _that = this;
switch (_that) {
case _MyLeave() when $default != null:
return $default(_that.balances,_that.requests,_that.types);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MyLeave implements MyLeave {
  const _MyLeave({this.balances = const LeaveBalances(),  List<StaffLeaveRequest> requests = const <StaffLeaveRequest>[],  List<StaffLeaveType> types = const <StaffLeaveType>[]}): _requests = requests,_types = types;
  factory _MyLeave.fromJson(Map<String, dynamic> json) => _$MyLeaveFromJson(json);

@override@JsonKey() final  LeaveBalances balances;
 final  List<StaffLeaveRequest> _requests;
@override@JsonKey() List<StaffLeaveRequest> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}

 final  List<StaffLeaveType> _types;
@override@JsonKey() List<StaffLeaveType> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}


/// Create a copy of MyLeave
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyLeaveCopyWith<_MyLeave> get copyWith => __$MyLeaveCopyWithImpl<_MyLeave>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MyLeaveToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyLeave&&(identical(other.balances, balances) || other.balances == balances)&&const DeepCollectionEquality().equals(other.requests, _requests)&&const DeepCollectionEquality().equals(other.types, _types));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,balances,const DeepCollectionEquality().hash(_requests),const DeepCollectionEquality().hash(_types));
}

@override
String toString() {
    return 'MyLeave(balances: $balances, requests: $requests, types: $types)';
}


}

/// @nodoc
abstract mixin class _$MyLeaveCopyWith<$Res> implements $MyLeaveCopyWith<$Res> {
  factory _$MyLeaveCopyWith(_MyLeave value, $Res Function(_MyLeave) _then) = __$MyLeaveCopyWithImpl;
@override @useResult
$Res call({
 LeaveBalances balances, List<StaffLeaveRequest> requests, List<StaffLeaveType> types
});


@override $LeaveBalancesCopyWith<$Res> get balances;

}
/// @nodoc
class __$MyLeaveCopyWithImpl<$Res>
    implements _$MyLeaveCopyWith<$Res> {
  __$MyLeaveCopyWithImpl(this._self, this._then);

  final _MyLeave _self;
  final $Res Function(_MyLeave) _then;

/// Create a copy of MyLeave
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? balances = null,Object? requests = null,Object? types = null,}) {
  return _then(_MyLeave(
balances: null == balances ? _self.balances : balances // ignore: cast_nullable_to_non_nullable
as LeaveBalances,requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<StaffLeaveRequest>,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<StaffLeaveType>,
  ));
}

/// Create a copy of MyLeave
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveBalancesCopyWith<$Res> get balances {
  
  return $LeaveBalancesCopyWith<$Res>(_self.balances, (value) {
    return _then(_self.copyWith(balances: value));
  });
}
}

// dart format on
