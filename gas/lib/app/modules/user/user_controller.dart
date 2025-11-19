// user_controller.dart
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import '../../routes/app_routes.dart';

class UserController extends GetxController {
  final nameController = TextEditingController();
  final box = GetStorage();

  void saveName() {
    final name = nameController.text.trim();
    if (name.isEmpty) {
      Get.snackbar('Error', 'Please enter your name');
      return;
    }

    // ✅ Save name persistently
    box.write('userName', name);

    // ✅ Navigate to HomeView
    Get.offAllNamed(Routes.home);
  }
}
