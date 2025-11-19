import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sizer/sizer.dart';
import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const GasAgencyApp());
}

class GasAgencyApp extends StatelessWidget {
  const GasAgencyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer( 
      builder: (context, orientation, deviceType) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Gas Agency',
          initialRoute: AppPages.initial,
          getPages: AppPages.routes,
          theme: ThemeData(
            useMaterial3: true,
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: Colors.white,
            textTheme: const TextTheme(
              bodyMedium: TextStyle(fontSize: 14),
            ),
          ),
        );
      },
    );
  }
}
