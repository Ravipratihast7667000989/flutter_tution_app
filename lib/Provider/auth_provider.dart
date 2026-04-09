import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthViewModel extends ChangeNotifier {
  final LocalAuthentication _auth = LocalAuthentication();

  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  Future<void> checkBiometricOnStart(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isLogin = prefs.getBool("isLogin") ?? false;

    if (!isLogin) return;

    bool canCheck = await _auth.canCheckBiometrics;
    bool isDeviceSupported = await _auth.isDeviceSupported();

    if (canCheck && isDeviceSupported) {
      bool authenticated = await _auth.authenticate(
        localizedReason: 'Please authenticate to open app',
          biometricOnly: true,
          // stickyAuth: true,

      );

      if (authenticated) {
        _isAuthenticated = true;
        notifyListeners();
      } else {
        _isAuthenticated = false;
        notifyListeners();
      }
    }
  }

  Future<void> login() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isLogin", true);
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isLogin", false);
    _isAuthenticated = false;
    notifyListeners();
  }
}