import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/controller/product_controller.dart';
import 'package:payment_gateaway_app/pages/mobile/mobile-order_page.dart';
import 'package:payment_gateaway_app/pages/wide/wide-order_page.dart';

class OrderPage extends StatelessWidget {
  OrderPage({super.key});

  final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          controller.updateLayout(constraints);
          return Obx(
            () => controller.isMobile.value
                ? MobileOrderPage()
                : WideOrderPage(),
          );
        },
      ),
    );
  }
}