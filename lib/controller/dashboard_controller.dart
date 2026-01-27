import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class DashboardController extends GetxController {
  var currentIndex = 0.obs;

  void changeIndex(int index) {
    currentIndex.value = index;
  }
}


  //midtrans
  Future<String?> createTransaction() async {
    try {
      final response = await http.post(
        Uri.parse('http://10.0.2.2:3000/api/payment/create-transaction'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "order_id": "ORDER-${DateTime.now().millisecondsSinceEpoch}",
          "gross_amount": 150000,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['token'];
      }
    } catch (e) {
      print(e);
    }
    return null;
  }
