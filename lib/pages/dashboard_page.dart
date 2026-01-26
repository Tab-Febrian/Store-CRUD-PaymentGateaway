import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/controller/dashboard_controller.dart';
import 'package:payment_gateaway_app/pages/home_page.dart';
import 'package:payment_gateaway_app/pages/mobile/mobile-dashboard_page.dart';
import 'package:payment_gateaway_app/pages/order_page.dart';
import 'package:payment_gateaway_app/pages/profile_page.dart';
import 'package:payment_gateaway_app/pages/wide/wide-dashboard_page.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final controller = Get.find<DashboardController>();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          controller.updateLayout(constraints);
          return Obx(
            () => controller.isMobile.value
                ? DashboardMobilePage()
                : DashboardWidePage(),
          );
        },
      ),
    );
  }
}