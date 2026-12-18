import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soundwave_media_app/features/dashboard/domain/models/dashboard_update.dart';

part 'dashboard_update_dto.freezed.dart';
part 'dashboard_update_dto.g.dart';

@freezed
abstract class DashboardUpdateDto with _$DashboardUpdateDto {
  const DashboardUpdateDto._();

  const factory DashboardUpdateDto({
    required String id,
    required String type,
    required String title,
    required String description,
    required String createdAt,
  }) = _DashboardUpdateDto;

  factory DashboardUpdateDto.fromJson(Map<String, dynamic> json) =>
      _$DashboardUpdateDtoFromJson(json);

  DashboardUpdate toDomain() {
    final parsedType = switch (type) {
      'approved' => DashboardUpdateType.approved,
      'royalty' => DashboardUpdateType.royalty,
      'rejected' => DashboardUpdateType.rejected,
      'milestone' => DashboardUpdateType.milestone,
      _ => DashboardUpdateType.moderation,
    };

    return DashboardUpdate(
      id: id,
      type: parsedType,
      title: title,
      description: description,
      createdAt: DateTime.parse(createdAt),
    );
  }
}
