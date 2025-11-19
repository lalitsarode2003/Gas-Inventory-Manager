import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'add_entry_controller.dart';

class AddEntryView extends GetView<AddEntryController> {
  const AddEntryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(
          controller.isEdit.value ? 'Edit Gas Entry' : 'Add Gas Entry',
        )),
      ),
      body: Padding(
        padding: EdgeInsets.all(5.w),
        child: Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controller.nameController,
              decoration: const InputDecoration(labelText: 'Customer Name'),
              style: TextStyle(fontSize: 17.sp),
              readOnly: controller.isEdit.value,
            ),
            SizedBox(height: 2.h),
            TextField(
              controller: controller.unitsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Units'),
              style: TextStyle(fontSize: 17.sp),
              readOnly: controller.isEdit.value,
            ),
            SizedBox(height: 2.h),
            TextField(
              controller: controller.rateController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Rate'),
              style: TextStyle(fontSize: 17.sp),
              readOnly: controller.isEdit.value,
            ),
            SizedBox(height: 2.h),

            if (controller.isEdit.value)
              TextField(
                controller: controller.returnedController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Returned'),
                style: TextStyle(fontSize: 17.sp),
              ),

            SizedBox(height: 4.h),
            SizedBox(
              width: 100.w,
              height: 6.h,
              child: ElevatedButton(
                onPressed: controller.saveEntry,
                child: Text(
                  controller.isEdit.value ? 'Update Entry' : 'Save Entry',
                  style: TextStyle(fontSize: 17.sp),
                ),
              ),
            ),
          ],
        )),
      ),
    );
  }
}
