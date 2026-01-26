import 'dart:convert';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/models/product_model.dart';
import 'package:http/http.dart' as http;

class PaymentController extends GetxController {
  final isLoading = false.obs;

  Future<String?> createTransaction(ProductModel product) async {
    try {
      isLoading.value = true;

      final response = await http.post(
        Uri.parse('https://your-api.com/create-transaction'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "order_id": "ORDER-${DateTime.now().millisecondsSinceEpoch}",
          "gross_amount": product.price,
          "item": {
            "id": product.id,
            "name": product.name,
            "price": product.price,
            "quantity": 1,
          }
        }),
      );

      final data = jsonDecode(response.body);
      return data['snap_token'];
    } catch (e) {
      Get.snackbar('Error', e.toString());
      return null;
    } finally {
      isLoading.value = false;
    }
  }
}
