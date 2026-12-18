import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:soundwave_media_app/core/network/dio_client.dart';
import 'package:soundwave_media_app/features/auth/data/models/auth_response_dto.dart';

class AuthRemoteDataSource {
  AuthRemoteDataSource(this._dioClient);

  final DioClient _dioClient;

  Future<AuthResponseDto> login({
    required String email,
    required String password,
  }) async {
    final response = await _dioClient.post<Map<String, dynamic>>(
      '/auth/login',
      data: {
        'email': email,
        'password': password,
      },
    );
    return AuthResponseDto.fromJson(response.data!);
  }

  Future<void> logout() async {
    await _dioClient.post<Map<String, dynamic>>('/auth/logout');
  }
}

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>(
  (ref) => AuthRemoteDataSource(ref.watch(dioClientProvider)),
);
