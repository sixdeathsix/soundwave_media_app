import 'package:soundwave_media_app/features/dashboard/domain/models/dashboard_data.dart';

abstract interface class DashboardRepository {
  Future<DashboardData> getDashboard();
}
