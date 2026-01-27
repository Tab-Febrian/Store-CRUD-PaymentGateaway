import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/material.dart';

class PaymentController extends GetxController {
  var snapUrl = ''.obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var paymentStatus = ''.obs;

  final String baseUrl = 'http://10.0.2.2:3000';

 Future<bool> startPayment(int grossAmount) async {

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await http.post(
        Uri.parse('$baseUrl/api/payment/create-transaction'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
  "order_id": "ORDER-${DateTime.now().millisecondsSinceEpoch}",
  "gross_amount": grossAmount
}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        snapUrl.value = data['redirect_url'];
        return true;
      } else {
        errorMessage.value = 'Gagal membuat transaksi';
        return false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  String get paymentStatusLabel {
    switch (paymentStatus.value) {
      case 'success':
        return 'Pembayaran Berhasil';
      case 'pending':
        return 'Menunggu Pembayaran';
      case 'failed':
        return 'Pembayaran Gagal';
      case 'cancelled':
        return 'Pembayaran Dibatalkan';
      default:
        return '';
    }
  }

  Color get paymentStatusColor {
    switch (paymentStatus.value) {
      case 'success':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'failed':
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
