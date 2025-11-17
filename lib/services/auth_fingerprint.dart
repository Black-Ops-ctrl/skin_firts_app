import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class FingerprintAuth {
  static final LocalAuthentication _auth = LocalAuthentication();
  static Future<bool> authenticateUser() async {
    try {
      bool canAuthenticateWithBiometrics = await _auth.canCheckBiometrics;
      bool isDeviceSupported = await _auth.isDeviceSupported();
      if (!canAuthenticateWithBiometrics || !isDeviceSupported) {
        Get.snackbar(
          'Error',
          'Your device does not support fingerprint authentication',
          snackPosition: SnackPosition.TOP,
          backgroundColor: AppTheme.backgroundColor,
          colorText: AppTheme.primaryColor,
          borderRadius: 14.0,
          margin: const EdgeInsets.all(12.0),
          duration: const Duration(seconds: 3),
          animationDuration: const Duration(milliseconds: 300),
          borderWidth: 2.0,
          borderColor: AppTheme.primaryColor,
        );
        return false;
      }
      bool authenticated = await _auth.authenticate(
        localizedReason: 'Authenticate with fingerprint to continue',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if (authenticated) {return true;}
      else {
        Get.snackbar(
          'Failed',
          'Fingerprint not recognized. Try again.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: AppTheme.backgroundColor,
          colorText: AppTheme.primaryColor,
          borderRadius: 14.0,
          margin: const EdgeInsets.all(12.0),
          duration: const Duration(seconds: 3),
          animationDuration: const Duration(milliseconds: 300),
          borderWidth: 2.0,
          borderColor: AppTheme.primaryColor,
        );
        return false;
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Authentication failed: $e',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppTheme.backgroundColor,
        colorText: AppTheme.primaryColor,
        borderRadius: 14.0,
        margin: const EdgeInsets.all(12.0),
        duration: const Duration(seconds: 3),
        animationDuration: const Duration(milliseconds: 300),
        borderWidth: 2.0,
        borderColor: AppTheme.primaryColor,
      );
      return false;
    }
  }
}
