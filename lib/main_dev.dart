import 'package:flutter/material.dart';
import 'package:sona_mobile/core/config/flavor_config.dart';
import 'package:sona_mobile/main.dart' as app;

void main() async {
  // CRITICAL FIX: Ensure the Flutter engine is initialized FIRST.
  // This must happen before any asynchronous code runs, including FlavorConfig.
  WidgetsFlutterBinding.ensureInitialized(); 

  // Initialize Flavor for DEV. This is now safe because the engine is ready.
  // This loads environment variables from the .env.dev file.
  await FlavorConfig.init(Flavor.dev); 
  
  // Call the main entry point, which now runs all service initialization and runApp().
  app.main();
}
