import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soundwave_media_app/features/dashboard/data/models/dashboard_update_dto.dart';
import 'package:soundwave_media_app/features/dashboard/domain/models/dashboard_data.dart';

part 'dashboard_dto.freezed.dart';
part 'dashboard_dto.g.dart';

@freezed
abstract class DashboardDto with _$DashboardDto {
  const DashboardDto._();

  const factory DashboardDto({
    required String userName,
    required int releasesCount,
    required int totalStreams,
    required double balance,
    required String currency,
    required List<DashboardUpdateDto> updates,
  }) = _DashboardDto;

  factory DashboardDto.fromJson(Map<String, dynamic> json) =>
      _$DashboardDtoFromJson(json);

  DashboardData toDomain() {
    return DashboardData(
      userName: userName,
      releasesCount: releasesCount,
      totalStreams: totalStreams,
      balance: balance,
      currency: currency,
      updates: updates.map((item) => item.toDomain()).toList(),
    );
  }
}
