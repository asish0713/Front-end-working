import 'package:flutter_dotenv/flutter_dotenv.dart';

/// This file contains all the endpoints used in the app.
/// It also contains some DIO client configuration and login configuration.
/// A class that holds the endpoints for the app.
class Endpoints {
  Endpoints._();

  // DIO client configuration
  /// The base URL for the API.
  static final String apiBaseUrl = dotenv.env['API_BASE_URL']!;

  /// The base URL for the Sona Engine.
  static final String sonaEngineBaseUrl = dotenv.env['SONA_ENGINE_BASE_URL']!;

  /// The content type for requests.
  static const String contentType = 'application/json; charset=utf-8';

  /// The connection timeout.
  static const Duration connectionTimeout = Duration(seconds: 60);

  /// The receive timeout.
  static const Duration receiveTimeout = Duration(seconds: 60);

  // Endpoints
  /// The proofread endpoint.
  static const String proofread = '/proofread';

  /// The rewrite endpoint.
  static const String rewrite = '/rewrite';

  /// The info endpoint.
  static const String info = '/user/me';

  /// The conversations endpoint.
  static const String conversations = '/conversations';

  /// The feedback endpoint.
  static const String feedback = '/outputs';

  /// The tone and persona list endpoint.
  static const String tonePersonaList = '/user-preferences/tones-personas';

  /// The add tone endpoint.
  static const String addTone = '/user-preferences/tones';

  /// The delete tone endpoint.
  static const String deleteTone = '/user-preferences/tones-personas';

  /// The personality analysis endpoint.
  static final String personalityAnalysis =
      '$sonaEngineBaseUrl/personality/analyze';

  /// The personality save factors endpoint.
  static final String personalitySaveFactors =
      '$sonaEngineBaseUrl/traits/save-factors';

  /// The personality get behavioral traits endpoint.
  static final String personalityGetBehavioralTraits =
      '$sonaEngineBaseUrl/personality/get-behavioral-traits';

  // Endpoints Auth
  /// The Apple authentication endpoint.
  static const String authApple = '/auth/apple';

  /// The Google authentication endpoint.
  static const String authGoogle = '/auth/google';

  /// The LinkedIn authentication endpoint.
  static const String authLinkedin = '/auth/linkedin';

  /// The email authentication endpoint.
  static const String authEmail = '/auth/email';

  /// The refresh token endpoint.
  static const String refreshToken = '/auth/refresh';

  /// The login endpoint.
  static const String login = '/auth/login';

  /// The logout endpoint.
  static const String logout = '/auth/logout';

  /// The delete account endpoint.
  static const String deleteAccount = '/user/account';

  // Login Config
  /// The server client ID.
  static String serverClientId = dotenv.env['SERVER_CLIENT_ID']!;

  /// The LinkedIn client ID.
  static String linkedinClientId = dotenv.env['LINKEDIN_CLIENT_ID']!;

  /// The LinkedIn redirect URL.
  static String linkedinRedirectUrl = dotenv.env['LINKEDIN_REDIRECT_URL']!;

  /// The deep link domain.
  static String deeplinkDomain = dotenv.env['DEEPLINK_DOMAIN']!;

  // Assessment endpoints
  /// The submit assessment endpoint.
  static const String submitAssessment = '/assessment/submit';

  /// The assessment results endpoint.
  static const String assessmentResults = '/assessment/results';

  /// The assessment status endpoint.
  static const String assessmentStatus = '/assessment/status';
}

/// A class that holds flags.
class Flags {
  /// The back flag.
  static const back = 'back';

  /// The forward flag.
  static const forward = 'forward';
}
