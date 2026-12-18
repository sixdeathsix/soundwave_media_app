import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:soundwave_media_app/core/errors/error_mapper.dart';
import 'package:soundwave_media_app/core/ui/widgets/empty_view.dart';
import 'package:soundwave_media_app/core/ui/widgets/error_view.dart';
import 'package:soundwave_media_app/core/ui/widgets/skeleton.dart';
import 'package:soundwave_media_app/features/releases/presentation/controllers/releases_controller.dart';
import 'package:soundwave_media_app/features/releases/presentation/widgets/release_card.dart';
import 'package:soundwave_media_app/features/releases/presentation/widgets/release_filter_bar.dart';
import 'package:soundwave_media_app/l10n/app_localizations.dart';

class ReleasesScreen extends ConsumerWidget {
  const ReleasesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final selectedStatus = ref.watch(releaseStatusFilterProvider);
    final filteredReleasesAsync = ref.watch(filteredReleasesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.releasesTitle),
      ),
      body: SafeArea(
        child: Column(
          children: [
            ReleaseFilterBar(
              selectedStatus: selectedStatus,
              onSelected: (status) =>
                  ref.read(releaseStatusFilterProvider.notifier).select(status),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () =>
                    ref.read(releasesControllerProvider.notifier).refresh(),
                child: filteredReleasesAsync.when(
                  loading: () => const ReleasesSkeleton(),
                  error: (error, _) => LayoutBuilder(
                    builder: (context, constraints) => SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints(minHeight: constraints.maxHeight),
                        child: ErrorView(
                          failure: mapErrorToFailure(error),
                          onRetry: () => ref
                              .read(releasesControllerProvider.notifier)
                              .refresh(),
                        ),
                      ),
                    ),
                  ),
                  data: (releases) {
                    if (releases.isEmpty) {
                      return LayoutBuilder(
                        builder: (context, constraints) =>
                            SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: constraints.maxHeight,
                            ),
                            child: EmptyView(
                              icon: Icons.library_music_outlined,
                              title: l10n.emptyReleasesTitle,
                              subtitle: selectedStatus == null
                                  ? l10n.emptyAllReleasesSubtitle
                                  : l10n.emptyReleasesSubtitle,
                            ),
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: releases.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) => ReleaseCard(
                        release: releases[index],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
