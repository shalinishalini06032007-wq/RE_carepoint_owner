import 'package:recarepointowner/services/google_auth_services.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';


enum AuthStatus {
  initial,
  loading,
  success,
  error,
}

class AuthProvider extends ChangeNotifier {
  final GoogleAuthServices _authServices = GoogleAuthServices();

  AuthStatus _status = AuthStatus.initial;
  AuthStatus get status => _status;

  User? get currentUser => FirebaseAuth.instance.currentUser;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> signInWithGoogle() async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authServices.signInWithGoogle();

      _status = AuthStatus.success;
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  Future<void> signOut() async {
    await _authServices.signOut();

    _status = AuthStatus.initial;
    notifyListeners();
  }
}

