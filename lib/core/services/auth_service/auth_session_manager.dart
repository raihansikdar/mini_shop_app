import 'package:mini_shop_app/core/services/auth_service/auth_token_storage.dart';

class AuthSessionManager {
  AuthSessionManager._();

  static bool _isLoggingOut = false;

  static Future<void> logoutAndRedirectToLogin() async {
    // Prevent multiple 401 responses from triggering duplicate redirects.
    if (_isLoggingOut) {
      return;
    }

    _isLoggingOut = true;

    try {
      // Clear the saved session before sending the user back to login.
      await AuthTokenStorage.clearAccessToken();
      //  AppRouting.router.go(RoutesPath.loginScreen);
    } finally {
      _isLoggingOut = false;
    }
  }
}
