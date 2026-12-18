import 'package:material_ui/material_ui.dart';
import 'package:soundwave_media_app/app/theme/app_colors.dart';
import 'package:soundwave_media_app/core/utils/formatters.dart';
import 'package:soundwave_media_app/features/dashboard/domain/models/dashboard_update.dart';

class UpdateTile extends StatelessWidget {
  const UpdateTile({
    required this.update,
    super.key,
  });

  final DashboardUpdate update;

  ({IconData icon, Color fg, Color bg}) _visualsForType() {
    return switch (update.type) {
      DashboardUpdateType.approved => (
          icon: Icons.check_circle_outline_rounded,
          fg: AppColors.statusPublishedFg,
          bg: AppColors.statusPublishedBg,
        ),
      DashboardUpdateType.royalty => (
          icon: Icons.account_balance_wallet_outlined,
          fg: AppColors.primary,
          bg: AppColors.primarySurface,
        ),
      DashboardUpdateType.rejected => (
          icon: Icons.error_outline_rounded,
          fg: AppColors.statusRejectedFg,
          bg: AppColors.statusRejectedBg,
        ),
      DashboardUpdateType.milestone => (
          icon: Icons.trending_up_rounded,
          fg: AppColors.secondary,
          bg: AppColors.secondarySurface,
        ),
      DashboardUpdateType.moderation => (
          icon: Icons.schedule_rounded,
          fg: AppColors.statusModerationFg,
          bg: AppColors.statusModerationBg,
        ),
    };
  }

  void _showDetailsSheet(BuildContext context) {
    final theme = Theme.of(context);
    final visuals = _visualsForType();

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: visuals.bg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(visuals.icon, color: visuals.fg, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          update.title,
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          AppFormatters.updateDate(update.createdAt),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                update.description,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: AppColors.textPrimary,
                  height: 1.5,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final visuals = _visualsForType();

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _showDetailsSheet(context),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: visuals.bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(visuals.icon, color: visuals.fg, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            update.title,
                            style: theme.textTheme.titleMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: AppColors.textMuted,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      update.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppFormatters.updateDate(update.createdAt),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
