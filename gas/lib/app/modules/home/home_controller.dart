import 'package:gas/app/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../data/database/db_helper.dart';
import '../../data/models/gas_entry_model.dart';
import '../../data/services/export_service.dart';
import 'package:flutter/material.dart';

class HomeController extends GetxController {
  var entries = <GasEntry>[].obs;
  var userName = ''.obs;

  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    loadEntries();
    loadUserName();
  }

  /// Load all entries from database
  Future<void> loadEntries() async {
    entries.value = await DBHelper.getEntries();
  }

  /// Delete an entry
  Future<void> deleteEntry(int id) async {
    final res = await DBHelper.delete(id);
    if (res > 0) {
      await loadEntries();
      Get.snackbar('Deleted', 'Entry deleted successfully.');
    } else {
      Get.snackbar('Error', 'Could not delete entry.');
    }
  }

  /// Navigate to AddEntryView for editing
  void editEntry(GasEntry entry) {
    Get.toNamed(
      Routes.addEntry,
      arguments: {
        'entry': entry,
        'isEdit': true,
      },
    );
  }

  /// Update entry and mark it as updated (for green card)
  Future<void> updateEntry(GasEntry updated) async {
    // Create a copy with isUpdated = true
    final updatedEntry = updated.copyWith(isUpdated: true);

    final res = await DBHelper.update(updatedEntry);
    if (res > 0) {
      await loadEntries();
      Get.snackbar('Updated', 'Entry updated successfully.');
    } else {
      Get.snackbar('Error', 'Failed to update entry.');
    }
  }

  /// Load user name from GetStorage
  void loadUserName() {
    final storedName = box.read('userName');
    if (storedName != null && storedName.isNotEmpty) {
      userName.value = storedName;
    } else {
      userName.value = 'Guest';
    }
  }

  /// Export entries to Excel
  Future<void> exportEntries() async {
    if (entries.isEmpty) {
      Get.snackbar('No Data', 'There are no entries to export.');
      return;
    }

    try {
      await ExportService.exportToExcel(entries);
      Get.snackbar('Export Successful', 'Excel file generated successfully.');
    } catch (e) {
      Get.snackbar('Export Failed', e.toString());
    }
  }
}
