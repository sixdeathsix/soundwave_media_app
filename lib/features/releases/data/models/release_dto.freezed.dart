// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'release_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReleaseDto {

 String get id; String get title; String get artistName; String get coverUrl; String get releaseDate; String get status;
/// Create a copy of ReleaseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReleaseDtoCopyWith<ReleaseDto> get copyWith => _$ReleaseDtoCopyWithImpl<ReleaseDto>(this as ReleaseDto, _$identity);

  /// Serializes this ReleaseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReleaseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReleaseDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.artistName, _this.artistName) || other.artistName == _this.artistName)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReleaseDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.artistName,_this.coverUrl,_this.releaseDate,_this.status);
}

@override
String toString() {
  final _this = this as ReleaseDto;
  return 'ReleaseDto(id: ${_this.id}, title: ${_this.title}, artistName: ${_this.artistName}, coverUrl: ${_this.coverUrl}, releaseDate: ${_this.releaseDate}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $ReleaseDtoCopyWith<$Res>  {
  factory $ReleaseDtoCopyWith(ReleaseDto value, $Res Function(ReleaseDto) _then) = _$ReleaseDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String artistName, String coverUrl, String releaseDate, String status
});




}
/// @nodoc
class _$ReleaseDtoCopyWithImpl<$Res>
    implements $ReleaseDtoCopyWith<$Res> {
  _$ReleaseDtoCopyWithImpl(this._self, this._then);

  final ReleaseDto _self;
  final $Res Function(ReleaseDto) _then;

/// Create a copy of ReleaseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? artistName = null,Object? coverUrl = null,Object? releaseDate = null,Object? status = null,}) {
  return _then(ReleaseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,artistName: null == artistName ? _self.artistName : artistName // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,releaseDate: null == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReleaseDto].
extension ReleaseDtoPatterns on ReleaseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReleaseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReleaseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReleaseDto value)  $default,){
final _that = this;
switch (_that) {
case _ReleaseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReleaseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReleaseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String artistName,  String coverUrl,  String releaseDate,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReleaseDto() when $default != null:
return $default(_that.id,_that.title,_that.artistName,_that.coverUrl,_that.releaseDate,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String artistName,  String coverUrl,  String releaseDate,  String status)  $default,) {final _that = this;
switch (_that) {
case _ReleaseDto():
return $default(_that.id,_that.title,_that.artistName,_that.coverUrl,_that.releaseDate,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String artistName,  String coverUrl,  String releaseDate,  String status)?  $default,) {final _that = this;
switch (_that) {
case _ReleaseDto() when $default != null:
return $default(_that.id,_that.title,_that.artistName,_that.coverUrl,_that.releaseDate,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReleaseDto extends ReleaseDto {
  const _ReleaseDto({required this.id, required this.title, required this.artistName, required this.coverUrl, required this.releaseDate, required this.status}): super._();
  factory _ReleaseDto.fromJson(Map<String, dynamic> json) => _$ReleaseDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String artistName;
@override final  String coverUrl;
@override final  String releaseDate;
@override final  String status;

/// Create a copy of ReleaseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReleaseDtoCopyWith<_ReleaseDto> get copyWith => __$ReleaseDtoCopyWithImpl<_ReleaseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReleaseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReleaseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.artistName, artistName) || other.artistName == artistName)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,artistName,coverUrl,releaseDate,status);
}

@override
String toString() {
    return 'ReleaseDto(id: $id, title: $title, artistName: $artistName, coverUrl: $coverUrl, releaseDate: $releaseDate, status: $status)';
}


}

/// @nodoc
abstract mixin class _$ReleaseDtoCopyWith<$Res> implements $ReleaseDtoCopyWith<$Res> {
  factory _$ReleaseDtoCopyWith(_ReleaseDto value, $Res Function(_ReleaseDto) _then) = __$ReleaseDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String artistName, String coverUrl, String releaseDate, String status
});




}
/// @nodoc
class __$ReleaseDtoCopyWithImpl<$Res>
    implements _$ReleaseDtoCopyWith<$Res> {
  __$ReleaseDtoCopyWithImpl(this._self, this._then);

  final _ReleaseDto _self;
  final $Res Function(_ReleaseDto) _then;

/// Create a copy of ReleaseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? artistName = null,Object? coverUrl = null,Object? releaseDate = null,Object? status = null,}) {
  return _then(_ReleaseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,artistName: null == artistName ? _self.artistName : artistName // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,releaseDate: null == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
