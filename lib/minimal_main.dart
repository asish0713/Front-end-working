import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/features/onboarding/presentation/pages/test_assessment_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Skip all the complex initialization and go straight to the assessment
  runApp(const MinimalSonaApp());
}

class MinimalSonaApp extends StatelessWidget {
  const MinimalSonaApp({super.key});

  @override
  Widget build(BuildContext context) {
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
      ],
    );

    return MaterialApp.router(
      title: 'Sona Mobile - Assessment',
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.purple,
      ),
    );
  }
}