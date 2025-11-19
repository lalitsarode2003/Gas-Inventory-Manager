import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../data/database/db_helper.dart';
import '../../data/models/gas_entry_model.dart';
import '../../routes/app_routes.dart';

class AddEntryController extends GetxController {
  final nameController = TextEditingController();
  final unitsController = TextEditingController();
  final rateController = TextEditingController();
  final returnedController = TextEditingController();

  var isEdit = false.obs;
  GasEntry? existingEntry;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    if (args != null && args['isEdit'] == true) {
      isEdit.value = true;
      existingEntry = args['entry'];

      nameController.text = existingEntry!.name;
      unitsController.text = existingEntry!.units.toString();
      rateController.text = existingEntry!.rate.toString();
      if (existingEntry!.returned != null) {
        returnedController.text = existingEntry!.returned.toString();
      }
    }
  }

  void saveEntry() async {
    if (nameController.text.isEmpty ||
        unitsController.text.isEmpty ||
        rateController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields');
      return;
    }

    if (isEdit.value) {
      // Update existing entry
      final updated = existingEntry!.copyWith(
        returned: int.tryParse(returnedController.text) ?? existingEntry!.returned ?? 0,
        isUpdated: true,
      );
      await DBHelper.update(updated);
    } else {
      // Add new entry
      final entry = GasEntry(
        name: nameController.text,
        units: double.parse(unitsController.text),
        rate: double.parse(rateController.text),
        date: DateFormat('dd-MM-yyyy').format(DateTime.now()),
      );
      await DBHelper.insert(entry);
    }

    Get.offAllNamed(Routes.home);
  }
}
