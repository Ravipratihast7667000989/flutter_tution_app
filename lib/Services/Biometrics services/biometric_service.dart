import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';
class BiometricService {
  final LocalAuthentication _auth = LocalAuthentication();

  // Future<bool> authenticate() async {
  //   return await _auth.canCheckBiometrics &&
  //       await _auth.isDeviceSupported();
  // }

  Future<bool> authenticate() async {
    try {
      return await _auth.authenticate(
        localizedReason: 'App login ke liye biometric verify karein',
          biometricOnly: true,
        persistAcrossBackgrounding: false,
        sensitiveTransaction: true,
        authMessages: const <AuthMessages>  [
          AndroidAuthMessages(
            signInTitle: 'Biometric Required',
            cancelButton: 'Cancel',

          )
        ],
      );
    } catch (e) {
      return false;
    }
  }
  // Future<bool> canCheckBiometrics()async{
  //   return await _auth.canCheckBiometrics;
  // }
}