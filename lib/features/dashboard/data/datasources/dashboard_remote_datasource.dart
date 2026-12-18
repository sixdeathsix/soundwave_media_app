import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:soundwave_media_app/core/network/dio_client.dart';
import 'package:soundwave_media_app/features/dashboard/data/models/dashboard_dto.dart';

class DashboardRemoteDataSource {
  DashboardRemoteDataSource(this._dioClient);

  final DioClient _dioClient;

  Future<DashboardDto> fetchDashboard() async {
    final response = await _dioClient.get<Map<String, dynamic>>('/dashboard');
    return DashboardDto.fromJson(response.data!);
  }
}

final dashboardRemoteDataSourceProvider = Provider<DashboardRemoteDataSource>(
  (ref) => DashboardRemoteDataSource(ref.watch(dioClientProvider)),
);
