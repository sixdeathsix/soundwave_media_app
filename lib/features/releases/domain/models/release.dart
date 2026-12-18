import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soundwave_media_app/features/releases/domain/models/release_status.dart';

part 'release.freezed.dart';

@freezed
abstract class Release with _$Release {
  const factory Release({
    required String id,
    required String title,
    required String artistName,
    required String coverUrl,
    required DateTime releaseDate,
    required ReleaseStatus status,
  }) = _Release;
}
