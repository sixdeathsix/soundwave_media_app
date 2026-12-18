import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soundwave_media_app/features/auth/domain/models/user.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
abstract class UserDto with _$UserDto {
  const UserDto._();

  const factory UserDto({
    required String id,
    required String name,
    required String artistName,
    required String email,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);

  User toDomain() {
    return User(
      id: id,
      name: name,
      artistName: artistName,
      email: email,
    );
  }
}
