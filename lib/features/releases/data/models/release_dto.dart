import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soundwave_media_app/features/releases/domain/models/release.dart';
import 'package:soundwave_media_app/features/releases/domain/models/release_status.dart';

part 'release_dto.freezed.dart';
part 'release_dto.g.dart';

@freezed
abstract class ReleaseDto with _$ReleaseDto {
  const ReleaseDto._();

  const factory ReleaseDto({
    required String id,
    required String title,
    required String artistName,
    required String coverUrl,
    required String releaseDate,
    required String status,
  }) = _ReleaseDto;

  factory ReleaseDto.fromJson(Map<String, dynamic> json) =>
      _$ReleaseDtoFromJson(json);

  Release toDomain() {
    final parsedStatus = switch (status) {
      'published' => ReleaseStatus.published,
      'rejected' => ReleaseStatus.rejected,
      _ => ReleaseStatus.moderation,
    };

    return Release(
      id: id,
      title: title,
      artistName: artistName,
      coverUrl: coverUrl,
      releaseDate: DateTime.parse(releaseDate),
      status: parsedStatus,
    );
  }
}
