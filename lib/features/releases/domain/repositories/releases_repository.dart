import 'package:soundwave_media_app/features/releases/domain/models/release.dart';

abstract interface class ReleasesRepository {
  Future<List<Release>> getReleases();
}
