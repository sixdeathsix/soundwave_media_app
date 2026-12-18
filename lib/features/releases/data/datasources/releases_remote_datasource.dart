import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:soundwave_media_app/core/network/dio_client.dart';
import 'package:soundwave_media_app/features/releases/data/models/release_dto.dart';

class ReleasesRemoteDataSource {
  ReleasesRemoteDataSource(this._dioClient);

  final DioClient _dioClient;

  Future<List<ReleaseDto>> fetchReleases() async {
    final response = await _dioClient.get<Map<String, dynamic>>('/releases');
    final items = response.data?['items'] as List<dynamic>? ?? const [];
    return items
        .map((item) => ReleaseDto.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

final releasesRemoteDataSourceProvider = Provider<ReleasesRemoteDataSource>(
  (ref) => ReleasesRemoteDataSource(ref.watch(dioClientProvider)),
);
