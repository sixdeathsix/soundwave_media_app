import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:soundwave_media_app/app/theme/app_colors.dart';
import 'package:soundwave_media_app/core/errors/error_mapper.dart';
import 'package:soundwave_media_app/core/ui/widgets/empty_view.dart';
import 'package:soundwave_media_app/core/ui/widgets/error_view.dart';
import 'package:soundwave_media_app/core/ui/widgets/skeleton.dart';
import 'package:soundwave_media_app/core/utils/formatters.dart';
import 'package:soundwave_media_app/features/auth/presentation/controllers/auth_controller.dart';
import 'package:soundwave_media_app/features/dashboard/domain/models/dashboard_data.dart';
import 'package:soundwave_media_app/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:soundwave_media_app/features/dashboard/presentation/widgets/logout_confirm_dialog.dart';
import 'package:soundwave_media_app/features/dashboard/presentation/widgets/metric_card.dart';
import 'package:soundwave_media_app/features/dashboard/presentation/widgets/update_tile.dart';
import 'package:soundwave_media_app/l10n/app_localizations.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  Future<void> _handleLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await LogoutConfirmDialog.show(context);
    if (confirmed) {
      await ref.read(authControllerProvider.notifier).logout();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final dashboardAsync = ref.watch(dashboardControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Icon(
                Icons.graphic_eq_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                l10n.appTitle,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: l10n.logoutTooltip,
            onPressed: () => _handleLogout(context, ref),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () =>
              ref.read(dashboardControllerProvider.notifier).refresh(),
          child: dashboardAsync.when(
            loading: () => const DashboardSkeleton(),
            error: (error, _) => LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: ErrorView(
                    failure: mapErrorToFailure(error),
                    onRetry: () => ref
                        .read(dashboardControllerProvider.notifier)
                        .refresh(),
                  ),
                ),
              ),
            ),
            data: (data) => _DashboardContent(data: data),
          ),
        ),
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({required this.data});

  final DashboardData data;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final releasesCard = MetricCard(
      icon: Icons.album_outlined,
      iconColor: AppColors.primary,
      iconBackground: AppColors.primarySurface,
      label: l10n.metricReleases,
      value: AppFormatters.streams(data.releasesCount),
    );

    final streamsCard = MetricCard(
      icon: Icons.headphones_rounded,
      iconColor: AppColors.secondary,
      iconBackground: AppColors.secondarySurface,
      label: l10n.metricStreams,
      value: AppFormatters.streams(data.totalStreams),
    );

    final balanceCard = MetricCard(
      icon: Icons.account_balance_wallet_outlined,
      iconColor: AppColors.success,
      iconBackground: AppColors.successSurface,
      label: l10n.metricBalance,
      value: AppFormatters.currency(
        data.balance,
        currencyCode: data.currency,
      ),
    );

    final heroBalanceCard = MetricCard(
      icon: Icons.account_balance_wallet_outlined,
      iconColor: AppColors.success,
      iconBackground: AppColors.successSurface,
      label: l10n.metricBalance,
      value: AppFormatters.currency(
        data.balance,
        currencyCode: data.currency,
      ),
      horizontal: true,
      trailingBadge: data.currency.toUpperCase(),
    );

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Text(
          l10n.dashboardGreeting(data.userName),
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: 4),
        Text(
          l10n.dashboardOverviewSubtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 600;
            if (isWide) {
              return Row(
                children: [
                  Expanded(child: balanceCard),
                  const SizedBox(width: 12),
                  Expanded(child: releasesCard),
                  const SizedBox(width: 12),
                  Expanded(child: streamsCard),
                ],
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(child: releasesCard),
                    const SizedBox(width: 12),
                    Expanded(child: streamsCard),
                  ],
                ),
                const SizedBox(height: 12),
                heroBalanceCard,
              ],
            );
          },
        ),
        const SizedBox(height: 28),
        Text(
          l10n.recentUpdatesTitle,
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        if (data.updates.isEmpty)
          EmptyView(
            icon: Icons.notifications_none_rounded,
            title: l10n.noUpdatesTitle,
            subtitle: l10n.noUpdatesSubtitle,
          )
        else
          for (var i = 0; i < data.updates.length; i++) ...[
            UpdateTile(update: data.updates[i]),
            if (i < data.updates.length - 1) const SizedBox(height: 10),
          ],
      ],
    );
  }
}
