import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
// import 'package:hive_flutter/hive_flutter.dart'; // TEMPORARILY DISABLED
// import 'package:sona_mobile/core/di/service_locator.dart' as di; // TEMPORARILY DISABLED
import 'package:sona_mobile/core/config/flavor_config.dart';
import 'package:sona_mobile/features/onboarding/presentation/pages/test_assessment_page.dart';

// Temporarily skip all model imports that depend on Hive
// These were causing initialization issues

void main() async {
  // CRITICAL FIX: Ensure the Flutter engine is initialized FIRST.
  WidgetsFlutterBinding.ensureInitialized(); 

  // Force portrait only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  try {
    // Initialize Flavor for DEV - this should be safe
    await FlavorConfig.init(Flavor.dev); 
    
    // TEMPORARILY SKIP: Hive and DI initialization
    // These are causing the black screen
    // await Hive.initFlutter();
    // await di.init();
    
    print('✅ App initialization completed successfully');
  } catch (e, stackTrace) {
    // Catch and log any initialization errors
    print('❌ Initialization Error: $e');
    print('Stack trace: $stackTrace');
  }

  runApp(const HybridSonaApp());
}

class HybridSonaApp extends StatelessWidget {
  const HybridSonaApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Simple router configuration without complex BLoC dependencies
    final router = GoRouter(
      initialLocation: '/assessment',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const TestAssessmentPage(),
        ),
        GoRoute(
          path: '/assessment',
          builder: (context, state) => const TestAssessmentPage(),
        ),
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => const CompletionPage(),
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Sona Mobile - Dev',
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true).copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        appBarTheme: const AppBarTheme(
          foregroundColor: Colors.black,
        ),
      ),
      darkTheme: ThemeData.dark(useMaterial3: true),
    );
  }
}

// Simple completion page for when assessment is finished
class CompletionPage extends StatelessWidget {
  const CompletionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle,
              size: 100,
              color: Colors.white,
            ),
            SizedBox(height: 20),
            Text(
              'Assessment Complete!',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'You have successfully completed the 8-question assessment',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}