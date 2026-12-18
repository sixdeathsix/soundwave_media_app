// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardDto _$DashboardDtoFromJson(Map<String, dynamic> json) =>
    _DashboardDto(
      userName: json['userName'] as String,
      releasesCount: (json['releasesCount'] as num).toInt(),
      totalStreams: (json['totalStreams'] as num).toInt(),
      balance: (json['balance'] as num).toDouble(),
      currency: json['currency'] as String,
      updates: (json['updates'] as List<dynamic>)
          .map((e) => DashboardUpdateDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DashboardDtoToJson(_DashboardDto instance) =>
    <String, dynamic>{
      'userName': instance.userName,
      'releasesCount': instance.releasesCount,
      'totalStreams': instance.totalStreams,
      'balance': instance.balance,
      'currency': instance.currency,
      'updates': instance.updates,
    };
