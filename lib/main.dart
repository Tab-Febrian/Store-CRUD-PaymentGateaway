import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/Routes/pages.dart';
import 'package:payment_gateaway_app/Routes/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: AppRoutes.dashboard,
      getPages: AppPages.pages,
    );
  }
}
