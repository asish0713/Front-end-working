import 'package:sona_mobile/core/config/flavor_config.dart';
import 'package:sona_mobile/main.dart' as app;

void main() async {
  // Initialize Flavor for PROD first
  // This will load the production environment variables from the .env.prod file
  await FlavorConfig.init(Flavor.prod);

  // Call the init function from lib/main.dart
  await app.init();

  // Call the main function from lib/main.dart
  app.main();
}
