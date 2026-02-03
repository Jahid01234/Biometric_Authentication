import 'package:app_settings/app_settings.dart';
import 'package:biometric_authentication/features/views/home_screen.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';

class AuthController extends GetxController{
  final LocalAuthentication localAuth = LocalAuthentication();

  Future<void> biometricAuthentication() async {
    try {
      // 1. check Device-এ biometric support............
      final bool canAuthenticate =
              await localAuth.canCheckBiometrics ||
              await localAuth.isDeviceSupported();

      if (!canAuthenticate) {
        Get.snackbar(
          'Error',
          'Biometric authentication supported না',
           snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      // 2. Available biometrics (fingerprint / face)......
      final List<BiometricType> availableBiometrics =
      await localAuth.getAvailableBiometrics();

      if (availableBiometrics.isEmpty) {
        Get.defaultDialog(
          title: 'Biometric সেট করা নেই',
          middleText:
          'আপনার ডিভাইসে fingerprint বা face add করা নেই।\n'
              'এখনই সেট করতে চান?',
          textConfirm: 'SETTINGS',
          textCancel: 'CANCEL',
          onConfirm: () {
            AppSettings.openAppSettings(type: AppSettingsType.security);
            Get.back();
          },
          onCancel: () {
            Get.back();
          },
        );
        return;
      }

      // 3. Authenticate...............................
      final bool isAuthenticated = await localAuth.authenticate(
        localizedReason: 'অনুগ্রহ করে Biometric দিয়ে verify করুন!',
         biometricOnly: false,
        persistAcrossBackgrounding: true
      );

      if (isAuthenticated) {
        Get.snackbar(
          'Success',
          'Biometric authentication সফল',
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.to(()=> HomeScreen());
      } else {
        Get.snackbar(
          'Failed',
          'Authentication ব্যর্থ',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } on LocalAuthException catch (e) {
      if (e.code == LocalAuthExceptionCode.noBiometricHardware) {
        Get.snackbar(
          'Biometric নেই',
          'আপনার ডিভাইসে biometric hardware নেই',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
      else if (e.code == LocalAuthExceptionCode.temporaryLockout) {
        Get.snackbar(
          'Temporarily Locked',
          'অনেকবার ভুল চেষ্টা করার কারণে biometric সাময়িকভাবে বন্ধ',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
      else if (e.code == LocalAuthExceptionCode.biometricLockout) {
        Get.snackbar(
          'Biometric Locked',
          'Biometric lock হয়ে গেছে। PIN/Pattern দিয়ে unlock করুন',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
      else if (e.code == LocalAuthExceptionCode.userCanceled) {
        Get.snackbar(
          'Cancelled',
          'User authentication বাতিল করেছেন',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
      else {
        Get.snackbar(
          'Error',
          e.code.toString(),
          snackPosition: SnackPosition.BOTTOM,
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

