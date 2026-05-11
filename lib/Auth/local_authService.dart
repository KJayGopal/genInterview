import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

class LocalAuthService {
  static final LocalAuthentication _localAuth = LocalAuthentication();

  static Future<bool> authenticate() async {
    try {
      bool canCheckBiometrics = await _localAuth.canCheckBiometrics;

      bool isDeviceSupported = await _localAuth.isDeviceSupported();

      if (!canCheckBiometrics || !isDeviceSupported) {
        return false;
      }

      bool isAuthenticated = await _localAuth.authenticate(
        localizedReason: "Authenticate to access GenInterview",

        sensitiveTransaction: true,

        persistAcrossBackgrounding: false,
      );
      return isAuthenticated;
    } on PlatformException catch (e) {
      print(e);

      return false;
    } catch (e) {
      print(e);

      return false;
    }
  }
}
