// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payslip.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayslipLine {

 String get id; String get kind; String get code; String get label; num get amount; int get sequence;
/// Create a copy of PayslipLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayslipLineCopyWith<PayslipLine> get copyWith => _$PayslipLineCopyWithImpl<PayslipLine>(this as PayslipLine, _$identity);

  /// Serializes this PayslipLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PayslipLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PayslipLine&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.sequence, _this.sequence) || other.sequence == _this.sequence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PayslipLine;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.code,_this.label,_this.amount,_this.sequence);
}

@override
String toString() {
  final _this = this as PayslipLine;
  return 'PayslipLine(id: ${_this.id}, kind: ${_this.kind}, code: ${_this.code}, label: ${_this.label}, amount: ${_this.amount}, sequence: ${_this.sequence})';
}


}

/// @nodoc
abstract mixin class $PayslipLineCopyWith<$Res>  {
  factory $PayslipLineCopyWith(PayslipLine value, $Res Function(PayslipLine) _then) = _$PayslipLineCopyWithImpl;
@useResult
$Res call({
 String id, String kind, String code, String label, num amount, int sequence
});




}
/// @nodoc
class _$PayslipLineCopyWithImpl<$Res>
    implements $PayslipLineCopyWith<$Res> {
  _$PayslipLineCopyWithImpl(this._self, this._then);

  final PayslipLine _self;
  final $Res Function(PayslipLine) _then;

/// Create a copy of PayslipLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? code = null,Object? label = null,Object? amount = null,Object? sequence = null,}) {
  return _then(PayslipLine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PayslipLine].
extension PayslipLinePatterns on PayslipLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PayslipLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PayslipLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PayslipLine value)  $default,){
final _that = this;
switch (_that) {
case _PayslipLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PayslipLine value)?  $default,){
final _that = this;
switch (_that) {
case _PayslipLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kind,  String code,  String label,  num amount,  int sequence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PayslipLine() when $default != null:
return $default(_that.id,_that.kind,_that.code,_that.label,_that.amount,_that.sequence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kind,  String code,  String label,  num amount,  int sequence)  $default,) {final _that = this;
switch (_that) {
case _PayslipLine():
return $default(_that.id,_that.kind,_that.code,_that.label,_that.amount,_that.sequence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kind,  String code,  String label,  num amount,  int sequence)?  $default,) {final _that = this;
switch (_that) {
case _PayslipLine() when $default != null:
return $default(_that.id,_that.kind,_that.code,_that.label,_that.amount,_that.sequence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PayslipLine implements PayslipLine {
  const _PayslipLine({this.id = '', this.kind = 'earning', this.code = '', this.label = '', this.amount = 0, this.sequence = 100});
  factory _PayslipLine.fromJson(Map<String, dynamic> json) => _$PayslipLineFromJson(json);

@override@JsonKey() final  String id;
@override@JsonKey() final  String kind;
@override@JsonKey() final  String code;
@override@JsonKey() final  String label;
@override@JsonKey() final  num amount;
@override@JsonKey() final  int sequence;

/// Create a copy of PayslipLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayslipLineCopyWith<_PayslipLine> get copyWith => __$PayslipLineCopyWithImpl<_PayslipLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PayslipLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayslipLine&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.code, code) || other.code == code)&&(identical(other.label, label) || other.label == label)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.sequence, sequence) || other.sequence == sequence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,code,label,amount,sequence);
}

@override
String toString() {
    return 'PayslipLine(id: $id, kind: $kind, code: $code, label: $label, amount: $amount, sequence: $sequence)';
}


}

/// @nodoc
abstract mixin class _$PayslipLineCopyWith<$Res> implements $PayslipLineCopyWith<$Res> {
  factory _$PayslipLineCopyWith(_PayslipLine value, $Res Function(_PayslipLine) _then) = __$PayslipLineCopyWithImpl;
@override @useResult
$Res call({
 String id, String kind, String code, String label, num amount, int sequence
});




}
/// @nodoc
class __$PayslipLineCopyWithImpl<$Res>
    implements _$PayslipLineCopyWith<$Res> {
  __$PayslipLineCopyWithImpl(this._self, this._then);

  final _PayslipLine _self;
  final $Res Function(_PayslipLine) _then;

/// Create a copy of PayslipLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? code = null,Object? label = null,Object? amount = null,Object? sequence = null,}) {
  return _then(_PayslipLine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num,sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Payslip {

 String get id;@JsonKey(name: 'period_label') String get periodLabel;@JsonKey(name: 'period_start') String get periodStart;@JsonKey(name: 'period_end') String get periodEnd;@JsonKey(name: 'employee_name') String get employeeName; String get designation; String get department;@JsonKey(name: 'calendar_days') int get calendarDays;@JsonKey(name: 'paid_days') num get paidDays;@JsonKey(name: 'unpaid_days') num get unpaidDays; num get gross;@JsonKey(name: 'attendance_deduction') num get attendanceDeduction;@JsonKey(name: 'total_deductions') num get totalDeductions;@JsonKey(name: 'net_payable') num get netPayable;@JsonKey(name: 'corrections_total') num get correctionsTotal; List<PayslipLine> get lines;
/// Create a copy of Payslip
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayslipCopyWith<Payslip> get copyWith => _$PayslipCopyWithImpl<Payslip>(this as Payslip, _$identity);

  /// Serializes this Payslip to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Payslip;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Payslip&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.periodLabel, _this.periodLabel) || other.periodLabel == _this.periodLabel)&&(identical(other.periodStart, _this.periodStart) || other.periodStart == _this.periodStart)&&(identical(other.periodEnd, _this.periodEnd) || other.periodEnd == _this.periodEnd)&&(identical(other.employeeName, _this.employeeName) || other.employeeName == _this.employeeName)&&(identical(other.designation, _this.designation) || other.designation == _this.designation)&&(identical(other.department, _this.department) || other.department == _this.department)&&(identical(other.calendarDays, _this.calendarDays) || other.calendarDays == _this.calendarDays)&&(identical(other.paidDays, _this.paidDays) || other.paidDays == _this.paidDays)&&(identical(other.unpaidDays, _this.unpaidDays) || other.unpaidDays == _this.unpaidDays)&&(identical(other.gross, _this.gross) || other.gross == _this.gross)&&(identical(other.attendanceDeduction, _this.attendanceDeduction) || other.attendanceDeduction == _this.attendanceDeduction)&&(identical(other.totalDeductions, _this.totalDeductions) || other.totalDeductions == _this.totalDeductions)&&(identical(other.netPayable, _this.netPayable) || other.netPayable == _this.netPayable)&&(identical(other.correctionsTotal, _this.correctionsTotal) || other.correctionsTotal == _this.correctionsTotal)&&const DeepCollectionEquality().equals(other.lines, _this.lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Payslip;
  return Object.hash(runtimeType,_this.id,_this.periodLabel,_this.periodStart,_this.periodEnd,_this.employeeName,_this.designation,_this.department,_this.calendarDays,_this.paidDays,_this.unpaidDays,_this.gross,_this.attendanceDeduction,_this.totalDeductions,_this.netPayable,_this.correctionsTotal,const DeepCollectionEquality().hash(_this.lines));
}

@override
String toString() {
  final _this = this as Payslip;
  return 'Payslip(id: ${_this.id}, periodLabel: ${_this.periodLabel}, periodStart: ${_this.periodStart}, periodEnd: ${_this.periodEnd}, employeeName: ${_this.employeeName}, designation: ${_this.designation}, department: ${_this.department}, calendarDays: ${_this.calendarDays}, paidDays: ${_this.paidDays}, unpaidDays: ${_this.unpaidDays}, gross: ${_this.gross}, attendanceDeduction: ${_this.attendanceDeduction}, totalDeductions: ${_this.totalDeductions}, netPayable: ${_this.netPayable}, correctionsTotal: ${_this.correctionsTotal}, lines: ${_this.lines})';
}


}

/// @nodoc
abstract mixin class $PayslipCopyWith<$Res>  {
  factory $PayslipCopyWith(Payslip value, $Res Function(Payslip) _then) = _$PayslipCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'period_label') String periodLabel,@JsonKey(name: 'period_start') String periodStart,@JsonKey(name: 'period_end') String periodEnd,@JsonKey(name: 'employee_name') String employeeName, String designation, String department,@JsonKey(name: 'calendar_days') int calendarDays,@JsonKey(name: 'paid_days') num paidDays,@JsonKey(name: 'unpaid_days') num unpaidDays, num gross,@JsonKey(name: 'attendance_deduction') num attendanceDeduction,@JsonKey(name: 'total_deductions') num totalDeductions,@JsonKey(name: 'net_payable') num netPayable,@JsonKey(name: 'corrections_total') num correctionsTotal, List<PayslipLine> lines
});




}
/// @nodoc
class _$PayslipCopyWithImpl<$Res>
    implements $PayslipCopyWith<$Res> {
  _$PayslipCopyWithImpl(this._self, this._then);

  final Payslip _self;
  final $Res Function(Payslip) _then;

/// Create a copy of Payslip
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? periodLabel = null,Object? periodStart = null,Object? periodEnd = null,Object? employeeName = null,Object? designation = null,Object? department = null,Object? calendarDays = null,Object? paidDays = null,Object? unpaidDays = null,Object? gross = null,Object? attendanceDeduction = null,Object? totalDeductions = null,Object? netPayable = null,Object? correctionsTotal = null,Object? lines = null,}) {
  return _then(Payslip(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,periodLabel: null == periodLabel ? _self.periodLabel : periodLabel // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as String,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as String,employeeName: null == employeeName ? _self.employeeName : employeeName // ignore: cast_nullable_to_non_nullable
as String,designation: null == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as String,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,calendarDays: null == calendarDays ? _self.calendarDays : calendarDays // ignore: cast_nullable_to_non_nullable
as int,paidDays: null == paidDays ? _self.paidDays : paidDays // ignore: cast_nullable_to_non_nullable
as num,unpaidDays: null == unpaidDays ? _self.unpaidDays : unpaidDays // ignore: cast_nullable_to_non_nullable
as num,gross: null == gross ? _self.gross : gross // ignore: cast_nullable_to_non_nullable
as num,attendanceDeduction: null == attendanceDeduction ? _self.attendanceDeduction : attendanceDeduction // ignore: cast_nullable_to_non_nullable
as num,totalDeductions: null == totalDeductions ? _self.totalDeductions : totalDeductions // ignore: cast_nullable_to_non_nullable
as num,netPayable: null == netPayable ? _self.netPayable : netPayable // ignore: cast_nullable_to_non_nullable
as num,correctionsTotal: null == correctionsTotal ? _self.correctionsTotal : correctionsTotal // ignore: cast_nullable_to_non_nullable
as num,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<PayslipLine>,
  ));
}

}


/// Adds pattern-matching-related methods to [Payslip].
extension PayslipPatterns on Payslip {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Payslip value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Payslip() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Payslip value)  $default,){
final _that = this;
switch (_that) {
case _Payslip():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Payslip value)?  $default,){
final _that = this;
switch (_that) {
case _Payslip() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'period_label')  String periodLabel, @JsonKey(name: 'period_start')  String periodStart, @JsonKey(name: 'period_end')  String periodEnd, @JsonKey(name: 'employee_name')  String employeeName,  String designation,  String department, @JsonKey(name: 'calendar_days')  int calendarDays, @JsonKey(name: 'paid_days')  num paidDays, @JsonKey(name: 'unpaid_days')  num unpaidDays,  num gross, @JsonKey(name: 'attendance_deduction')  num attendanceDeduction, @JsonKey(name: 'total_deductions')  num totalDeductions, @JsonKey(name: 'net_payable')  num netPayable, @JsonKey(name: 'corrections_total')  num correctionsTotal,  List<PayslipLine> lines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Payslip() when $default != null:
return $default(_that.id,_that.periodLabel,_that.periodStart,_that.periodEnd,_that.employeeName,_that.designation,_that.department,_that.calendarDays,_that.paidDays,_that.unpaidDays,_that.gross,_that.attendanceDeduction,_that.totalDeductions,_that.netPayable,_that.correctionsTotal,_that.lines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'period_label')  String periodLabel, @JsonKey(name: 'period_start')  String periodStart, @JsonKey(name: 'period_end')  String periodEnd, @JsonKey(name: 'employee_name')  String employeeName,  String designation,  String department, @JsonKey(name: 'calendar_days')  int calendarDays, @JsonKey(name: 'paid_days')  num paidDays, @JsonKey(name: 'unpaid_days')  num unpaidDays,  num gross, @JsonKey(name: 'attendance_deduction')  num attendanceDeduction, @JsonKey(name: 'total_deductions')  num totalDeductions, @JsonKey(name: 'net_payable')  num netPayable, @JsonKey(name: 'corrections_total')  num correctionsTotal,  List<PayslipLine> lines)  $default,) {final _that = this;
switch (_that) {
case _Payslip():
return $default(_that.id,_that.periodLabel,_that.periodStart,_that.periodEnd,_that.employeeName,_that.designation,_that.department,_that.calendarDays,_that.paidDays,_that.unpaidDays,_that.gross,_that.attendanceDeduction,_that.totalDeductions,_that.netPayable,_that.correctionsTotal,_that.lines);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'period_label')  String periodLabel, @JsonKey(name: 'period_start')  String periodStart, @JsonKey(name: 'period_end')  String periodEnd, @JsonKey(name: 'employee_name')  String employeeName,  String designation,  String department, @JsonKey(name: 'calendar_days')  int calendarDays, @JsonKey(name: 'paid_days')  num paidDays, @JsonKey(name: 'unpaid_days')  num unpaidDays,  num gross, @JsonKey(name: 'attendance_deduction')  num attendanceDeduction, @JsonKey(name: 'total_deductions')  num totalDeductions, @JsonKey(name: 'net_payable')  num netPayable, @JsonKey(name: 'corrections_total')  num correctionsTotal,  List<PayslipLine> lines)?  $default,) {final _that = this;
switch (_that) {
case _Payslip() when $default != null:
return $default(_that.id,_that.periodLabel,_that.periodStart,_that.periodEnd,_that.employeeName,_that.designation,_that.department,_that.calendarDays,_that.paidDays,_that.unpaidDays,_that.gross,_that.attendanceDeduction,_that.totalDeductions,_that.netPayable,_that.correctionsTotal,_that.lines);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Payslip implements Payslip {
  const _Payslip({required this.id, @JsonKey(name: 'period_label') this.periodLabel = '', @JsonKey(name: 'period_start') this.periodStart = '', @JsonKey(name: 'period_end') this.periodEnd = '', @JsonKey(name: 'employee_name') this.employeeName = '', this.designation = '', this.department = '', @JsonKey(name: 'calendar_days') this.calendarDays = 0, @JsonKey(name: 'paid_days') this.paidDays = 0, @JsonKey(name: 'unpaid_days') this.unpaidDays = 0, this.gross = 0, @JsonKey(name: 'attendance_deduction') this.attendanceDeduction = 0, @JsonKey(name: 'total_deductions') this.totalDeductions = 0, @JsonKey(name: 'net_payable') this.netPayable = 0, @JsonKey(name: 'corrections_total') this.correctionsTotal = 0,  List<PayslipLine> lines = const <PayslipLine>[]}): _lines = lines;
  factory _Payslip.fromJson(Map<String, dynamic> json) => _$PayslipFromJson(json);

@override final  String id;
@override@JsonKey(name: 'period_label') final  String periodLabel;
@override@JsonKey(name: 'period_start') final  String periodStart;
@override@JsonKey(name: 'period_end') final  String periodEnd;
@override@JsonKey(name: 'employee_name') final  String employeeName;
@override@JsonKey() final  String designation;
@override@JsonKey() final  String department;
@override@JsonKey(name: 'calendar_days') final  int calendarDays;
@override@JsonKey(name: 'paid_days') final  num paidDays;
@override@JsonKey(name: 'unpaid_days') final  num unpaidDays;
@override@JsonKey() final  num gross;
@override@JsonKey(name: 'attendance_deduction') final  num attendanceDeduction;
@override@JsonKey(name: 'total_deductions') final  num totalDeductions;
@override@JsonKey(name: 'net_payable') final  num netPayable;
@override@JsonKey(name: 'corrections_total') final  num correctionsTotal;
 final  List<PayslipLine> _lines;
@override@JsonKey() List<PayslipLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}


/// Create a copy of Payslip
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayslipCopyWith<_Payslip> get copyWith => __$PayslipCopyWithImpl<_Payslip>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PayslipToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Payslip&&(identical(other.id, id) || other.id == id)&&(identical(other.periodLabel, periodLabel) || other.periodLabel == periodLabel)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd)&&(identical(other.employeeName, employeeName) || other.employeeName == employeeName)&&(identical(other.designation, designation) || other.designation == designation)&&(identical(other.department, department) || other.department == department)&&(identical(other.calendarDays, calendarDays) || other.calendarDays == calendarDays)&&(identical(other.paidDays, paidDays) || other.paidDays == paidDays)&&(identical(other.unpaidDays, unpaidDays) || other.unpaidDays == unpaidDays)&&(identical(other.gross, gross) || other.gross == gross)&&(identical(other.attendanceDeduction, attendanceDeduction) || other.attendanceDeduction == attendanceDeduction)&&(identical(other.totalDeductions, totalDeductions) || other.totalDeductions == totalDeductions)&&(identical(other.netPayable, netPayable) || other.netPayable == netPayable)&&(identical(other.correctionsTotal, correctionsTotal) || other.correctionsTotal == correctionsTotal)&&const DeepCollectionEquality().equals(other.lines, _lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,periodLabel,periodStart,periodEnd,employeeName,designation,department,calendarDays,paidDays,unpaidDays,gross,attendanceDeduction,totalDeductions,netPayable,correctionsTotal,const DeepCollectionEquality().hash(_lines));
}

@override
String toString() {
    return 'Payslip(id: $id, periodLabel: $periodLabel, periodStart: $periodStart, periodEnd: $periodEnd, employeeName: $employeeName, designation: $designation, department: $department, calendarDays: $calendarDays, paidDays: $paidDays, unpaidDays: $unpaidDays, gross: $gross, attendanceDeduction: $attendanceDeduction, totalDeductions: $totalDeductions, netPayable: $netPayable, correctionsTotal: $correctionsTotal, lines: $lines)';
}


}

/// @nodoc
abstract mixin class _$PayslipCopyWith<$Res> implements $PayslipCopyWith<$Res> {
  factory _$PayslipCopyWith(_Payslip value, $Res Function(_Payslip) _then) = __$PayslipCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'period_label') String periodLabel,@JsonKey(name: 'period_start') String periodStart,@JsonKey(name: 'period_end') String periodEnd,@JsonKey(name: 'employee_name') String employeeName, String designation, String department,@JsonKey(name: 'calendar_days') int calendarDays,@JsonKey(name: 'paid_days') num paidDays,@JsonKey(name: 'unpaid_days') num unpaidDays, num gross,@JsonKey(name: 'attendance_deduction') num attendanceDeduction,@JsonKey(name: 'total_deductions') num totalDeductions,@JsonKey(name: 'net_payable') num netPayable,@JsonKey(name: 'corrections_total') num correctionsTotal, List<PayslipLine> lines
});




}
/// @nodoc
class __$PayslipCopyWithImpl<$Res>
    implements _$PayslipCopyWith<$Res> {
  __$PayslipCopyWithImpl(this._self, this._then);

  final _Payslip _self;
  final $Res Function(_Payslip) _then;

/// Create a copy of Payslip
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? periodLabel = null,Object? periodStart = null,Object? periodEnd = null,Object? employeeName = null,Object? designation = null,Object? department = null,Object? calendarDays = null,Object? paidDays = null,Object? unpaidDays = null,Object? gross = null,Object? attendanceDeduction = null,Object? totalDeductions = null,Object? netPayable = null,Object? correctionsTotal = null,Object? lines = null,}) {
  return _then(_Payslip(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,periodLabel: null == periodLabel ? _self.periodLabel : periodLabel // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as String,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as String,employeeName: null == employeeName ? _self.employeeName : employeeName // ignore: cast_nullable_to_non_nullable
as String,designation: null == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as String,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String,calendarDays: null == calendarDays ? _self.calendarDays : calendarDays // ignore: cast_nullable_to_non_nullable
as int,paidDays: null == paidDays ? _self.paidDays : paidDays // ignore: cast_nullable_to_non_nullable
as num,unpaidDays: null == unpaidDays ? _self.unpaidDays : unpaidDays // ignore: cast_nullable_to_non_nullable
as num,gross: null == gross ? _self.gross : gross // ignore: cast_nullable_to_non_nullable
as num,attendanceDeduction: null == attendanceDeduction ? _self.attendanceDeduction : attendanceDeduction // ignore: cast_nullable_to_non_nullable
as num,totalDeductions: null == totalDeductions ? _self.totalDeductions : totalDeductions // ignore: cast_nullable_to_non_nullable
as num,netPayable: null == netPayable ? _self.netPayable : netPayable // ignore: cast_nullable_to_non_nullable
as num,correctionsTotal: null == correctionsTotal ? _self.correctionsTotal : correctionsTotal // ignore: cast_nullable_to_non_nullable
as num,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<PayslipLine>,
  ));
}


}


/// @nodoc
mixin _$Payslips {

 int get count; List<Payslip> get results;
/// Create a copy of Payslips
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayslipsCopyWith<Payslips> get copyWith => _$PayslipsCopyWithImpl<Payslips>(this as Payslips, _$identity);

  /// Serializes this Payslips to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Payslips;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Payslips&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Payslips;
  return Object.hash(runtimeType,_this.count,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as Payslips;
  return 'Payslips(count: ${_this.count}, results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $PayslipsCopyWith<$Res>  {
  factory $PayslipsCopyWith(Payslips value, $Res Function(Payslips) _then) = _$PayslipsCopyWithImpl;
@useResult
$Res call({
 int count, List<Payslip> results
});




}
/// @nodoc
class _$PayslipsCopyWithImpl<$Res>
    implements $PayslipsCopyWith<$Res> {
  _$PayslipsCopyWithImpl(this._self, this._then);

  final Payslips _self;
  final $Res Function(Payslips) _then;

/// Create a copy of Payslips
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? results = null,}) {
  return _then(Payslips(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<Payslip>,
  ));
}

}


/// Adds pattern-matching-related methods to [Payslips].
extension PayslipsPatterns on Payslips {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Payslips value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Payslips() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Payslips value)  $default,){
final _that = this;
switch (_that) {
case _Payslips():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Payslips value)?  $default,){
final _that = this;
switch (_that) {
case _Payslips() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  List<Payslip> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Payslips() when $default != null:
return $default(_that.count,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  List<Payslip> results)  $default,) {final _that = this;
switch (_that) {
case _Payslips():
return $default(_that.count,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  List<Payslip> results)?  $default,) {final _that = this;
switch (_that) {
case _Payslips() when $default != null:
return $default(_that.count,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Payslips implements Payslips {
  const _Payslips({this.count = 0,  List<Payslip> results = const <Payslip>[]}): _results = results;
  factory _Payslips.fromJson(Map<String, dynamic> json) => _$PayslipsFromJson(json);

@override@JsonKey() final  int count;
 final  List<Payslip> _results;
@override@JsonKey() List<Payslip> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of Payslips
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayslipsCopyWith<_Payslips> get copyWith => __$PayslipsCopyWithImpl<_Payslips>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PayslipsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Payslips&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'Payslips(count: $count, results: $results)';
}


}

/// @nodoc
abstract mixin class _$PayslipsCopyWith<$Res> implements $PayslipsCopyWith<$Res> {
  factory _$PayslipsCopyWith(_Payslips value, $Res Function(_Payslips) _then) = __$PayslipsCopyWithImpl;
@override @useResult
$Res call({
 int count, List<Payslip> results
});




}
/// @nodoc
class __$PayslipsCopyWithImpl<$Res>
    implements _$PayslipsCopyWith<$Res> {
  __$PayslipsCopyWithImpl(this._self, this._then);

  final _Payslips _self;
  final $Res Function(_Payslips) _then;

/// Create a copy of Payslips
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? results = null,}) {
  return _then(_Payslips(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<Payslip>,
  ));
}


}

// dart format on
