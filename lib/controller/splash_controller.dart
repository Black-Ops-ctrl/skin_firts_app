import 'package:get/get.dart';
import '../services/auth_fingerprint.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(seconds: 3), () async {
      await _authenticateUntilSuccess();
    });
  }

  // ---------------------------------------------------------------------------------------------------------

  Future<void> _authenticateUntilSuccess() async {
    bool authenticated = await FingerprintAuth.authenticateUser();
    if (authenticated) {
      Get.offNamed('/register');
    } else {
      await Future.delayed(const Duration(seconds: 2));
      await _authenticateUntilSuccess();
    }
  }
}
