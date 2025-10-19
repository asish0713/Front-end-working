import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/features/dashboard/core/constants/dashboard_constants.dart';
import 'package:sona_mobile/features/dashboard/data/datasources/dashboard_local_data_source.dart';
import 'package:sona_mobile/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:sona_mobile/features/dashboard/data/models/persona_model.dart';
import 'package:sona_mobile/features/dashboard/data/models/tone_model.dart';
import 'package:sona_mobile/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/cache_categories_use_case.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/delete_persona_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/delete_tone_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/fetch_tones_and_personas_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/get_cached_categories_use_case.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/get_cached_persona_categories_use_case.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/get_cached_personas_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/get_cached_tones_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/toggle_persona_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/toggle_tone_usecase.dart';
import 'package:sona_mobile/features/dashboard/presentation/bloc/dashboard_bloc.dart';

Future<void> initDashboardInjection() async {
  await _registerHiveBoxes();
  _registerDataSources();
  _registerRepository();
  _registerUseCases();
  _registerBloc();
}

Future<void> _registerHiveBoxes() async {
  await BaseInjection.registerHiveBoxWithDefaults<DashboardToneModel>(
    boxName: DashboardConstants.dashboardToneBoxName,
    defaultData: () => <DashboardToneModel>[],
  );

  await BaseInjection.registerHiveBoxWithDefaults<DashboardPersonaModel>(
    boxName: DashboardConstants.dashboardPersonaBoxName,
    defaultData: () => <DashboardPersonaModel>[],
  );

  await BaseInjection.registerHiveBoxWithDefaults<List<String>>(
    boxName: DashboardConstants.dashboardCategoriesBoxName,
    defaultData: () => <String>[],
  );
}

void _registerDataSources() {
  BaseInjection.registerSingleton<DashboardRemoteDataSource>(
    () => DashboardRemoteDataSourceImpl(
      apiClient: BaseInjection.get<BaseApiClient>(),
    ),
  );

  BaseInjection.registerSingleton<DashboardLocalDataSource>(
    () => DashboardLocalDataSourceImpl(
      toneBox: BaseInjection.get(),
      personaBox: BaseInjection.get(),
      categoriesBox: BaseInjection.get(),
    ),
  );
}

void _registerRepository() {
  BaseInjection.registerSingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(
      remoteDataSource: BaseInjection.get<DashboardRemoteDataSource>(),
      localDataSource: BaseInjection.get<DashboardLocalDataSource>(),
      networkInfo: BaseInjection.get<NetworkInfo>(),
    ),
  );
}

void _registerUseCases() {
  BaseInjection.registerSingleton<FetchTonesAndPersonasUseCase>(
    () => FetchTonesAndPersonasUseCase(
      repository: BaseInjection.get<DashboardRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetCachedTonesUseCase>(
    () => GetCachedTonesUseCase(
      repository: BaseInjection.get<DashboardRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetCachedPersonasUseCase>(
    () => GetCachedPersonasUseCase(
      repository: BaseInjection.get<DashboardRepository>(),
    ),
  );

  BaseInjection.registerSingleton<ToggleToneUseCase>(
    () => ToggleToneUseCase(BaseInjection.get<DashboardRepository>()),
  );

  BaseInjection.registerSingleton<TogglePersonaUseCase>(
    () => TogglePersonaUseCase(BaseInjection.get<DashboardRepository>()),
  );

  BaseInjection.registerSingleton<DeleteToneUseCase>(
    () =>
        DeleteToneUseCase(repository: BaseInjection.get<DashboardRepository>()),
  );

  BaseInjection.registerSingleton<DeletePersonaUseCase>(
    () => DeletePersonaUseCase(
      repository: BaseInjection.get<DashboardRepository>(),
    ),
  );

  BaseInjection.registerSingleton<CacheCategoriesUseCase>(
    () => CacheCategoriesUseCase(
      repository: BaseInjection.get<DashboardRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetCachedCategoriesUseCase>(
    () => GetCachedCategoriesUseCase(
      repository: BaseInjection.get<DashboardRepository>(),
    ),
  );

  BaseInjection.registerSingleton<GetCachedPersonaCategoriesUseCase>(
    () => GetCachedPersonaCategoriesUseCase(
      repository: BaseInjection.get<DashboardRepository>(),
    ),
  );
}

void _registerBloc() {
  BaseInjection.registerFactory<DashboardBloc>(
    () => DashboardBloc(
      fetchTonesAndPersonasUseCase:
          BaseInjection.get<FetchTonesAndPersonasUseCase>(),
      getCachedTonesUseCase: BaseInjection.get<GetCachedTonesUseCase>(),
      getCachedPersonasUseCase: BaseInjection.get<GetCachedPersonasUseCase>(),
      getCachedCategoriesUseCase:
          BaseInjection.get<GetCachedCategoriesUseCase>(),
      toggleToneUseCase: BaseInjection.get<ToggleToneUseCase>(),
      togglePersonaUseCase: BaseInjection.get<TogglePersonaUseCase>(),
      deleteToneUseCase: BaseInjection.get<DeleteToneUseCase>(),
      deletePersonaUseCase: BaseInjection.get<DeletePersonaUseCase>(),
    ),
  );
}

// Getters for easy access
class DashboardInjection {
  static DashboardBloc getDashboardBloc() => BaseInjection.get<DashboardBloc>();
  static DashboardRepository getDashboardRepository() =>
      BaseInjection.get<DashboardRepository>();
  static FetchTonesAndPersonasUseCase getFetchTonesAndPersonasUseCase() =>
      BaseInjection.get<FetchTonesAndPersonasUseCase>();
  static GetCachedTonesUseCase getGetCachedTonesUseCase() =>
      BaseInjection.get<GetCachedTonesUseCase>();
  static GetCachedPersonasUseCase getGetCachedPersonasUseCase() =>
      BaseInjection.get<GetCachedPersonasUseCase>();

  static ToggleToneUseCase getToggleToneUseCase() =>
      BaseInjection.get<ToggleToneUseCase>();

  static TogglePersonaUseCase getTogglePersonaUseCase() =>
      BaseInjection.get<TogglePersonaUseCase>();
}
