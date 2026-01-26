import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'payment_controller.dart';
import 'payment_webview.dart';  

class PaymentPage extends StatelessWidget {
  final controller = Get.put(PaymentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Payment")),
      body: Center(
        child: Obx(() {
          if (controller.isLoading.value) {
            return CircularProgressIndicator();
          }

          return ElevatedButton(
            onPressed: () {
              controller.startPayment();
              Get.to(() => PaymentWebView(
                    url: controller.snapUrl.value,
                  ));
            },
            child: Text("Bayar Sekarang"),
          );
        }),
      ),
    );
  }
}
