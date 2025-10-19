import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sona_mobile/core/constants/constants.dart';

/// An enum for the different flavors of the app.
enum Flavor { dev, staging, prod }

/// A class that holds the configuration for the current flavor.
class FlavorConfig {
  /// Creates a new [FlavorConfig].
  factory FlavorConfig({
    required Flavor flavor,
    required String apiBaseUrl,
  }) {
    _instance = FlavorConfig._internal(flavor, apiBaseUrl);
    return _instance!;
  }

  FlavorConfig._internal(this.flavor, this.apiBaseUrl);

  /// The current flavor.
  final Flavor flavor;
  /// The base URL for the API.
  final String apiBaseUrl;

  static FlavorConfig? _instance;
  /// The singleton instance of [FlavorConfig].
  static FlavorConfig get instance {
    if (_instance == null) {
      throw StateError(
        'FlavorConfig has not been initialized. Call FlavorConfig.init() first.',
      );
    }
    return _instance!;
  }

  /// Initializes the [FlavorConfig].
  static Future<void> init(Flavor flavor) async {
    String envFileName;
    switch (flavor) {
      case Flavor.dev:
        envFileName = Assets.flavorDev;
      case Flavor.staging:
        envFileName = Assets.flavorStaging;
      case Flavor.prod:
        envFileName = Assets.flavorProd;
    }
    await dotenv.load(fileName: envFileName);

    FlavorConfig(
      flavor: flavor,
      apiBaseUrl: Endpoints.apiBaseUrl,
    );
  }
}