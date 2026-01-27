import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../controller/payment_controller.dart';

class MidtransPage extends StatelessWidget {
  MidtransPage({super.key});

  final PaymentController controller =
      Get.put(PaymentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Midtrans')),
      body: Obx(() {
        if (controller.isLoading.value ||
            controller.web.value == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return WebViewWidget(controller: controller.web.value!);
      }),
    );
  }
}
