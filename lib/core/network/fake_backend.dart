import 'dart:math';

import 'package:dio/dio.dart';

class FakeBackendInterceptor extends Interceptor {
  FakeBackendInterceptor({Random? random}) : _random = random ?? Random();

  final Random _random;

  Future<void> _simulateLatency() async {
    final delayMs = 600 + _random.nextInt(301);
    await Future<void>.delayed(Duration(milliseconds: delayMs));
  }

  bool _hasValidBearerToken(RequestOptions options) {
    final authHeader = options.headers['Authorization'];
    if (authHeader is! String) return false;
    return authHeader.startsWith('Bearer ') && authHeader.length > 7;
  }

  DioException _buildError({
    required RequestOptions options,
    required int statusCode,
    required String message,
  }) {
    return DioException(
      requestOptions: options,
      response: Response<Map<String, dynamic>>(
        requestOptions: options,
        statusCode: statusCode,
        data: {'message': message},
      ),
      type: DioExceptionType.badResponse,
      message: message,
    );
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await _simulateLatency();

    final method = options.method.toUpperCase();
    final path = options.path;

    if (method == 'POST' && path == '/auth/login') {
      final data = options.data is Map<String, dynamic>
          ? options.data as Map<String, dynamic>
          : <String, dynamic>{};
      final email = (data['email'] as String? ?? '').trim().toLowerCase();
      final password = (data['password'] as String? ?? '');

      if (email == 'error@soundwave.media') {
        handler.reject(
          _buildError(
            options: options,
            statusCode: 500,
            message: 'Внутренняя ошибка сервера. Попробуйте позже.',
          ),
        );
        return;
      }

      if (email == 'artist@soundwave.media' && password == '123456') {
        handler.resolve(
          Response<Map<String, dynamic>>(
            requestOptions: options,
            statusCode: 200,
            data: {
              'token': 'sw_demo_token_9f8a7b6c5d4e3f2a1b0c',
              'user': {
                'id': 'usr_artist_01',
                'name': 'Алексей Волков',
                'artistName': 'VOLKOV',
                'email': 'artist@soundwave.media',
              },
            },
          ),
        );
        return;
      }

      handler.reject(
        _buildError(
          options: options,
          statusCode: 401,
          message: 'Неверный email или пароль',
        ),
      );
      return;
    }

    if (method == 'POST' && path == '/auth/logout') {
      handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: {'status': 'ok'},
        ),
      );
      return;
    }

    if (method == 'GET' && path == '/dashboard') {
      if (!_hasValidBearerToken(options)) {
        handler.reject(
          _buildError(
            options: options,
            statusCode: 401,
            message: 'Сессия истекла. Пожалуйста, войдите снова.',
          ),
        );
        return;
      }

      handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: {
            'userName': 'Алексей Волков',
            'releasesCount': 7,
            'totalStreams': 1482950,
            'balance': 2438.75,
            'currency': 'USD',
            'updates': [
              {
                'id': 'upd_01',
                'type': 'approved',
                'title': 'Релиз прошёл модерацию',
                'description':
                    'Сингл «Ночной горизонт» одобрен и доставлен на Spotify, Apple Music и Яндекс Музыку.',
                'createdAt': '2026-12-16T14:20:00Z',
              },
              {
                'id': 'upd_02',
                'type': 'royalty',
                'title': 'Начислены роялти за ноябрь',
                'description':
                    'На баланс поступило \$412,30 по отчётам стриминговых площадок.',
                'createdAt': '2026-12-14T09:15:00Z',
              },
              {
                'id': 'upd_03',
                'type': 'rejected',
                'title': 'Обложка требует доработки',
                'description':
                    'Релиз «Эхо мегаполиса» отклонён: на обложке обнаружен посторонний логотип.',
                'createdAt': '2026-12-11T17:45:00Z',
              },
              {
                'id': 'upd_04',
                'type': 'milestone',
                'title': 'Новый рубеж прослушиваний',
                'description':
                    'Альбом «Северный ветер» преодолел отметку в 500 000 прослушиваний.',
                'createdAt': '2026-12-08T12:00:00Z',
              },
              {
                'id': 'upd_05',
                'type': 'moderation',
                'title': 'Релиз отправлен на проверку',
                'description':
                    'EP «Зимние огни» принят в очередь модерации. Среднее время проверки — до 48 часов.',
                'createdAt': '2026-12-05T19:30:00Z',
              },
            ],
          },
        ),
      );
      return;
    }

    if (method == 'GET' && path == '/releases') {
      if (!_hasValidBearerToken(options)) {
        handler.reject(
          _buildError(
            options: options,
            statusCode: 401,
            message: 'Сессия истекла. Пожалуйста, войдите снова.',
          ),
        );
        return;
      }

      handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: {
            'items': [
              {
                'id': 'rel_01',
                'title': 'Ночной горизонт',
                'artistName': 'VOLKOV',
                'coverUrl': 'https://picsum.photos/seed/soundwave_horizon/300/300',
                'releaseDate': '2026-12-15T00:00:00Z',
                'status': 'published',
              },
              {
                'id': 'rel_02',
                'title': 'Зимние огни (EP)',
                'artistName': 'VOLKOV & Mira',
                'coverUrl': 'https://picsum.photos/seed/soundwave_winter/300/300',
                'releaseDate': '2026-12-24T00:00:00Z',
                'status': 'moderation',
              },
              {
                'id': 'rel_03',
                'title': 'Эхо мегаполиса',
                'artistName': 'VOLKOV',
                'coverUrl': 'https://picsum.photos/seed/soundwave_metro/300/300',
                'releaseDate': '2026-12-10T00:00:00Z',
                'status': 'rejected',
              },
              {
                'id': 'rel_04',
                'title': 'Северный ветер',
                'artistName': 'VOLKOV',
                'coverUrl': 'https://picsum.photos/seed/soundwave_north/300/300',
                'releaseDate': '2026-10-18T00:00:00Z',
                'status': 'published',
              },
              {
                'id': 'rel_05',
                'title': 'Неоновый пульс',
                'artistName': 'VOLKOV feat. Kora',
                'coverUrl': 'https://picsum.photos/seed/soundwave_neon/300/300',
                'releaseDate': '2027-01-09T00:00:00Z',
                'status': 'moderation',
              },
              {
                'id': 'rel_06',
                'title': 'Тишина перед рассветом',
                'artistName': 'VOLKOV',
                'coverUrl': 'https://picsum.photos/seed/soundwave_dawn/300/300',
                'releaseDate': '2026-08-22T00:00:00Z',
                'status': 'published',
              },
              {
                'id': 'rel_07',
                'title': 'Аналоговые сны (Remix)',
                'artistName': 'VOLKOV x Nord',
                'coverUrl': 'https://picsum.photos/seed/soundwave_analog/300/300',
                'releaseDate': '2026-11-03T00:00:00Z',
                'status': 'rejected',
              },
            ],
          },
        ),
      );
      return;
    }

    handler.reject(
      _buildError(
        options: options,
        statusCode: 404,
        message: 'Запрашиваемый ресурс не найден.',
      ),
    );
  }
}
