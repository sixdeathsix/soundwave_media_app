import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:soundwave_media_app/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:soundwave_media_app/features/dashboard/domain/models/dashboard_data.dart';

class DashboardController extends AsyncNotifier<DashboardData> {
  @override
  Future<DashboardData> build() {
    return ref.watch(dashboardRepositoryProvider).getDashboard();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    final nextState = await AsyncValue.guard(
      () => ref.read(dashboardRepositoryProvider).getDashboard(),
    );
    if (!ref.mounted) return;
    state = nextState;
  }
}

final dashboardControllerProvider =
    AsyncNotifierProvider.autoDispose<DashboardController, DashboardData>(
  DashboardController.new,
);
