import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:soundwave_media_app/core/errors/error_mapper.dart';
import 'package:soundwave_media_app/core/storage/prefs_service.dart';
import 'package:soundwave_media_app/core/storage/secure_storage_service.dart';
import 'package:soundwave_media_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:soundwave_media_app/features/auth/domain/models/auth_session.dart';
import 'package:soundwave_media_app/features/auth/domain/models/user.dart';
import 'package:soundwave_media_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required SecureStorageService secureStorageService,
    required PrefsService prefsService,
  })  : _remoteDataSource = remoteDataSource,
        _secureStorageService = secureStorageService,
        _prefsService = prefsService;

  final AuthRemoteDataSource _remoteDataSource;
  final SecureStorageService _secureStorageService;
  final PrefsService _prefsService;

  @override
  Future<AuthSession> login({
    required String email,
    required String password,
  }) async {
    try {
      final dto = await _remoteDataSource.login(
        email: email.trim(),
        password: password,
      );
      final session = dto.toDomain();

      await _secureStorageService.saveToken(session.token);
      await _prefsService.saveUserProfile(
        id: session.user.id,
        name: session.user.name,
        artistName: session.user.artistName,
        email: session.user.email,
      );

      return session;
    } catch (error) {
      throw mapErrorToFailure(error);
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _remoteDataSource.logout();
    } catch (_) {
      // Локальная очистка сессии выполняется независимо от ответа сервера.
    } finally {
      await _secureStorageService.deleteToken();
      await _prefsService.clearUserProfile();
    }
  }

  @override
  Future<User?> restoreSession() async {
    final token = await _secureStorageService.getToken();
    if (token == null || token.isEmpty) {
      return null;
    }

    final savedProfile = _prefsService.getUserProfile();
    if (savedProfile != null) {
      return User(
        id: savedProfile.id,
        name: savedProfile.name,
        artistName: savedProfile.artistName,
        email: savedProfile.email,
      );
    }

    return User(
      id: 'usr_restored',
      name: 'Артист',
      artistName: 'Артист',
      email: _prefsService.getLastEmail() ?? '',
    );
  }

  @override
  String? getLastEmail() {
    return _prefsService.getLastEmail();
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
    secureStorageService: ref.watch(secureStorageServiceProvider),
    prefsService: ref.watch(prefsServiceProvider),
  );
});
