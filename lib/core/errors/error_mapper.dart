import 'package:dio/dio.dart';
import 'package:soundwave_media_app/core/errors/app_failure.dart';

AppFailure mapErrorToFailure(Object error) {
  if (error is AppFailure) {
    return error;
  }

  if (error is DioException) {
    final responseData = error.response?.data;
    final serverMessage = responseData is Map<String, dynamic>
        ? responseData['message'] as String?
        : null;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.connectionError:
        return AppFailure.network(
          message: serverMessage ??
              'Нет подключения к сети. Проверьте интернет и повторите попытку.',
        );
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 0;
        if (statusCode == 401 || statusCode == 403) {
          return AppFailure.unauthorized(
            message: serverMessage ?? 'Ошибка авторизации. Войдите снова.',
          );
        }
        if (statusCode == 400 || statusCode == 422) {
          return AppFailure.validation(
            message: serverMessage ?? 'Проверьте корректность введённых данных.',
          );
        }
        if (statusCode >= 500) {
          return AppFailure.server(
            message: serverMessage ?? 'Ошибка сервера. Попробуйте позже.',
          );
        }
        return AppFailure.unknown(
          message: serverMessage ?? 'Не удалось выполнить запрос.',
        );
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return AppFailure.unknown(
          message: serverMessage ?? 'Не удалось выполнить запрос. Попробуйте ещё раз.',
        );
    }
  }

  return const AppFailure.unknown(
    message: 'Произошла непредвиденная ошибка. Попробуйте ещё раз.',
  );
}
