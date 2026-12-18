import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soundwave_media_app/app/theme/app_colors.dart';
import 'package:soundwave_media_app/core/ui/widgets/skeleton.dart';
import 'package:soundwave_media_app/core/utils/formatters.dart';
import 'package:soundwave_media_app/features/releases/domain/models/release.dart';
import 'package:soundwave_media_app/features/releases/presentation/widgets/release_status_badge.dart';

class ReleaseCard extends StatelessWidget {
  const ReleaseCard({
    required this.release,
    super.key,
  });

  final Release release;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: release.coverUrl,
                width: 84,
                height: 84,
                fit: BoxFit.cover,
                placeholder: (context, url) => const Skeleton(
                  width: 84,
                  height: 84,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                errorWidget: (context, url, error) => Container(
                  width: 84,
                  height: 84,
                  color: AppColors.surfaceVariant,
                  child: const Icon(
                    Icons.music_note_rounded,
                    color: AppColors.textMuted,
                    size: 32,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    release.title,
                    style: theme.textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    release.artistName,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      ReleaseStatusBadge(status: release.status),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          AppFormatters.releaseDate(release.releaseDate),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.textMuted,
                          ),
                          textAlign: TextAlign.end,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}