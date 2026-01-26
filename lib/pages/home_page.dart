import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/controller/product_controller.dart';
import 'package:payment_gateaway_app/pages/mobile/mobile-home_page.dart';
import 'package:payment_gateaway_app/pages/wide/wide-home_page.dart';
import 'package:payment_gateaway_app/utils/app_colors.dart';
import 'package:payment_gateaway_app/utils/app_text_style.dart';
import '../components/product_card.dart';
import '../components/app_button.dart';
import '../components/app_text_field.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          controller.updateLayout(constraints);
          return Obx(
            () => controller.isMobile.value
                ? HomeMobilePage()
                : HomeWidePage(),
          );
        },
      ),
    );
  }
}
