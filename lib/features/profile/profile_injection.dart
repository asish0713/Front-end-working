import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_draft_repository.dart';
import 'package:sona_mobile/features/profile/data/datasources/about_remote_data_source.dart';
import 'package:sona_mobile/features/profile/data/datasources/app_review_remote_data_source.dart';
import 'package:sona_mobile/features/profile/data/datasources/deactivated_personas_remote_data_source.dart';
import 'package:sona_mobile/features/profile/data/datasources/deleted_personas_remote_data_source.dart';
import 'package:sona_mobile/features/profile/data/datasources/invite_remote_data_source.dart';
import 'package:sona_mobile/features/profile/data/datasources/support_remote_data_source.dart';
import 'package:sona_mobile/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_cached_incomplete_personas_count_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_cached_profile_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_deleted_personas_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_incomplete_personas_count_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/invite_contact_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/restore_persona_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_deactivated_personas_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_local_personas_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_legal_document_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/submit_app_review_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/toggle_persona_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_faqs_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_getting_started_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_invitee_list_usecase.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/about_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/deleted_personas_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/deactivated_personas_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/review_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/support_bloc.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/get_all_drafts_use_case.dart';

/// Dependency injection setup for Profile feature
/// Configures all dependencies including data sources, repositories, use cases, and blocs
/// Follows clean architecture dependency injection pattern
void initProfileInjection() {
  _registerDataSources();
  _registerRepository();
  _registerUseCases();
  _registerBloc();
}

void _registerDataSources() {
  BaseInjection.registerSingleton<DeletedPersonasRemoteDataSource>(
    () => DeletedPersonasRemoteDataSourceImpl(
      apiClient: BaseInjection.get<BaseApiClient>(),
    ),
  );

  BaseInjection.registerSingleton<DeactivatedPersonasRemoteDataSource>(
    () => DeactivatedPersonasRemoteDataSourceImpl(
      apiClient: BaseInjection.get<BaseApiClient>(),
    ),
  );

  BaseInjection.registerSingleton<AboutRemoteDataSource>(
    () => AboutRemoteDataSourceImpl(
      apiClient: BaseInjection.get<BaseApiClient>(),
    ),
  );

  BaseInjection.registerSingleton<AppReviewRemoteDataSource>(
    () => AppReviewRemoteDataSourceImpl(
      apiClient: BaseInjection.get<BaseApiClient>(),
    ),
  );

  BaseInjection.registerSingleton<SupportRemoteDataSource>(
    () => SupportRemoteDataSourceImpl(
      apiClient: BaseInjection.get<BaseApiClient>(),
    ),
  );

  BaseInjection.registerSingleton<InviteRemoteDataSource>(
    () => InviteRemoteDataSourceImpl(
      apiClient: BaseInjection.get<BaseApiClient>(),
    ),
  );
}

void _registerRepository() {
  BaseInjection.registerSingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      authRepository: BaseInjection.get<AuthRepository>(),
      personaDraftRepository: BaseInjection.get<PersonaDraftRepository>(),
      dashboardRepository: BaseInjection.get<DashboardRepository>(),
      deletedPersonasRemoteDataSource:
          BaseInjection.get<DeletedPersonasRemoteDataSource>(),
      deactivatedPersonasRemoteDataSource:
          BaseInjection.get<DeactivatedPersonasRemoteDataSource>(),
      aboutRemoteDataSource: BaseInjection.get<AboutRemoteDataSource>(),
      appReviewRemoteDataSource: BaseInjection.get<AppReviewRemoteDataSource>(),
      supportRemoteDataSource: BaseInjection.get<SupportRemoteDataSource>(),
      inviteRemoteDataSource: BaseInjection.get<InviteRemoteDataSource>(),
      networkInfo: BaseInjection.get<NetworkInfo>(),
    ),
  );
}

void _registerUseCases() {
  BaseInjection.registerSingleton<GetProfileUseCase>(
    () => GetProfileUseCase(BaseInjection.get<ProfileRepository>()),
  );

  BaseInjection.registerSingleton<GetCachedProfileUseCase>(
    () => GetCachedProfileUseCase(BaseInjection.get<ProfileRepository>()),
  );

  BaseInjection.registerSingleton<GetIncompletePersonasCountUseCase>(
    () => GetIncompletePersonasCountUseCase(
      BaseInjection.get<ProfileRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetCachedIncompletePersonasCountUseCase>(
    () => GetCachedIncompletePersonasCountUseCase(
      personaDraftRepository: BaseInjection.get<PersonaDraftRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetDeletedPersonasUseCase>(
    () => GetDeletedPersonasUseCase(
      repository: BaseInjection.get<ProfileRepository>(),
    ),
  );

  BaseInjection.registerSingleton<RestorePersonaUseCase>(
    () => RestorePersonaUseCase(
      repository: BaseInjection.get<ProfileRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetDeactivatedPersonasUseCase>(
    () => GetDeactivatedPersonasUseCase(
      repository: BaseInjection.get<ProfileRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetLocalPersonasUseCase>(
    () => GetLocalPersonasUseCase(
      repository: BaseInjection.get<ProfileRepository>(),
    ),
  );

  BaseInjection.registerSingleton<TogglePersonaUseCase>(
    () => TogglePersonaUseCase(
      repository: BaseInjection.get<ProfileRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetLegalDocumentUseCase>(
    () => GetLegalDocumentUseCase(
      repository: BaseInjection.get<ProfileRepository>(),
    ),
  );

  BaseInjection.registerSingleton<SubmitAppReviewUseCase>(
    () => SubmitAppReviewUseCase(
      repository: BaseInjection.get<ProfileRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetFaqsUseCase>(
    () => GetFaqsUseCase(
      repository: BaseInjection.get<ProfileRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetGettingStartedUseCase>(
    () => GetGettingStartedUseCase(
      repository: BaseInjection.get<ProfileRepository>(),
    ),
  );

  BaseInjection.registerSingleton<InviteContactUseCase>(
    () => InviteContactUseCase(
      BaseInjection.get<ProfileRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetInviteeListUseCase>(
    () => GetInviteeListUseCase(
      BaseInjection.get<ProfileRepository>(),
    ),
  );
}

void _registerBloc() {
  BaseInjection.registerFactory<ProfileBloc>(
    () => ProfileBloc(
      getProfileUseCase: BaseInjection.get<GetProfileUseCase>(),
      getCachedProfileUseCase: BaseInjection.get<GetCachedProfileUseCase>(),
      getIncompletePersonasCountUseCase:
          BaseInjection.get<GetIncompletePersonasCountUseCase>(),
      getCachedIncompletePersonasCountUseCase:
          BaseInjection.get<GetCachedIncompletePersonasCountUseCase>(),
      getAllDraftsUseCase: BaseInjection.get<GetAllDraftsUseCase>(),
      authBloc: BaseInjection.get<AuthBloc>(),
    ),
  );

  BaseInjection.registerFactory<DeletedPersonasBloc>(
    () => DeletedPersonasBloc(
      getDeletedPersonasUseCase: BaseInjection.get<GetDeletedPersonasUseCase>(),
      restorePersonaUseCase: BaseInjection.get<RestorePersonaUseCase>(),
    ),
  );

  BaseInjection.registerFactory<DeactivatedPersonasBloc>(
    () => DeactivatedPersonasBloc(
      getDeactivatedPersonasUseCase:
          BaseInjection.get<GetDeactivatedPersonasUseCase>(),
      togglePersonaUseCase: BaseInjection.get<TogglePersonaUseCase>(),
    ),
  );

  BaseInjection.registerFactory<AboutBloc>(
    () => AboutBloc(
      getLegalDocumentUseCase: BaseInjection.get<GetLegalDocumentUseCase>(),
    ),
  );

  BaseInjection.registerFactory<ReviewBloc>(
    () => ReviewBloc(
      submitAppReviewUseCase: BaseInjection.get<SubmitAppReviewUseCase>(),
    ),
  );

  BaseInjection.registerFactory<SupportBloc>(
    () => SupportBloc(
      getFaqsUseCase: BaseInjection.get<GetFaqsUseCase>(),
      getGettingStartedUseCase: BaseInjection.get<GetGettingStartedUseCase>(),
    ),
  );
}

class ProfileInjection {
  static T get<T extends Object>() => BaseInjection.get<T>();
}
