// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_update_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardUpdateDto _$DashboardUpdateDtoFromJson(Map<String, dynamic> json) =>
    _DashboardUpdateDto(
      id: json['id'] as String,
      type: json['type'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$DashboardUpdateDtoToJson(_DashboardUpdateDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'description': instance.description,
      'createdAt': instance.createdAt,
    };
