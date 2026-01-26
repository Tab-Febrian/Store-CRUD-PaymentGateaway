import 'package:get/get.dart';

class PaymentController extends GetxController {
  var snapUrl = ''.obs;
  var isLoading = false.obs;

  void startPayment() async {
    isLoading.value = true;

    // SIMULASI: nanti ini dari backend
    snapUrl.value =
        "https://app.sandbox.midtrans.com/snap/v2/vtweb/SNAP_TOKEN_KAMU";

    isLoading.value = false;
  }
}
