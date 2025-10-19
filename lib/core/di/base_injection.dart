import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';

/// This file defines the `BaseInjection` class, a utility for managing dependency injection using the `get_it` package.
/// It provides a simplified and centralized way to register and retrieve dependencies such as singletons and factories.
/// The class also includes helper methods for integrating with Hive, allowing for the registration of Hive boxes as dependencies.
///
/// A utility class for handling dependency injection throughout the application.
/// It simplifies the process of registering and retrieving dependencies using `GetIt`.
class BaseInjection {
  /// The singleton instance of `GetIt`, used for dependency management.
  static final GetIt instance = GetIt.instance;

  /// Registers a lazy singleton with the dependency injection container.
  /// The factory function will be called only when the dependency is first requested.
  ///
  /// - `factory`: A function that creates an instance of the dependency.
  static void registerSingleton<T extends Object>(T Function() factory) {
    instance.registerLazySingleton<T>(factory);
  }

  /// Registers a factory with the dependency injection container.
  /// A new instance of the dependency will be created each time it is requested.
  ///
  /// - `factory`: A function that creates an instance of the dependency.
  static void registerFactory<T extends Object>(T Function() factory) {
    instance.registerFactory<T>(factory);
  }

  /// A deprecated method for registering a dependency.
  /// It defaults to registering a lazy singleton for backward compatibility.
  /// Use `registerSingleton` or `registerFactory` instead.
  @Deprecated('Use registerSingleton or registerFactory instead')
  static void register<T extends Object>(T Function() factory) {
    instance.registerLazySingleton<T>(factory);
  }

  /// Retrieves a registered dependency from the container.
  ///
  /// Returns an instance of the requested dependency.
  static T get<T extends Object>() => instance<T>();

  /// Registers a Hive box as a lazy singleton in the dependency injection container.
  ///
  /// - `boxName`: The name of the Hive box to open and register.
  static Future<void> registerHiveBox<T extends Object>(String boxName) async {
    final box = await Hive.openBox<T>(boxName);
    instance.registerLazySingleton<Box<T>>(() => box);
  }

  /// Registers a Hive box and populates it with default data if it is empty.
  ///
  /// - `boxName`: The name of the Hive box to open.
  /// - `defaultData`: A function that returns the default data to populate the box with.
  static Future<void> registerHiveBoxWithDefaults<T extends Object>({
    required String boxName,
    required dynamic Function() defaultData,
  }) async {
    final box = await Hive.openBox<T>(boxName);
    if (box.isEmpty) {
      final data = defaultData();
      if (data is List<T>) {
        box.addAll(data);
      } else if (data is T) {
        box.add(data);
      }
    }
    instance.registerLazySingleton<Box<T>>(() => box);
  }
}
