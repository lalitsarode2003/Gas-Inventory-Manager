import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'user_controller.dart';

class UserView extends GetView<UserController> {
  const UserView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Enter User Name')),
      body: Padding(
        padding: EdgeInsets.all(5.w),
        child: Column(
          children: [
            TextField(
              controller: controller.nameController,
              decoration: const InputDecoration(labelText: 'Your Name'),
              style: TextStyle(fontSize: 15.sp),
            ),
            SizedBox(height: 3.h),
            SizedBox(
              width: 80.w,
              height: 6.h,
              child: ElevatedButton(
                
                onPressed: controller.saveName,
                child: Text('Continue', style: TextStyle(fontSize: 17.sp)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
