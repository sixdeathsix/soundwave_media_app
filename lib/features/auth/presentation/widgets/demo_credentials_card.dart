import 'package:material_ui/material_ui.dart';
import 'package:soundwave_media_app/app/theme/app_colors.dart';
import 'package:soundwave_media_app/l10n/app_localizations.dart';

class DemoCredentialsCard extends StatelessWidget {
  const DemoCredentialsCard({
    required this.onAutofill,
    required this.enabled,
    super.key,
  });

  final VoidCallback onAutofill;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.primarySurface.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.18),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.info_outline_rounded,
                size: 18,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                l10n.demoCredentialsTitle,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: AppColors.primaryDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.demoCredentialsBody,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.textPrimary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: enabled ? onAutofill : null,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                foregroundColor: AppColors.primary,
              ),
              icon: const Icon(Icons.auto_fix_high_rounded, size: 16),
              label: Text(l10n.demoAutofillButton),
            ),
          ),
        ],
      ),
    );
  }
}
