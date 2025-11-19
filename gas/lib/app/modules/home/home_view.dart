import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'home_controller.dart';
import '../../routes/app_routes.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Gas Entries',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Obx(
              () => Text(
                'Welcome, ${controller.userName.value} 👋',
                style: const TextStyle(fontSize: 13),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.download, size: 18.sp),
            tooltip: 'Export to Excel',
            onPressed: controller.exportEntries,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(Routes.addEntry),
        child: Icon(Icons.add, size: 18.sp),
      ),
      body: Obx(() {
        final entries = controller.entries;
        if (entries.isEmpty) {
          return Center(
            child: Text('No entries yet.', style: TextStyle(fontSize: 12.sp)),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          itemCount: entries.length,
          itemBuilder: (context, index) {
            final entry = entries[index];
            final returnedUnits = entry.returned ?? 0;
            final actualUnits = entry.units - returnedUnits;
            final total = actualUnits * entry.rate;

            final cardColor = entry.isUpdated ? const Color.fromARGB(255, 95, 181, 101) : const Color.fromARGB(255, 156, 131, 93);

            return Card(
              color: cardColor,
              elevation: 2,
              margin: EdgeInsets.only(bottom: 1.5.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: EdgeInsets.all(3.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ✅ Header Row (Name + Edit + Delete)
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            entry.name,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17.sp,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue, size: 16.sp),
                          onPressed: () => controller.editEntry(entry),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red, size: 16.sp),
                          onPressed: () => controller.deleteEntry(entry.id!),
                        ),
                      ],
                    ),

                    // ✅ Details
                    Text(
                      'Units: ${entry.units.toStringAsFixed(0)}',
                      style: TextStyle(fontSize: 14.sp),
                    ),
                    if (returnedUnits > 0)
                      Text(
                        'Returned: $returnedUnits',
                        style: TextStyle(fontSize: 14.sp, color: Colors.red),
                      ),
                    Text(
                      'Rate: ₹${entry.rate}/unit',
                      style: TextStyle(fontSize: 14.sp),
                    ),
                    Text(
                      'Final Units: ${actualUnits.toStringAsFixed(0)}',
                      style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                    ),
                    Text(
                      'Total: ₹${total.toStringAsFixed(2)}',
                      style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
                    ),
                    Text('Date: ${entry.date}', style: TextStyle(fontSize: 14.sp)),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
