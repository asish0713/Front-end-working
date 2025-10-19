// Model representing the response from a login API, containing user and token information.
import 'package:sona_mobile/features/auth/data/models/token_model.dart';
import 'package:sona_mobile/features/auth/data/models/user_model.dart';

// The LoginResponseModel holds the authenticated user's data and the associated token.
class LoginResponseModel {
  // Constructs a LoginResponseModel with required user and token.
  LoginResponseModel({required this.user, required this.token});

  // The authenticated user's information.
  final UserModel user;
  // The authentication token for the user session.
  final TokenModel token;
}