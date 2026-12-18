import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soundwave_media_app/features/auth/domain/models/user.dart';

part 'auth_session.freezed.dart';

@freezed
abstract class AuthSession with _$AuthSession {
  const factory AuthSession({
    required String token,
    required User user,
  }) = _AuthSession;
}
