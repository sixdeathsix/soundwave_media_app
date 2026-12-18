// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_update.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardUpdate {

 String get id; DashboardUpdateType get type; String get title; String get description; DateTime get createdAt;
/// Create a copy of DashboardUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardUpdateCopyWith<DashboardUpdate> get copyWith => _$DashboardUpdateCopyWithImpl<DashboardUpdate>(this as DashboardUpdate, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DashboardUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardUpdate&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as DashboardUpdate;
  return Object.hash(runtimeType,_this.id,_this.type,_this.title,_this.description,_this.createdAt);
}

@override
String toString() {
  final _this = this as DashboardUpdate;
  return 'DashboardUpdate(id: ${_this.id}, type: ${_this.type}, title: ${_this.title}, description: ${_this.description}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $DashboardUpdateCopyWith<$Res>  {
  factory $DashboardUpdateCopyWith(DashboardUpdate value, $Res Function(DashboardUpdate) _then) = _$DashboardUpdateCopyWithImpl;
@useResult
$Res call({
 String id, DashboardUpdateType type, String title, String description, DateTime createdAt
});




}
/// @nodoc
class _$DashboardUpdateCopyWithImpl<$Res>
    implements $DashboardUpdateCopyWith<$Res> {
  _$DashboardUpdateCopyWithImpl(this._self, this._then);

  final DashboardUpdate _self;
  final $Res Function(DashboardUpdate) _then;

/// Create a copy of DashboardUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? title = null,Object? description = null,Object? createdAt = null,}) {
  return _then(DashboardUpdate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as DashboardUpdateType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardUpdate].
extension DashboardUpdatePatterns on DashboardUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardUpdate value)  $default,){
final _that = this;
switch (_that) {
case _DashboardUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DashboardUpdateType type,  String title,  String description,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardUpdate() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DashboardUpdateType type,  String title,  String description,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _DashboardUpdate():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DashboardUpdateType type,  String title,  String description,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _DashboardUpdate() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.description,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _DashboardUpdate implements DashboardUpdate {
  const _DashboardUpdate({required this.id, required this.type, required this.title, required this.description, required this.createdAt});
  

@override final  String id;
@override final  DashboardUpdateType type;
@override final  String title;
@override final  String description;
@override final  DateTime createdAt;

/// Create a copy of DashboardUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardUpdateCopyWith<_DashboardUpdate> get copyWith => __$DashboardUpdateCopyWithImpl<_DashboardUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardUpdate&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,title,description,createdAt);
}

@override
String toString() {
    return 'DashboardUpdate(id: $id, type: $type, title: $title, description: $description, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$DashboardUpdateCopyWith<$Res> implements $DashboardUpdateCopyWith<$Res> {
  factory _$DashboardUpdateCopyWith(_DashboardUpdate value, $Res Function(_DashboardUpdate) _then) = __$DashboardUpdateCopyWithImpl;
@override @useResult
$Res call({
 String id, DashboardUpdateType type, String title, String description, DateTime createdAt
});




}
/// @nodoc
class __$DashboardUpdateCopyWithImpl<$Res>
    implements _$DashboardUpdateCopyWith<$Res> {
  __$DashboardUpdateCopyWithImpl(this._self, this._then);

  final _DashboardUpdate _self;
  final $Res Function(_DashboardUpdate) _then;

/// Create a copy of DashboardUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? title = null,Object? description = null,Object? createdAt = null,}) {
  return _then(_DashboardUpdate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as DashboardUpdateType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
