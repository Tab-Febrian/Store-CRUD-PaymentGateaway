import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/controller/product_controller.dart';
import 'package:payment_gateaway_app/pages/mobile/mobile-profile_page.dart';
import 'package:payment_gateaway_app/pages/wide/wide-profile_page.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          controller.updateLayout(constraints);
          return Obx(
            () => controller.isMobile.value
                ? MobileProfilePage()
                : WideProfilePage(),
          );
        },
      ),
    );
  }
}