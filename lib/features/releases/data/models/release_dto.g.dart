// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'release_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReleaseDto _$ReleaseDtoFromJson(Map<String, dynamic> json) => _ReleaseDto(
  id: json['id'] as String,
  title: json['title'] as String,
  artistName: json['artistName'] as String,
  coverUrl: json['coverUrl'] as String,
  releaseDate: json['releaseDate'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$ReleaseDtoToJson(_ReleaseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'artistName': instance.artistName,
      'coverUrl': instance.coverUrl,
      'releaseDate': instance.releaseDate,
      'status': instance.status,
    };
