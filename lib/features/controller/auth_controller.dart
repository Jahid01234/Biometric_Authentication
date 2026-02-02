import 'package:biometric_authentication/features/views/home_screen.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';

class AuthController extends GetxController{
  final LocalAuthentication localAuth = LocalAuthentication();

  Future<void> biometricAuthentication() async {
    try {
      // 1. Device-এ biometric support আছে কিনা
      final bool canAuthenticate =
          await localAuth.canCheckBiometrics ||
              await localAuth.isDeviceSupported();

      if (!canAuthenticate) {
        Get.snackbar(
          'Error',
          'Biometric authentication supported না',
        );
        return;
      }

      // 2. Available biometrics (fingerprint / face)
      final List<BiometricType> availableBiometrics =
      await localAuth.getAvailableBiometrics();

      if (availableBiometrics.isEmpty) {
        Get.snackbar(
          'Error',
          'কোনো biometric পাওয়া যায়নি',
        );
        return;
      }

      // 3. Authenticate
      final bool isAuthenticated = await localAuth.authenticate(
        localizedReason: 'অনুগ্রহ করে biometric দিয়ে verify করুন',
         biometricOnly: true,
        persistAcrossBackgrounding: true
      );

      if (isAuthenticated) {
        Get.snackbar(
          'Success',
          'Biometric authentication সফল',
        );
        Get.to(()=> HomeScreen());
      } else {
        Get.snackbar(
          'Failed',
          'Authentication ব্যর্থ',
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
      );
    }
  }
}

