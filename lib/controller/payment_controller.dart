import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentController extends GetxController {
  final isLoading = true.obs;
  final web = Rxn<WebViewController>();

  late final int grossAmount;

  @override
  void onInit() {
    super.onInit();
    grossAmount = Get.arguments['grossAmount'];
    startPayment();
  }

  void startPayment() async {
    // panggil backend → dapet redirect_url
    // set WebViewController
  }
}
