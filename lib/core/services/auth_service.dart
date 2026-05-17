import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import '../config/app_config.dart';
import '../models/user_model.dart';
import '../utils/secure_storage.dart';
import 'api_client.dart';

class AuthResult {
  final bool success;
  final UserModel? user;
  final String? error;

  const AuthResult.success(this.user)
      : success = true,
        error = null;

  const AuthResult.failure(this.error)
      : success = false,
        user = null;
}

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  /// Mirrors React Native loginWithGoogle():
  /// 1. Open web login page → Google OAuth → cortify://auth/callback?token=XXX
  /// 2. POST /api/desktop/v1/auth/verify with {token} → session + user
  Future<AuthResult> signInWithGoogle() async {
    try {
      final loginUrl = AppConfig.loginUrl;

      final result = await FlutterWebAuth2.authenticate(
        url: loginUrl,
        callbackUrlScheme: AppConfig.callbackScheme,
      );

      final uri = Uri.parse(result);
      final token = uri.queryParameters['token'];
      if (token == null || token.isEmpty) {
        return const AuthResult.failure('No token received from sign-in.');
      }

      return _verifyToken(token);
    } on Exception catch (e) {
      final msg = e.toString().toLowerCase();
      if (msg.contains('cancel') || msg.contains('dismiss') || msg.contains('user_cancelled')) {
        return const AuthResult.failure('Sign-in was cancelled.');
      }
      return const AuthResult.failure('Google sign-in failed. Please try again.');
    } catch (_) {
      return const AuthResult.failure('Google sign-in failed. Please try again.');
    }
  }

  Future<AuthResult> _verifyToken(String token) async {
    try {
      final response = await ApiClient.instance.web.post(
        '/api/desktop/v1/auth/verify',
        data: {'token': token},
      );

      final data = response.data;
      if (data['success'] != true) {
        return AuthResult.failure(data['error'] as String? ?? 'Verification failed.');
      }

      final sessionData = data['session'] as Map<String, dynamic>;
      final userData = data['user'] as Map<String, dynamic>;

      final user = UserModel(
        id: userData['id'] as String,
        email: userData['email'] as String,
        fullName: userData['name'] as String? ?? '',
        subscriptionTier: userData['subscription'] as String? ?? 'free',
      );

      await SecureStorage.instance.saveSession(
        accessToken: sessionData['accessToken'] as String,
        refreshToken: sessionData['refreshToken'] as String,
        userId: user.id,
        email: user.email,
        fullName: user.fullName,
      );

      return AuthResult.success(user);
    } catch (_) {
      return const AuthResult.failure('Failed to verify sign-in. Please try again.');
    }
  }

  Future<void> logout() => SecureStorage.instance.clearSession();

  Future<UserModel?> getStoredUser() async {
    final hasSession = await SecureStorage.instance.hasSession();
    if (!hasSession) return null;
    final id = await SecureStorage.instance.getUserId();
    final email = await SecureStorage.instance.getUserEmail();
    final name = await SecureStorage.instance.getUserName();
    if (id == null || email == null) return null;
    return UserModel(
      id: id,
      email: email,
      fullName: name ?? '',
      subscriptionTier: 'free',
    );
  }
}
