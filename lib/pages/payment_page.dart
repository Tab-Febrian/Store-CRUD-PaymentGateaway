import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/controller/payment_controller.dart';
import 'package:payment_gateaway_app/models/product_model.dart';
import 'package:payment_gateaway_app/pages/midtrans_page.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductModel product = Get.arguments;

    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Center(
        child: Text(product.name),
      ),
    );
  }
}

