import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:soundwave_media_app/core/errors/error_mapper.dart';
import 'package:soundwave_media_app/features/releases/data/datasources/releases_remote_datasource.dart';
import 'package:soundwave_media_app/features/releases/domain/models/release.dart';
import 'package:soundwave_media_app/features/releases/domain/repositories/releases_repository.dart';

class ReleasesRepositoryImpl implements ReleasesRepository {
  ReleasesRepositoryImpl(this._remoteDataSource);

  final ReleasesRemoteDataSource _remoteDataSource;

  @override
  Future<List<Release>> getReleases() async {
    try {
      final dtos = await _remoteDataSource.fetchReleases();
      return dtos.map((dto) => dto.toDomain()).toList();
    } catch (error) {
      throw mapErrorToFailure(error);
    }
  }
}

final releasesRepositoryProvider = Provider<ReleasesRepository>(
  (ref) => ReleasesRepositoryImpl(ref.watch(releasesRemoteDataSourceProvider)),
);
