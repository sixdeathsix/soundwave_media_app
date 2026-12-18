import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soundwave_media_app/features/auth/data/models/user_dto.dart';
import 'package:soundwave_media_app/features/auth/domain/models/auth_session.dart';

part 'auth_response_dto.freezed.dart';
part 'auth_response_dto.g.dart';

@freezed
abstract class AuthResponseDto with _$AuthResponseDto {
  const AuthResponseDto._();

  const factory AuthResponseDto({
    required String token,
    required UserDto user,
  }) = _AuthResponseDto;

  factory AuthResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseDtoFromJson(json);

  AuthSession toDomain() {
    return AuthSession(
      token: token,
      user: user.toDomain(),
    );
  }
}
