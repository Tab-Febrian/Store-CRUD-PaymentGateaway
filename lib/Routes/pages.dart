import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:payment_gateaway_app/bindings/dashboard_binding.dart';
import 'package:payment_gateaway_app/pages/dashboard_page.dart';
import 'package:payment_gateaway_app/routes/routes.dart';
import 'package:payment_gateaway_app/payment/payment_page.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.dashboard,
      page: () => DashboardPage(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: AppRoutes.payment,
      page: () => PaymentPage(),
    ),
  ];
  
}
