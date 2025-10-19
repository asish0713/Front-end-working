import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:sona_mobile/features/auth/domain/usecases/login_linkedin_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/login_usecase.dart';

part 'login_event.dart';
part 'login_state.dart';

/// [LoginBloc] handles all login events for different authentication providers
/// (Email/Password, Google, Apple, LinkedIn).
/// 
/// It consumes [LoginUseCase] and [LoginLinkedInUseCase] to execute the 
/// corresponding login flows and emits [LoginState] updates to the UI.
class LoginBloc extends BaseBloc<LoginEvent, LoginState> {
  /// Creates a [LoginBloc] instance.
  ///
  /// Requires both [LoginUseCase] (for email, Google, Apple) and
  /// [LoginLinkedInUseCase] (for LinkedIn login).
  LoginBloc({
    required LoginUseCase loginUseCase,
    required LoginLinkedInUseCase loginLinkedInUseCase,
  }) : _loginUseCase = loginUseCase,
       _loginLinkedInUseCase = loginLinkedInUseCase,
       super(LoginInitial()) {
    // Register event handlers for different login flows.
    on<LoginWithEmailSubmitted>(_onLoginWithEmailSubmitted);
    on<LoginWithGoogleSubmitted>(_onLoginWithGoogleSubmitted);
    on<LoginWithAppleSubmitted>(_onLoginWithAppleSubmitted);
    on<LoginWithLinkedInSubmitted>(_onLoginWithLinkedInSubmitted);
  }

  /// Use case for email/Google/Apple login.
  final LoginUseCase _loginUseCase;

  /// Use case for LinkedIn login.
  final LoginLinkedInUseCase _loginLinkedInUseCase;

  /// Handles [LoginWithEmailSubmitted].
  ///
  /// Emits:
  /// - [LoginLoading] when starting.
  /// - [LoginSuccess] if login succeeds.
  /// - [LoginFailure] if login fails.
  Future<void> _onLoginWithEmailSubmitted(
    LoginWithEmailSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    emit(const LoginLoading(type: LoginType.email));

    final result = await _loginUseCase(
      LoginParams(
        type: LoginType.email,
        email: event.email,
        password: event.password,
      ),
    );

    result.fold(
      (failure) => emit(LoginFailure(error: failure.message)),
      (_) => emit(LoginSuccess()),
    );
  }

  /// Handles [LoginWithGoogleSubmitted].
  ///
  /// Delegates to [_loginWithSocial] with [LoginType.google].
  Future<void> _onLoginWithGoogleSubmitted(
    LoginWithGoogleSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    await _loginWithSocial(type: LoginType.google, emit: emit);
  }

  /// Handles [LoginWithAppleSubmitted].
  ///
  /// Delegates to [_loginWithSocial] with [LoginType.apple].
  Future<void> _onLoginWithAppleSubmitted(
    LoginWithAppleSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    await _loginWithSocial(type: LoginType.apple, emit: emit);
  }

  /// Handles [LoginWithLinkedInSubmitted].
  ///
  /// Emits:
  /// - [LoginLoading] when starting.
  /// - [LoginSuccess] if login succeeds.
  /// - [LoginFailure] if login fails.
  Future<void> _onLoginWithLinkedInSubmitted(
    LoginWithLinkedInSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    emit(const LoginLoading(type: LoginType.linkedin));

    final result = await _loginLinkedInUseCase(
      LoginLinkedInParams(token: event.token),
    );

    result.fold(
      (failure) => emit(LoginFailure(error: failure.message)),
      (_) => emit(LoginSuccess()),
    );
  }

  /// Generic method to handle social login (Google, Apple).
  ///
  /// Emits:
  /// - [LoginLoading] when starting.
  /// - [LoginSuccess] if login succeeds.
  /// - [LoginFailure] if login fails.
  Future<void> _loginWithSocial({
    required LoginType type,
    required Emitter<LoginState> emit,
  }) async {
    emit(LoginLoading(type: type));

    final result = await _loginUseCase(LoginParams(type: type));

    result.fold(
      (failure) => emit(LoginFailure(error: failure.message)),
      (_) => emit(LoginSuccess()),
    );
  }
}
