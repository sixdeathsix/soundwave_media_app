import 'package:material_ui/material_ui.dart';
import 'package:soundwave_media_app/app/theme/app_colors.dart';
import 'package:soundwave_media_app/features/releases/domain/models/release_status.dart';
import 'package:soundwave_media_app/l10n/app_localizations.dart';

class ReleaseFilterBar extends StatelessWidget {
  const ReleaseFilterBar({
    required this.selectedStatus,
    required this.onSelected,
    super.key,
  });

  final ReleaseStatus? selectedStatus;
  final ValueChanged<ReleaseStatus?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final filters = <(ReleaseStatus?, String)>[
      (null, l10n.filterAll),
      (ReleaseStatus.moderation, l10n.statusModeration),
      (ReleaseStatus.published, l10n.statusPublished),
      (ReleaseStatus.rejected, l10n.statusRejected),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          for (var i = 0; i < filters.length; i++) ...[
            ChoiceChip(
              label: Text(filters[i].$2),
              selected: selectedStatus == filters[i].$1,
              showCheckmark: false,
              selectedColor: AppColors.primarySurface,
              labelStyle: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: selectedStatus == filters[i].$1
                    ? AppColors.primary
                    : AppColors.textSecondary,
              ),
              side: BorderSide(
                color: selectedStatus == filters[i].$1
                    ? AppColors.primary
                    : AppColors.border,
              ),
              onSelected: (_) => onSelected(filters[i].$1),
            ),
            if (i < filters.length - 1) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}
