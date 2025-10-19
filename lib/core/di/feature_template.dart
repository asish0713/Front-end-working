import 'package:hive/hive.dart';
import 'package:sona_mobile/core/di/base_injection.dart';

/// This file serves as a template for setting up dependency injection for a new feature module.
/// It provides a standardized structure for registering data sources, repositories, use cases, and BLoCs.
/// The template is designed to be copied and adapted for each new feature, ensuring consistency across the application.

// ===========================
// TEMPLATE for new feature injection
// ===========================
// How to use:
// 1. Copy this file to: lib/features/your_feature/your_feature_injection.dart
// 2. Replace all placeholder types (YourModel, YourBloc, etc.) with actual types
// 3. Add necessary imports for your real classes
// 4. Call `await initYourFeatureInjection();` inside your main service locator
// 5. Use `YourFeatureInjection.getYourBloc()` or other getters to retrieve dependencies
//
// NOTE: All placeholders below are stubbed so this template can compile without error.
//       Remove them once you replace with real implementations.

// -------- PLACEHOLDER STUBS --------
// These are dummy classes to make the template compilable.
// Replace them with your actual feature-specific classes.
class YourModel {}

class YourRemoteDataSource {}

class YourRemoteDataSourceImpl extends YourRemoteDataSource {
  YourRemoteDataSourceImpl({required DioClient dioClient});
}

class YourLocalDataSource {}

class YourLocalDataSourceImpl extends YourLocalDataSource {
  YourLocalDataSourceImpl({required dynamic yourBox});
}

class YourRepository {}

class YourRepositoryImpl extends YourRepository {
  YourRepositoryImpl({
    required YourRemoteDataSource remoteDataSource,
    required YourLocalDataSource localDataSource,
    required NetworkInfo networkInfo,
  });
}

class YourBloc {
  YourBloc({
    required GetYourDataUseCase getYourDataUseCase,
    required SaveYourDataUseCase saveYourDataUseCase,
    required DeleteYourDataUseCase deleteYourDataUseCase,
  });
}

class GetYourDataUseCase {
  GetYourDataUseCase({required YourRepository repository});
}

class SaveYourDataUseCase {
  SaveYourDataUseCase({required YourRepository repository});
}

class DeleteYourDataUseCase {
  DeleteYourDataUseCase({required YourRepository repository});
}

// Dummy classes for core dependencies that should be registered elsewhere.
class DioClient {}

class NetworkInfo {}

// -------- ACTUAL TEMPLATE CODE --------

/// Initializes the dependency injection setup for your feature.
/// This function should be called from the main service locator.
Future<void> initYourFeatureInjection() async {
  await _registerHiveBoxes();
  _registerDataSources();
  _registerRepository();
  _registerUseCases();
  _registerBloc();
}

/// Registers the Hive boxes required for your feature.
Future<void> _registerHiveBoxes() async {
  await BaseInjection.registerHiveBoxWithDefaults<YourModel>(
    boxName: 'your_feature_box',
    defaultData: () => <YourModel>[],
  );
}

/// Registers the data sources for your feature.
void _registerDataSources() {
  BaseInjection.register<YourRemoteDataSource>(
    () => YourRemoteDataSourceImpl(
      dioClient: BaseInjection.get<DioClient>(),
    ),
  );

  BaseInjection.register<YourLocalDataSource>(
    () => YourLocalDataSourceImpl(
      yourBox: BaseInjection.get<Box<YourModel>>(),
    ),
  );
}

/// Registers the repository for your feature.
void _registerRepository() {
  BaseInjection.register<YourRepository>(
    () => YourRepositoryImpl(
      remoteDataSource: BaseInjection.get<YourRemoteDataSource>(),
      localDataSource: BaseInjection.get<YourLocalDataSource>(),
      networkInfo: BaseInjection.get<NetworkInfo>(),
    ),
  );
}

/// Registers the use cases for your feature.
void _registerUseCases() {
  BaseInjection.register<GetYourDataUseCase>(
    () => GetYourDataUseCase(repository: BaseInjection.get<YourRepository>()),
  );

  BaseInjection.register<SaveYourDataUseCase>(
    () => SaveYourDataUseCase(repository: BaseInjection.get<YourRepository>()),
  );

  BaseInjection.register<DeleteYourDataUseCase>(
    () =>
        DeleteYourDataUseCase(repository: BaseInjection.get<YourRepository>()),
  );
}

/// Registers the BLoC for your feature.
void _registerBloc() {
  BaseInjection.register<YourBloc>(
    () => YourBloc(
      getYourDataUseCase: BaseInjection.get<GetYourDataUseCase>(),
      saveYourDataUseCase: BaseInjection.get<SaveYourDataUseCase>(),
      deleteYourDataUseCase: BaseInjection.get<DeleteYourDataUseCase>(),
    ),
  );
}

// -------- GETTERS for easy access --------

/// A class that provides static methods to easily retrieve your feature's dependencies.
class YourFeatureInjection {
  /// Retrieves the BLoC for your feature.
  static YourBloc getYourBloc() => BaseInjection.get<YourBloc>();

  /// Retrieves the repository for your feature.
  static YourRepository getYourRepository() =>
      BaseInjection.get<YourRepository>();

  /// Retrieves the use case for getting data.
  static GetYourDataUseCase getGetYourDataUseCase() =>
      BaseInjection.get<GetYourDataUseCase>();

  /// Retrieves the use case for saving data.
  static SaveYourDataUseCase getSaveYourDataUseCase() =>
      BaseInjection.get<SaveYourDataUseCase>();

  /// Retrieves the use case for deleting data.
  static DeleteYourDataUseCase getDeleteYourDataUseCase() =>
      BaseInjection.get<DeleteYourDataUseCase>();
}
