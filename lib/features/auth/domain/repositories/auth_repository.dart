import 'package:soundwave_media_app/features/auth/domain/models/auth_session.dart';
import 'package:soundwave_media_app/features/auth/domain/models/user.dart';

abstract interface class AuthRepository {
  Future<AuthSession> login({
    required String email,
    required String password,
  });

  Future<void> logout();

  Future<User?> restoreSession();

  String? getLastEmail();
}
