/// This file contains the API keys used in the app.
/// These keys are used to parse the JSON responses from the API.
/// A class that holds the API keys.
class ApiKeys {
  ApiKeys._();

  // Common
  /// The result key.
  static const String result = 'result';

  // Auth
  /// The data key.
  static const String data = 'data';
  /// The user key.
  static const String user = 'user';
  /// The error key.
  static const String error = 'error';
  /// The message key.
  static const String message = 'message';

  // Onboarding
  /// The roles key.
  static const String roles = 'roles';
  /// The traits key.
  static const String traits = 'traits';
  /// The confident key.
  static const String confident = 'isConfident';
  /// The clear key.
  static const String clear = 'isClear';
  /// The grounded key.
  static const String grounded = 'isGrounded';
  /// The empathetic key.
  static const String empathetic = 'isEmpathetic';
  /// The warm key.
  static const String warm = 'isWarm';

  /// The personality traits chart key.
  static const String personalityTraitsChart = 'personalityTraitsChart';
  /// The personality traits setting key.
  static const String personalityTraitsSetting = 'personalityTraitsSetting';
  /// The behavioral factors key.
  static const String behavioralFactors = 'behavioralFactors';
  /// The personality traits edit key.
  static const String personalityTraitsEdit = 'personalityTraitsEdit';
  /// The personality analysis key.
  static const String personalityAnalysis = 'personalityAnalysis';
  /// The behavioral traits key.
  static const String behavioralTraits = 'behavioralTraits';
  /// The communicate platforms key.
  static const String communicatePlatforms = 'communicatePlatforms';
  /// The preference key.
  static const String preference = 'preference';
  /// The custom call key.
  static const String customCall = 'customCall';
  /// The avatar name key.
  static const String avatarName = 'avatarName';
  

  // Feedback
  /// The stats key.
  static const String stats = 'stats';

  // Error Codes
  /// The user not found error code.
  static const String userNotFound = 'USER_NOT_FOUND';
  /// The invalid access token error code.
  static const String invalidAccessToken = 'INVALID_ACCESS_TOKEN';
  /// The unauthorized error code.
  static const String unauthorized = 'UNAUTHORIZED';

}
