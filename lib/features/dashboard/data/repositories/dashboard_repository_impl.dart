import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:soundwave_media_app/core/errors/error_mapper.dart';
import 'package:soundwave_media_app/features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'package:soundwave_media_app/features/dashboard/domain/models/dashboard_data.dart';
import 'package:soundwave_media_app/features/dashboard/domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  DashboardRepositoryImpl(this._remoteDataSource);

  final DashboardRemoteDataSource _remoteDataSource;

  @override
  Future<DashboardData> getDashboard() async {
    try {
      final dto = await _remoteDataSource.fetchDashboard();
      return dto.toDomain();
    } catch (error) {
      throw mapErrorToFailure(error);
    }
  }
}

final dashboardRepositoryProvider = Provider<DashboardRepository>(
  (ref) => DashboardRepositoryImpl(ref.watch(dashboardRemoteDataSourceProvider)),
);
