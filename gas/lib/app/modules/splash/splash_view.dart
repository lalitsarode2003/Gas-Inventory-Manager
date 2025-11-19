import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'splash_controller.dart';

class SplashView extends GetView<SplashController> {
  final controller = Get.put(SplashController());
  SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Gas Agency',
          style: TextStyle(
            fontSize: 22.sp, 
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
