import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soundwave_media_app/core/errors/app_failure.dart';
import 'package:soundwave_media_app/core/errors/error_mapper.dart';
import 'package:soundwave_media_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:soundwave_media_app/features/auth/domain/models/user.dart';
import 'package:soundwave_media_app/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:soundwave_media_app/features/releases/presentation/controllers/releases_controller.dart';

part 'auth_controller.freezed.dart';

enum AuthStatus {
  initializing,
  authenticated,
  unauthenticated,
}

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthStatus.initializing) AuthStatus status,
    User? user,
    String? lastEmail,
    @Default(false) bool isSubmitting,
    AppFailure? failure,
  }) = _AuthState;
}

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    final repository = ref.watch(authRepositoryProvider);
    final lastEmail = repository.getLastEmail();

    Future<void>.microtask(_restoreSession);

    return AuthState(
      status: AuthStatus.initializing,
      lastEmail: lastEmail,
    );
  }

  Future<void> _restoreSession() async {
    final repository = ref.read(authRepositoryProvider);
    try {
      final user = await repository.restoreSession();
      if (!ref.mounted) return;
      if (user != null) {
        state = state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          lastEmail: user.email.isNotEmpty ? user.email : state.lastEmail,
          failure: null,
        );
      } else {
        state = state.copyWith(
          status: AuthStatus.unauthenticated,
          user: null,
          lastEmail: repository.getLastEmail(),
          failure: null,
        );
      }
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        user: null,
        lastEmail: repository.getLastEmail(),
      );
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    if (state.isSubmitting) return;

    state = state.copyWith(
      isSubmitting: true,
      failure: null,
    );

    final repository = ref.read(authRepositoryProvider);
    try {
      final session = await repository.login(
        email: email,
        password: password,
      );
      if (!ref.mounted) return;
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: session.user,
        lastEmail: session.user.email,
        isSubmitting: false,
        failure: null,
      );
    } on AppFailure catch (failure) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isSubmitting: false,
        failure: failure,
      );
    } catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isSubmitting: false,
        failure: mapErrorToFailure(error),
      );
    }
  }

  Future<void> logout() async {
    final repository = ref.read(authRepositoryProvider);
    await repository.logout();
    if (!ref.mounted) return;

    state = AuthState(
      status: AuthStatus.unauthenticated,
      user: null,
      lastEmail: repository.getLastEmail(),
      isSubmitting: false,
      failure: null,
    );

    ref.read(releaseStatusFilterProvider.notifier).select(null);
  }

  void clearError() {
    if (state.failure != null) {
      state = state.copyWith(failure: null);
    }
  }
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);
