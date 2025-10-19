import 'package:sona_mobile/core/config/flavor_config.dart';
import 'package:sona_mobile/main.dart' as app;

void main() async {
  // Initialize Flavor for STAGING first
  // This will load the staging environment variables from the .env.staging file
  await FlavorConfig.init(Flavor.staging);

  // Call the init function from lib/main.dart
  await app.init();

  // Call the main function from lib/main.dart
  app.main();
}
