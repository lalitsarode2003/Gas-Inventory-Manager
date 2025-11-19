import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:open_filex/open_filex.dart';
import '../models/gas_entry_model.dart';
import 'package:intl/intl.dart';

class ExportService {
  static Future<void> exportToExcel(List<GasEntry> entries) async {
    // Request storage permission
    final status = await Permission.storage.request();
    if (!status.isGranted) {
      throw Exception("Storage permission denied. Please allow access to save the file.");
    }

    // Create Excel workbook
    final workbook = xlsio.Workbook();
    final sheet = workbook.worksheets[0];
    sheet.name = 'Gas Entries';

    // Header row
    final headers = [
      'Sr. no.',
      'Customer Name',
      'Units',
      'Returned',
      'Final Units',
      'Rate',
      'Total',
      'Date',
    ];

    for (int i = 0; i < headers.length; i++) {
      sheet.getRangeByIndex(1, i + 1).setText(headers[i]);
    }

    // Reverse entries to match UI (newest first)
    final reversedEntries = entries.reversed.toList();

    // Add data rows
    int row = 2;
    for (var entry in reversedEntries) {
      final returned = entry.returned ?? 0;
      final finalUnits = entry.units - returned;
      final total = finalUnits * entry.rate;

      sheet.getRangeByIndex(row, 1).setNumber(entry.id?.toDouble() ?? 0);
      sheet.getRangeByIndex(row, 2).setText(entry.name);
      sheet.getRangeByIndex(row, 3).setNumber(entry.units);
      sheet.getRangeByIndex(row, 4).setNumber(returned.toDouble());
      sheet.getRangeByIndex(row, 5).setNumber(finalUnits);
      sheet.getRangeByIndex(row, 6).setNumber(entry.rate);
      sheet.getRangeByIndex(row, 7).setNumber(total);
      sheet.getRangeByIndex(row, 8).setText(entry.date);

      row++;
    }

    // Auto-fit all columns
    for (int i = 1; i <= headers.length; i++) {
      sheet.autoFitColumn(i);
    }

    // Save file
    final bytes = workbook.saveAsStream();
    workbook.dispose();

    Directory? directory;
    if (Platform.isAndroid) {
      directory = Directory('/storage/emulated/0/Download');
    } else {
      directory = await getApplicationDocumentsDirectory();
    }

    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }
    
    final now = DateTime.now();
    final formattedDate = DateFormat('yyyy-MM-dd_HH-mm-ss').format(now);
    final filePath = '${directory.path}/Gas_Entries_$formattedDate.xlsx';
    final file = File(filePath);
    await file.writeAsBytes(bytes, flush: true);

    // Open file
    await OpenFilex.open(filePath);
  }
}
