import 'package:shared_preferences/shared_preferences.dart';

class StrogeServices {
  static Future<void> setBiometricEnable(bool value)async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("biometric_enabled", value);
  }
  static Future<bool> isBiometricEnabled()async{
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("biometric_enabled")??false;
  }
}