import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:soundwave_media_app/features/releases/data/repositories/releases_repository_impl.dart';
import 'package:soundwave_media_app/features/releases/domain/models/release.dart';
import 'package:soundwave_media_app/features/releases/domain/models/release_status.dart';

class ReleasesController extends AsyncNotifier<List<Release>> {
  @override
  Future<List<Release>> build() {
    return ref.watch(releasesRepositoryProvider).getReleases();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    final nextState = await AsyncValue.guard(
      () => ref.read(releasesRepositoryProvider).getReleases(),
    );
    if (!ref.mounted) return;
    state = nextState;
  }
}

final releasesControllerProvider =
    AsyncNotifierProvider.autoDispose<ReleasesController, List<Release>>(
  ReleasesController.new,
);

class ReleaseStatusFilterNotifier extends Notifier<ReleaseStatus?> {
  @override
  ReleaseStatus? build() => null;

  void select(ReleaseStatus? status) {
    state = status;
  }
}

final releaseStatusFilterProvider =
    NotifierProvider<ReleaseStatusFilterNotifier, ReleaseStatus?>(
  ReleaseStatusFilterNotifier.new,
);

final filteredReleasesProvider =
    Provider.autoDispose<AsyncValue<List<Release>>>((ref) {
  final releasesAsync = ref.watch(releasesControllerProvider);
  final selectedStatus = ref.watch(releaseStatusFilterProvider);

  return releasesAsync.whenData((releases) {
    if (selectedStatus == null) {
      return releases;
    }
    return releases
        .where((release) => release.status == selectedStatus)
        .toList();
  });
});
