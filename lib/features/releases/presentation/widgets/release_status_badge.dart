import 'package:material_ui/material_ui.dart';
import 'package:soundwave_media_app/app/theme/app_colors.dart';
import 'package:soundwave_media_app/features/releases/domain/models/release_status.dart';
import 'package:soundwave_media_app/l10n/app_localizations.dart';

class ReleaseStatusBadge extends StatelessWidget {
  const ReleaseStatusBadge({
    required this.status,
    super.key,
  });

  final ReleaseStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final config = switch (status) {
      ReleaseStatus.moderation => (
          label: l10n.statusModeration,
          fg: AppColors.statusModerationFg,
          bg: AppColors.statusModerationBg,
          icon: Icons.schedule_rounded,
        ),
      ReleaseStatus.published => (
          label: l10n.statusPublished,
          fg: AppColors.statusPublishedFg,
          bg: AppColors.statusPublishedBg,
          icon: Icons.check_circle_rounded,
        ),
      ReleaseStatus.rejected => (
          label: l10n.statusRejected,
          fg: AppColors.statusRejectedFg,
          bg: AppColors.statusRejectedBg,
          icon: Icons.cancel_rounded,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: config.bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(config.icon, size: 14, color: config.fg),
          const SizedBox(width: 5),
          Text(
            config.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: config.fg,
            ),
          ),
        ],
      ),
    );
  }
}
