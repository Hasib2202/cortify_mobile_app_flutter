import 'package:flutter/material.dart';
import '../../../core/models/user_model.dart';
import '../../../core/services/auth_service.dart';

enum AuthStatus { loading, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  AuthStatus _status = AuthStatus.loading;
  UserModel? _user;
  String? _error;

  AuthStatus get status => _status;
  UserModel? get user => _user;
  String? get error => _error;

  AuthProvider() {
    _initialize();
  }

  Future<void> _initialize() async {
    final user = await AuthService.instance.getStoredUser();
    _user = user;
    _status = user != null ? AuthStatus.authenticated : AuthStatus.unauthenticated;
    notifyListeners();
  }

  Future<void> signInWithGoogle() async {
    _error = null;
    _status = AuthStatus.loading;
    notifyListeners();

    final result = await AuthService.instance.signInWithGoogle();

    if (result.success) {
      _user = result.user;
      _status = AuthStatus.authenticated;
      _error = null;
    } else {
      _status = AuthStatus.unauthenticated;
      _error = result.error;
    }
    notifyListeners();
  }

  Future<void> logout() async {
    await AuthService.instance.logout();
    _user = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }
}
