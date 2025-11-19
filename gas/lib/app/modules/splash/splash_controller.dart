import 'dart:developer';

import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    log('DEBUG: SplashController initialized ✅');
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 2)); 

    final prefs = await SharedPreferences.getInstance();
    final userName = prefs.getString('user_name');
    log('DEBUG: user_name = $userName');

    if (userName == null || userName.isEmpty) {
      Get.offAllNamed(Routes.user); // 👈 Move to User screen
    } else {
      Get.offAllNamed(Routes.home); // 👈 Move to Home screen
    }
  }
}
