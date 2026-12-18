import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_failure.freezed.dart';

@freezed
sealed class AppFailure with _$AppFailure implements Exception {
  const factory AppFailure.network({required String message}) = NetworkFailure;

  const factory AppFailure.unauthorized({required String message}) =
      UnauthorizedFailure;

  const factory AppFailure.server({required String message}) = ServerFailure;

  const factory AppFailure.validation({required String message}) =
      ValidationFailure;

  const factory AppFailure.unknown({required String message}) = UnknownFailure;
}
