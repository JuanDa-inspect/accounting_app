import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

class BiometricPlugin {
  final LocalAuthentication _auth = LocalAuthentication();

  Future<bool> isAvailable() async {
    final canCheck = await _auth.canCheckBiometrics;
    final supported = await _auth.isDeviceSupported();
    return canCheck && supported;
  }

  Future<bool> authenticate() async {
    try {
      return await _auth.authenticate(
        localizedReason: 'Autentícate para ingresar a la app',
        options: const AuthenticationOptions(
          biometricOnly: true, // false permite PIN/patrón como respaldo
          stickyAuth: true,
        ),
      );
    } on PlatformException catch (e) {
      // e.code: NotAvailable, NotEnrolled, LockedOut, PermanentlyLockedOut...
      return false;
    }
  }
}
