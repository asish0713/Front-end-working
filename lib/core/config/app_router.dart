import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/mocks.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:sona_mobile/features/auth/presentation/pages/login_page.dart';
import 'package:sona_mobile/features/auth/presentation/pages/splash_page.dart';
import 'package:sona_mobile/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:sona_mobile/features/chat/presentation/pages/chat_message_page.dart';
import 'package:sona_mobile/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:sona_mobile/features/dashboard/presentation/pages/dashboard_page.dart';

import 'package:sona_mobile/features/auth/presentation/pages/email_login_page.dart';
import 'package:sona_mobile/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:sona_mobile/features/onboarding/presentation/pages/assessment_onboarding_page.dart';
import 'package:sona_mobile/features/onboarding/presentation/pages/assessment_results_page.dart';
import 'package:sona_mobile/features/onboarding/presentation/pages/persona_details_page.dart';
import 'package:sona_mobile/features/payment/presentation/pages/trial_payment_page.dart';
import 'package:sona_mobile/features/persona_builder/presentation/pages/persona_builder_page.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/pages/about_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/connected_contacts_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/deactivated_personas_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/deleted_personas_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/incomplete_personas_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/legal_document_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/overview_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/personality_traits_chart_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/profile_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/qr_code_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/qr_contact_builder_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/referral_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/sona_contact_page.dart';

/// A class that holds the routes for the app.
class AppRoutes {
  /// The splash screen route.
  static const String splash = '/splash';
  /// The login screen route.
  static const String login = '/login';
  /// The email login screen route.
  static const String emailLogin = '/email-login';
  /// The trial screen route.
  static const String trial = '/trial';
  /// The subscription screen route.
  static const String subscribe = '/subscribe';
  /// The onboarding screen route.
  static const String onboarding = '/onboarding';
  /// Assessment onboarding route.
  static const String assessmentOnboarding = '/assessment';
  /// Assessment results route.
  static const String assessmentResults = '/assessment-results';
  /// Persona details route.
  static const String personaDetails = '/persona-details/:type';
  
  /// Helper method to generate persona details route with type
  static String personaDetailsPath(PersonaType type) {
    final typeString = type.toString().split('.').last;
    return '/persona-details/$typeString';
  }
  /// Plans route.
  static const String plans = '/plans';
  /// Completion route.
  static const String completion = '/completion';
  /// The home screen route.
  static const String home = '/home';
  /// The dashboard screen route.
  static const String dashboard = '/dashboard';

  /// The persona builder screen route.
  static const String personaBuilder = '/persona-builder';
  /// The persona builder category screen route.
  static const String personaBuilderCategory = '/persona-builder-category';
  /// The profile settings screen route.
  static const String profileSettings = '/profile-settings';
  /// The profile screen route.
  static const String profile = '/profile';
  /// The incomplete personas screen route.
  static const String incompletePersonas = '/incomplete-personas';
  /// The personality traits screen route.
  static const String personalityTraits = '/personality-traits';
  /// The deleted personas screen route.
  static const String deletedPersonas = '/deleted-personas';
  /// The deactivated personas screen route.
  static const String deactivatedPersonas = '/deactivated-personas';
  /// The about screen route.
  static const String about = '/about';
  /// The legal document screen route.
  static const String legalDocument = '/legal-document';
  /// The QR code screen route.
  static const String qrCode = '/qr-code';
  /// The contact screen route.
  static const String contact = '/contact';
  /// The QR scanner screen route.
  static const String qrScanner = '/qr-scanner';
  /// The referral screen route.
  static const String referral = '/referral';

  /// The QR contact builder screen route.
  static const String qrContactBuilder = '/qr-contact-builder';
  /// The QR contact builder category screen route.
  static const String qrContactBuilderCategory = '/qr-contact-builder-category';
  /// The connected contacts screen route.
  static const String connectedContacts = '/connected-contacts';
}

/// A helper class to convert a [Stream] into a [Listenable] for GoRouter's
/// refreshListenable.
class GoRouterRefreshStream extends ChangeNotifier {
  /// Creates a new [GoRouterRefreshStream].
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    stream.asBroadcastStream().listen((_) => notifyListeners());
  }
}

/// A class that holds the router for the app.
class AppRouter {
  static GoRouter? _router;

  /// The router for the app.
  static GoRouter get router => _router!;

  /// Creates the router for the app.
  static void createRouter(AuthBloc authBloc) {
    _router ??= GoRouter(
      initialLocation: AppRoutes.login, // TEMPORARY: Go directly to login page for UI testing
      // This is the key change: the router now rebuilds its navigation stack
      // whenever the AuthBloc emits a new state.
      refreshListenable: GoRouterRefreshStream(authBloc.stream),
      routes: [
        // Root route that handles navigation based on auth/onboarding status
        GoRoute(
          path: '/',
          redirect: (context, state) {
            // TEMPORARY BYPASS FOR LOGIN UI TESTING: Go directly to login page
            // This allows testing login UI without requiring backend connection
            return AppRoutes.login;
            
            /* Original auth logic - enable when backend is available
            final authState = authBloc.state;
            
            // If auth status is unknown, go to splash
            if (authState.isUnknown) {
              return AppRoutes.splash;
            }
            
            // If unauthenticated, go to login
            if (authState.isUnauth) {
              return AppRoutes.login;
            }
            
            // If authenticated, check assessment completion first
            if (authState.isAuth) {
              // If user hasn't completed assessment, go to assessment onboarding
              if (!authState.hasCompletedAssessment) {
                return AppRoutes.assessmentOnboarding;
              }
              
              // If assessment completed but still has general onboarding, go to onboarding
              if (authState.isOnboarding) {
                return AppRoutes.onboarding;
              }
              
              // Everything completed - go to home
              return AppRoutes.home;
            }
            
            // Fallback to splash
            return AppRoutes.splash;
            */
          },
        ),
        GoRoute(
          path: AppRoutes.splash,
          builder: (context, state) => const SplashPage(),
        ),
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => BlocProvider(
            create: (context) => BaseInjection.get<LoginBloc>(),
            child: const LoginPage(),
          ),
        ),
        GoRoute(
          path: AppRoutes.emailLogin,
          builder: (context, state) => BlocProvider(
            create: (context) => BaseInjection.get<LoginBloc>(),
            child: const EmailLoginPage(),
          ),
        ),
        ShellRoute(
          builder: (context, state, child) {
            return child;
          },
          routes: [
            GoRoute(
              path: AppRoutes.trial,
              builder: (context, state) => const TrialPaymentPage(),
            ),
            GoRoute(
              path: AppRoutes.subscribe,
              builder: (context, state) => const TrialPaymentPage(),
            ),
            GoRoute(
              path: AppRoutes.onboarding,
              builder: (context, state) => const OnboardingPage(),
            ),
            GoRoute(
              path: AppRoutes.assessmentOnboarding,
              builder: (context, state) => const AssessmentOnboardingPage(),
            ),
            GoRoute(
              path: AppRoutes.assessmentResults,
              builder: (context, state) {
                // Extract query parameters for persona type
                final type = state.uri.queryParameters['type'] ?? 'work';
                final personaType = PersonaType.values.firstWhere(
                  (e) => e.toString().split('.').last == type,
                  orElse: () => PersonaType.work,
                );
                
                return AssessmentResultsPage(
                  userName: "User", // Will get actual name from AuthBloc inside the widget
                  profileImageUrl: null, // Pass image URL if available
                  personaType: personaType,
                );
              },
            ),
            GoRoute(
              path: '/persona-details/:type',
              builder: (context, state) {
                final typeString = state.pathParameters['type'] ?? 'work';
                final personaType = PersonaType.values.firstWhere(
                  (e) => e.toString().split('.').last == typeString,
                  orElse: () => PersonaType.work,
                );
                return PersonaDetailsPage(
                  personaType: personaType,
                  userName: "User", // Will get actual name from AuthBloc inside the widget
                );
              },
            ),
            GoRoute(
              path: AppRoutes.plans,
              builder: (context, state) => Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  title: const Text('Plans'),
                  backgroundColor: Colors.white,
                  elevation: 0,
                ),
                body: const Center(
                  child: Text(
                    'Plans Page\n(Coming Soon)',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24),
                  ),
                ),
              ),
            ),
            GoRoute(
              path: AppRoutes.completion,
              builder: (context, state) => Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  title: const Text('Completion'),
                  backgroundColor: Colors.white,
                  elevation: 0,
                ),
                body: const Center(
                  child: Text(
                    'Completion Page\n(Coming Soon)',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24),
                  ),
                ),
              ),
            ),
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => BlocProvider(
                create: (context) => BaseInjection.get<DashboardBloc>(),
                child: const DashboardPage(),
              ),
            ),
            GoRoute(
              path: AppRoutes.dashboard,
              builder: (context, state) => BlocProvider(
                create: (context) => BaseInjection.get<ChatBloc>()
                  ..add(FetchTonesAndPersonasEvent()), // Example event
                child: const ChatMessagePage(),
              ),
            ),
            GoRoute(
              path: AppRoutes.personaBuilder,
              builder: (context, state) => const PersonaBuilderPage(),
            ),
            GoRoute(
              path: AppRoutes.profile,
              builder: (context, state) => BlocProvider(
                create: (context) => BaseInjection.get<ProfileBloc>(),
                child: const ProfilePage(),
              ),
            ),
            GoRoute(
              path: AppRoutes.profileSettings,
              builder: (context, state) => const OverviewPage(),
            ),
            GoRoute(
              path: AppRoutes.incompletePersonas,
              builder: (context, state) => const IncompletePersonasPage(),
            ),
            GoRoute(
              path: AppRoutes.personalityTraits,
              builder: (context, state) => const PersonalityTraitsChartPage(),
            ),
            GoRoute(
              path: AppRoutes.deletedPersonas,
              builder: (context, state) => const DeletedPersonasPage(),
            ),
            GoRoute(
              path: AppRoutes.deactivatedPersonas,
              builder: (context, state) => const DeactivatedPersonasPage(),
            ),
            GoRoute(
              path: AppRoutes.about,
              builder: (context, state) => const AboutPage(),
            ),
            GoRoute(
              path: AppRoutes.legalDocument,
              builder: (context, state) {
                final type = state.uri.queryParameters['type'] ?? 'privacy-policy';
                return LegalDocumentPage(typeEndpoint: type);
              },
            ),
            GoRoute(
              path: AppRoutes.qrCode,
              builder: (context, state) => const QRCodePage(),
            ),
            GoRoute(
              path: AppRoutes.contact,
              builder: (context, state) {
                final userId = state.uri.queryParameters['user_id'] ?? '';
                final isConnected = state.uri.queryParameters['isConnected'] == 'true';
                return SonaContactPage(
                  userId: userId,
                  isConnected: isConnected,
                );
              },
            ),
            GoRoute(
              path: AppRoutes.qrContactBuilder,
              builder: (context, state) => const QrContactBuilderPage(),
            ),
            GoRoute(
              path: AppRoutes.connectedContacts,
              builder: (context, state) => const ConnectedContactsPage(),
            ),
            GoRoute(
              path: AppRoutes.referral,
              builder: (context, state) => const ReferralPage(),
            ),

          ],
        ),

      ],
      // TEMPORARILY DISABLED FOR TESTING - bypass all auth redirects
      // redirect: (BuildContext context, GoRouterState state) async {
      //   final authState = authBloc.state; // Get the latest state
      //   final loginLocation = state.matchedLocation == AppRoutes.login;
      //   final splashLocation = state.matchedLocation == AppRoutes.splash;
      //   final emailLoginLocation = state.matchedLocation == AppRoutes.emailLogin;
      //   final onboardingLocation =
      //       state.matchedLocation == AppRoutes.onboarding;
      //   final personaDetailsLocation = state.matchedLocation.startsWith('/persona-details');

      //   // Skip authentication check for persona details only - assessment requires auth
      //   if (personaDetailsLocation) {
      //     return null;
      //   }

      //   if (authState.isUnknown) {
      //     return splashLocation ? null : AppRoutes.splash;
      //   }

      //   // Allow both /login and /email-login when unauthenticated
      //   if (authState.isUnauth && !(loginLocation || emailLoginLocation || onboardingLocation)) {
      //     return AppRoutes.login;
      //   }

      //   if (authState.isAuth) {
      //     if (onboardingLocation) {
      //       return authState.isOnboarding ? null : AppRoutes.home;
      //     }
      //     if (loginLocation || splashLocation) {
      //       return authState.isOnboarding
      //           ? AppRoutes.home
      //           : AppRoutes.onboarding;
      //     }
      //   }

      //   return null;
      // },
    );
  }
}