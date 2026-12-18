// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardDto {

 String get userName; int get releasesCount; int get totalStreams; double get balance; String get currency; List<DashboardUpdateDto> get updates;
/// Create a copy of DashboardDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardDtoCopyWith<DashboardDto> get copyWith => _$DashboardDtoCopyWithImpl<DashboardDto>(this as DashboardDto, _$identity);

  /// Serializes this DashboardDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DashboardDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardDto&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.releasesCount, _this.releasesCount) || other.releasesCount == _this.releasesCount)&&(identical(other.totalStreams, _this.totalStreams) || other.totalStreams == _this.totalStreams)&&(identical(other.balance, _this.balance) || other.balance == _this.balance)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&const DeepCollectionEquality().equals(other.updates, _this.updates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DashboardDto;
  return Object.hash(runtimeType,_this.userName,_this.releasesCount,_this.totalStreams,_this.balance,_this.currency,const DeepCollectionEquality().hash(_this.updates));
}

@override
String toString() {
  final _this = this as DashboardDto;
  return 'DashboardDto(userName: ${_this.userName}, releasesCount: ${_this.releasesCount}, totalStreams: ${_this.totalStreams}, balance: ${_this.balance}, currency: ${_this.currency}, updates: ${_this.updates})';
}


}

/// @nodoc
abstract mixin class $DashboardDtoCopyWith<$Res>  {
  factory $DashboardDtoCopyWith(DashboardDto value, $Res Function(DashboardDto) _then) = _$DashboardDtoCopyWithImpl;
@useResult
$Res call({
 String userName, int releasesCount, int totalStreams, double balance, String currency, List<DashboardUpdateDto> updates
});




}
/// @nodoc
class _$DashboardDtoCopyWithImpl<$Res>
    implements $DashboardDtoCopyWith<$Res> {
  _$DashboardDtoCopyWithImpl(this._self, this._then);

  final DashboardDto _self;
  final $Res Function(DashboardDto) _then;

/// Create a copy of DashboardDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userName = null,Object? releasesCount = null,Object? totalStreams = null,Object? balance = null,Object? currency = null,Object? updates = null,}) {
  return _then(DashboardDto(
userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,releasesCount: null == releasesCount ? _self.releasesCount : releasesCount // ignore: cast_nullable_to_non_nullable
as int,totalStreams: null == totalStreams ? _self.totalStreams : totalStreams // ignore: cast_nullable_to_non_nullable
as int,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,updates: null == updates ? _self.updates : updates // ignore: cast_nullable_to_non_nullable
as List<DashboardUpdateDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardDto].
extension DashboardDtoPatterns on DashboardDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardDto value)  $default,){
final _that = this;
switch (_that) {
case _DashboardDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardDto value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userName,  int releasesCount,  int totalStreams,  double balance,  String currency,  List<DashboardUpdateDto> updates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardDto() when $default != null:
return $default(_that.userName,_that.releasesCount,_that.totalStreams,_that.balance,_that.currency,_that.updates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userName,  int releasesCount,  int totalStreams,  double balance,  String currency,  List<DashboardUpdateDto> updates)  $default,) {final _that = this;
switch (_that) {
case _DashboardDto():
return $default(_that.userName,_that.releasesCount,_that.totalStreams,_that.balance,_that.currency,_that.updates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userName,  int releasesCount,  int totalStreams,  double balance,  String currency,  List<DashboardUpdateDto> updates)?  $default,) {final _that = this;
switch (_that) {
case _DashboardDto() when $default != null:
return $default(_that.userName,_that.releasesCount,_that.totalStreams,_that.balance,_that.currency,_that.updates);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardDto extends DashboardDto {
  const _DashboardDto({required this.userName, required this.releasesCount, required this.totalStreams, required this.balance, required this.currency, required  List<DashboardUpdateDto> updates}): _updates = updates,super._();
  factory _DashboardDto.fromJson(Map<String, dynamic> json) => _$DashboardDtoFromJson(json);

@override final  String userName;
@override final  int releasesCount;
@override final  int totalStreams;
@override final  double balance;
@override final  String currency;
 final  List<DashboardUpdateDto> _updates;
@override List<DashboardUpdateDto> get updates {
  if (_updates is EqualUnmodifiableListView) return _updates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_updates);
}


/// Create a copy of DashboardDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardDtoCopyWith<_DashboardDto> get copyWith => __$DashboardDtoCopyWithImpl<_DashboardDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardDto&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.releasesCount, releasesCount) || other.releasesCount == releasesCount)&&(identical(other.totalStreams, totalStreams) || other.totalStreams == totalStreams)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.currency, currency) || other.currency == currency)&&const DeepCollectionEquality().equals(other.updates, _updates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userName,releasesCount,totalStreams,balance,currency,const DeepCollectionEquality().hash(_updates));
}

@override
String toString() {
    return 'DashboardDto(userName: $userName, releasesCount: $releasesCount, totalStreams: $totalStreams, balance: $balance, currency: $currency, updates: $updates)';
}


}

/// @nodoc
abstract mixin class _$DashboardDtoCopyWith<$Res> implements $DashboardDtoCopyWith<$Res> {
  factory _$DashboardDtoCopyWith(_DashboardDto value, $Res Function(_DashboardDto) _then) = __$DashboardDtoCopyWithImpl;
@override @useResult
$Res call({
 String userName, int releasesCount, int totalStreams, double balance, String currency, List<DashboardUpdateDto> updates
});




}
/// @nodoc
class __$DashboardDtoCopyWithImpl<$Res>
    implements _$DashboardDtoCopyWith<$Res> {
  __$DashboardDtoCopyWithImpl(this._self, this._then);

  final _DashboardDto _self;
  final $Res Function(_DashboardDto) _then;

/// Create a copy of DashboardDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userName = null,Object? releasesCount = null,Object? totalStreams = null,Object? balance = null,Object? currency = null,Object? updates = null,}) {
  return _then(_DashboardDto(
userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,releasesCount: null == releasesCount ? _self.releasesCount : releasesCount // ignore: cast_nullable_to_non_nullable
as int,totalStreams: null == totalStreams ? _self.totalStreams : totalStreams // ignore: cast_nullable_to_non_nullable
as int,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,updates: null == updates ? _self._updates : updates // ignore: cast_nullable_to_non_nullable
as List<DashboardUpdateDto>,
  ));
}


}

// dart format on
