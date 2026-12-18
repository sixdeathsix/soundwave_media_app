import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soundwave_media_app/features/dashboard/domain/models/dashboard_update.dart';

part 'dashboard_data.freezed.dart';

@freezed
abstract class DashboardData with _$DashboardData {
  const factory DashboardData({
    required String userName,
    required int releasesCount,
    required int totalStreams,
    required double balance,
    required String currency,
    required List<DashboardUpdate> updates,
  }) = _DashboardData;
}
