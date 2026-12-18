import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:soundwave_media_app/core/network/fake_backend.dart';
import 'package:soundwave_media_app/core/network/interceptors.dart';
import 'package:soundwave_media_app/core/storage/secure_storage_service.dart';

class DioClient {
  DioClient({
    required SecureStorageService secureStorageService,
    bool useFakeBackend = true,
  }) : _dio = Dio(
          BaseOptions(
            baseUrl: 'http://10.0.2.2:8000/v1',
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 15),
            sendTimeout: const Duration(seconds: 15),
            headers: const {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        ) {
    _dio.interceptors.add(AuthInterceptor(secureStorageService));
    if (useFakeBackend) {
      _dio.interceptors.add(FakeBackendInterceptor());
    }
  }

  final Dio _dio;

  Dio get dio => _dio;

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.get<T>(
      path,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }
}

final dioClientProvider = Provider<DioClient>((ref) {
  final secureStorage = ref.watch(secureStorageServiceProvider);
  return DioClient(
    secureStorageService: secureStorage,
    useFakeBackend: false,
  );
});
