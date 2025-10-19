import 'package:hive/hive.dart';
import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/constants/hive_type_ids.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/features/dashboard/data/datasources/dashboard_local_data_source.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/get_cached_persona_categories_use_case.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/get_cached_personas_usecase.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_builder_constants.dart';
import 'package:sona_mobile/features/persona_builder/data/datasources/persona_builder_remote_data_source.dart';
import 'package:sona_mobile/features/persona_builder/data/datasources/persona_draft_local_data_source.dart';
import 'package:sona_mobile/features/persona_builder/data/models/persona_draft_model.dart';
import 'package:sona_mobile/features/persona_builder/data/repositories/persona_builder_repository_impl.dart';
import 'package:sona_mobile/features/persona_builder/data/repositories/persona_draft_repository_impl.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_builder_repository.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_draft_repository.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/create_persona_usecase.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/delete_all_drafts_use_case.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/delete_draft_use_case.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/get_all_drafts_use_case.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/get_draft_by_id_use_case.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/get_default_traits_usecase.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/get_persona_category_usecase.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/save_draft_use_case.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_bloc.dart';

Future<void> initPersonaBuilderInjection() async {
  await _registerHiveBoxes();
  _registerDataSource();
  _registerRepository();
  _registerUseCases();
  _registerBloc();
}

Future<void> _registerHiveBoxes() async {
  // Register Hive adapters
  if (!Hive.isAdapterRegistered(HiveTypeIds.personaDraft)) {
    Hive.registerAdapter(PersonaDraftModelAdapter());
  }
  if (!Hive.isAdapterRegistered(HiveTypeIds.traitDraft)) {
    Hive.registerAdapter(TraitDraftModelAdapter());
  }

  // Open Hive boxes
  await Hive.openBox<PersonaDraftModel>(
    PersonaBuilderConstants.personaDraftsBoxName,
  );
}

void _registerDataSource() {
  BaseInjection.registerSingleton<PersonaBuilderRemoteDataSource>(
    () => PersonaBuilderRemoteDataSourceImpl(
      apiClient: BaseInjection.get<BaseApiClient>(),
    ),
  );

  BaseInjection.registerSingleton<PersonaDraftLocalDataSource>(
    PersonaDraftLocalDataSourceImpl.new,
  );
}

void _registerRepository() {
  BaseInjection.registerSingleton<PersonaBuilderRepository>(
    () => PersonaBuilderRepositoryImpl(
      getCachedPersonaCategoriesUseCase:
          BaseInjection.get<GetCachedPersonaCategoriesUseCase>(),
      getCachedPersonasUseCase: BaseInjection.get<GetCachedPersonasUseCase>(),
      dashboardLocalDataSource: BaseInjection.get<DashboardLocalDataSource>(),
      remoteDataSource: BaseInjection.get<PersonaBuilderRemoteDataSource>(),
      networkInfo: BaseInjection.get<NetworkInfo>(),
    ),
  );

  BaseInjection.registerSingleton<PersonaDraftRepository>(
    () => PersonaDraftRepositoryImpl(
      localDataSource: BaseInjection.get<PersonaDraftLocalDataSource>(),
      networkInfo: BaseInjection.get<NetworkInfo>(),
    ),
  );
}

void _registerUseCases() {
  BaseInjection.registerSingleton<CreatePersonaUseCase>(
    () => CreatePersonaUseCase(
      repository: BaseInjection.get<PersonaBuilderRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetPersonaCategoryUseCase>(
    () => GetPersonaCategoryUseCase(
      repository: BaseInjection.get<PersonaBuilderRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetDefaultTraitsUseCase>(
    () => GetDefaultTraitsUseCase(
      repository: BaseInjection.get<PersonaBuilderRepository>(),
    ),
  );

  // Draft use cases
  BaseInjection.registerSingleton<SaveDraftUseCase>(
    () => SaveDraftUseCase(BaseInjection.get<PersonaDraftRepository>()),
  );

  BaseInjection.registerSingleton<GetAllDraftsUseCase>(
    () => GetAllDraftsUseCase(BaseInjection.get<PersonaDraftRepository>()),
  );

  BaseInjection.registerSingleton<DeleteDraftUseCase>(
    () => DeleteDraftUseCase(BaseInjection.get<PersonaDraftRepository>()),
  );

  BaseInjection.registerSingleton<DeleteAllDraftsUseCase>(
    () => DeleteAllDraftsUseCase(BaseInjection.get<PersonaDraftRepository>()),
  );

  BaseInjection.registerSingleton<GetDraftByIdUseCase>(
    () => GetDraftByIdUseCase(BaseInjection.get<PersonaDraftRepository>()),
  );
}

void _registerBloc() {
  BaseInjection.registerFactory<PersonaBuilderBloc>(
    () => PersonaBuilderBloc(
      createPersonaUseCase: BaseInjection.get<CreatePersonaUseCase>(),
      getPersonaCategoryUseCase: BaseInjection.get<GetPersonaCategoryUseCase>(),
      getDefaultTraitsUseCase: BaseInjection.get<GetDefaultTraitsUseCase>(),
      deleteDraftUseCase: BaseInjection.get<DeleteDraftUseCase>(),
      getDraftByIdUseCase: BaseInjection.get<GetDraftByIdUseCase>(),
    ),
  );
}

// Getters for easy access
class PersonaBuilderInjection {
  static PersonaBuilderBloc getPersonaBuilderBloc() =>
      BaseInjection.get<PersonaBuilderBloc>();

  static PersonaBuilderRepository getPersonaBuilderRepository() =>
      BaseInjection.get<PersonaBuilderRepository>();

  static CreatePersonaUseCase getCreatePersonaUseCase() =>
      BaseInjection.get<CreatePersonaUseCase>();

  static GetPersonaCategoryUseCase getGetPersonaCategoryUseCase() =>
      BaseInjection.get<GetPersonaCategoryUseCase>();
}
