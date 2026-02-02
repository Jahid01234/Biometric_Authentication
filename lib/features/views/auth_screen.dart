import 'package:biometric_authentication/features/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthScreen extends StatelessWidget {
   AuthScreen({super.key});

  final AuthController controller = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
         backgroundColor: Colors.teal,
         centerTitle: true,
         title: Text(
           "Bio-metric Authentication",
           style: TextStyle(
               color: Colors.white,
           ),
         ),
       ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.fingerprint, size: 80),
              onPressed: controller.biometricAuthentication,
            ),
            const SizedBox(height: 10),
            const Text("Tap to authenticate"),
          ],
        ),
      ),
    );
  }
}
