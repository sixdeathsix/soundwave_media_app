import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_update.freezed.dart';

enum DashboardUpdateType {
  approved,
  royalty,
  rejected,
  milestone,
  moderation,
}

@freezed
abstract class DashboardUpdate with _$DashboardUpdate {
  const factory DashboardUpdate({
    required String id,
    required DashboardUpdateType type,
    required String title,
    required String description,
    required DateTime createdAt,
  }) = _DashboardUpdate;
}
