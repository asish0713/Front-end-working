import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/local_storage/auth_local_storage.dart';
import 'package:sona_mobile/core/local_storage/shared_preferences_helper.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/core/platform/social_auth_service.dart';
import 'package:sona_mobile/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:sona_mobile/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:sona_mobile/features/auth/data/models/user_model.dart';
import 'package:sona_mobile/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:sona_mobile/features/auth/domain/services/auth_event_bus.dart';
import 'package:sona_mobile/features/auth/domain/usecases/delete_account_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/get_auth_status_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/login_linkedin_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/login_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/logout_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/personality_analysis_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/personality_get_behavioral_traits_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/personality_save_factors_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/refresh_token_usecase.dart';
import 'package:sona_mobile/features/auth/domain/usecases/update_user_profile_usecase.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:sona_mobile/features/profile/core/constants/profile_constants.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_cached_profile_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_profile_usecase.dart';

/// Initializes dependency injection for the Authentication feature.
/// 
/// This function sets up:
/// - Hive local storage boxes
/// - Data sources (local & remote)
/// - Repository (AuthRepository)
/// - Use cases related to authentication and personality analysis
/// - Blocs (AuthBloc, LoginBloc)
Future<void> initAuthInjection() async {
  await _registerHiveBoxes();
  _registerDataSources();
  _registerRepository();
  _registerUseCases();
  _registerBloc();
}

/// Registers Hive boxes used in authentication and profile storage.
/// 
/// - `UserModel` box for storing profile data.
/// - `int` box for tracking persona counts.
Future<void> _registerHiveBoxes() async {
  await BaseInjection.registerHiveBoxWithDefaults<UserModel>(
    boxName: ProfileConstants.profileBoxName,
    defaultData: () => <UserModel>[],
  );

  await BaseInjection.registerHiveBoxWithDefaults<int>(
    boxName: 'personas_count_box',
    defaultData: () => <int>[],
  );
}

/// Registers authentication data sources.
/// 
/// - [AuthRemoteDataSource]: Handles API calls for authentication.
/// - [AuthLocalDataSource]: Manages local Hive persistence.
void _registerDataSources() {
  BaseInjection.registerSingleton<AuthRemoteDataSource>(
    () =>
        AuthRemoteDataSourceImpl(apiClient: BaseInjection.get<BaseApiClient>()),
  );

  BaseInjection.registerSingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(
      profileBox: BaseInjection.get(),
      personasCountBox: BaseInjection.get(),
    ),
  );
}

/// Registers the authentication repository.
/// 
/// The repository coordinates between:
/// - [AuthRemoteDataSource] for network calls
/// - [AuthLocalDataSource] for cached storage
/// - [AuthLocalStorage] for token/session persistence
/// - [SharedPreferencesHelper] for lightweight flags/settings
/// - [NetworkInfo] for connectivity status
/// - [SocialAuthService] for social login providers
void _registerRepository() {
  BaseInjection.registerSingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: BaseInjection.get<AuthRemoteDataSource>(),
      localDataSource: BaseInjection.get<AuthLocalDataSource>(),
      localStorage: BaseInjection.get<AuthLocalStorage>(),
      sharedPreferencesHelper: BaseInjection.get<SharedPreferencesHelper>(),
      networkInfo: BaseInjection.get<NetworkInfo>(),
      socialAuthService: BaseInjection.get<SocialAuthService>(),
    ),
  );
}

/// Registers all authentication-related use cases.
/// 
/// These use cases encapsulate the application’s business logic, such as:
/// - Login (normal & LinkedIn)
/// - Logout and account deletion
/// - Token refresh
/// - Profile updates
/// - Personality analysis and behavioral trait management
void _registerUseCases() {
  BaseInjection.registerSingleton<LoginUseCase>(
    () => LoginUseCase(repository: BaseInjection.get<AuthRepository>()),
  );
  BaseInjection.registerSingleton<LoginLinkedInUseCase>(
    () => LoginLinkedInUseCase(repository: BaseInjection.get<AuthRepository>()),
  );
  BaseInjection.registerSingleton<GetAuthStatusUseCase>(
    () => GetAuthStatusUseCase(repository: BaseInjection.get<AuthRepository>()),
  );
  BaseInjection.registerSingleton<LogoutUseCase>(
    () => LogoutUseCase(repository: BaseInjection.get<AuthRepository>()),
  );
  BaseInjection.registerSingleton<DeleteAccountUseCase>(
    () => DeleteAccountUseCase(repository: BaseInjection.get<AuthRepository>()),
  );
  BaseInjection.registerSingleton<RefreshTokenUseCase>(
    () => RefreshTokenUseCase(repository: BaseInjection.get<AuthRepository>()),
  );
  BaseInjection.registerSingleton<UpdateUserProfileUsecase>(
    () => UpdateUserProfileUsecase(
      repository: BaseInjection.get<AuthRepository>(),
    ),
  );
  BaseInjection.registerSingleton<PersonalityAnalysisUsecase>(
    () => PersonalityAnalysisUsecase(
      repository: BaseInjection.get<AuthRepository>(),
    ),
  );
  BaseInjection.registerSingleton<PersonalitySaveFactorsUsecase>(
    () => PersonalitySaveFactorsUsecase(
      repository: BaseInjection.get<AuthRepository>(),
    ),
  );
  BaseInjection.registerSingleton<PersonalityGetBehavioralTraitsUsecase>(
    () => PersonalityGetBehavioralTraitsUsecase(
      repository: BaseInjection.get<AuthRepository>(),
    ),
  );
}

/// Registers authentication-related BLoCs and event bus.
/// 
/// - [AuthEventBus]: Handles cross-BLoC communication for auth events.
/// - [LoginBloc]: Manages login flow (email/password, LinkedIn).
/// - [AuthBloc]: Manages overall authentication lifecycle (status, logout,
///   account deletion, profile updates, personality analysis, etc.).
void _registerBloc() {
  BaseInjection.registerSingleton<AuthEventBus>(AuthEventBus.new);
  
  BaseInjection.registerFactory<LoginBloc>(
    () => LoginBloc(
      loginUseCase: BaseInjection.get<LoginUseCase>(),
      loginLinkedInUseCase: BaseInjection.get<LoginLinkedInUseCase>(),
    ),
  );

  BaseInjection.registerFactory<AuthBloc>(
    () => AuthBloc(
      getAuthStatusUseCase: BaseInjection.get<GetAuthStatusUseCase>(),
      logoutUseCase: BaseInjection.get<LogoutUseCase>(),
      deleteAccountUseCase: BaseInjection.get<DeleteAccountUseCase>(),
      updateUserProfileUsecase: BaseInjection.get<UpdateUserProfileUsecase>(),
      getProfileUseCase: BaseInjection.get<GetProfileUseCase>(),
      getCachedProfileUseCase: BaseInjection.get<GetCachedProfileUseCase>(),
      personalityAnalysisUsecase:
          BaseInjection.get<PersonalityAnalysisUsecase>(),
      personalitySaveFactorsUsecase:
          BaseInjection.get<PersonalitySaveFactorsUsecase>(),
      personalityGetBehavioralTraitsUsecase:
          BaseInjection.get<PersonalityGetBehavioralTraitsUsecase>(),
      authEventBus: BaseInjection.get<AuthEventBus>(),
    ),
  );
}
