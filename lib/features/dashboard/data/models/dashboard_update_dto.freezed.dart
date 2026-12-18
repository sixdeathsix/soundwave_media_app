// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_update_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardUpdateDto {

 String get id; String get type; String get title; String get description; String get createdAt;
/// Create a copy of DashboardUpdateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardUpdateDtoCopyWith<DashboardUpdateDto> get copyWith => _$DashboardUpdateDtoCopyWithImpl<DashboardUpdateDto>(this as DashboardUpdateDto, _$identity);

  /// Serializes this DashboardUpdateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DashboardUpdateDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardUpdateDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DashboardUpdateDto;
  return Object.hash(runtimeType,_this.id,_this.type,_this.title,_this.description,_this.createdAt);
}

@override
String toString() {
  final _this = this as DashboardUpdateDto;
  return 'DashboardUpdateDto(id: ${_this.id}, type: ${_this.type}, title: ${_this.title}, description: ${_this.description}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $DashboardUpdateDtoCopyWith<$Res>  {
  factory $DashboardUpdateDtoCopyWith(DashboardUpdateDto value, $Res Function(DashboardUpdateDto) _then) = _$DashboardUpdateDtoCopyWithImpl;
@useResult
$Res call({
 String id, String type, String title, String description, String createdAt
});




}
/// @nodoc
class _$DashboardUpdateDtoCopyWithImpl<$Res>
    implements $DashboardUpdateDtoCopyWith<$Res> {
  _$DashboardUpdateDtoCopyWithImpl(this._self, this._then);

  final DashboardUpdateDto _self;
  final $Res Function(DashboardUpdateDto) _then;

/// Create a copy of DashboardUpdateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? title = null,Object? description = null,Object? createdAt = null,}) {
  return _then(DashboardUpdateDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardUpdateDto].
extension DashboardUpdateDtoPatterns on DashboardUpdateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardUpdateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardUpdateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardUpdateDto value)  $default,){
final _that = this;
switch (_that) {
case _DashboardUpdateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardUpdateDto value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardUpdateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  String title,  String description,  String createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardUpdateDto() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.description,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  String title,  String description,  String createdAt)  $default,) {final _that = this;
switch (_that) {
case _DashboardUpdateDto():
return $default(_that.id,_that.type,_that.title,_that.description,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  String title,  String description,  String createdAt)?  $default,) {final _that = this;
switch (_that) {
case _DashboardUpdateDto() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.description,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardUpdateDto extends DashboardUpdateDto {
  const _DashboardUpdateDto({required this.id, required this.type, required this.title, required this.description, required this.createdAt}): super._();
  factory _DashboardUpdateDto.fromJson(Map<String, dynamic> json) => _$DashboardUpdateDtoFromJson(json);

@override final  String id;
@override final  String type;
@override final  String title;
@override final  String description;
@override final  String createdAt;

/// Create a copy of DashboardUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardUpdateDtoCopyWith<_DashboardUpdateDto> get copyWith => __$DashboardUpdateDtoCopyWithImpl<_DashboardUpdateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardUpdateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardUpdateDto&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,title,description,createdAt);
}

@override
String toString() {
    return 'DashboardUpdateDto(id: $id, type: $type, title: $title, description: $description, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$DashboardUpdateDtoCopyWith<$Res> implements $DashboardUpdateDtoCopyWith<$Res> {
  factory _$DashboardUpdateDtoCopyWith(_DashboardUpdateDto value, $Res Function(_DashboardUpdateDto) _then) = __$DashboardUpdateDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, String title, String description, String createdAt
});




}
/// @nodoc
class __$DashboardUpdateDtoCopyWithImpl<$Res>
    implements _$DashboardUpdateDtoCopyWith<$Res> {
  __$DashboardUpdateDtoCopyWithImpl(this._self, this._then);

  final _DashboardUpdateDto _self;
  final $Res Function(_DashboardUpdateDto) _then;

/// Create a copy of DashboardUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? title = null,Object? description = null,Object? createdAt = null,}) {
  return _then(_DashboardUpdateDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
