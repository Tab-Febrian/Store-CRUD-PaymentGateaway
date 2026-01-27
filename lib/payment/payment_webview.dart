import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'payment_controller.dart';
import '../../routes/routes.dart';

class PaymentWebView extends StatefulWidget {
  final String url;

  const PaymentWebView({super.key, required this.url});

  @override
  State<PaymentWebView> createState() => _PaymentWebViewState();
}

class _PaymentWebViewState extends State<PaymentWebView> {
  late final WebViewController _webController;
  final paymentController = Get.find<PaymentController>();

  @override
  void initState() {
    super.initState();

    _webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            final url = request.url;

            if (url.contains('finish')) {
              paymentController.paymentStatus.value = 'success';
              Get.offAllNamed(AppRoutes.dashboard);
              return NavigationDecision.prevent;
            }

            if (url.contains('pending')) {
              paymentController.paymentStatus.value = 'pending';
              Get.offAllNamed(AppRoutes.dashboard);
              return NavigationDecision.prevent;
            }

            if (url.contains('error') || url.contains('cancel')) {
              paymentController.paymentStatus.value = 'failed';
              Get.offAllNamed(AppRoutes.dashboard);
              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Midtrans Payment'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            paymentController.paymentStatus.value = 'cancelled';
            Get.offAllNamed(AppRoutes.dashboard);
          },
        ),
      ),
      body: WebViewWidget(controller: _webController),
    );
  }
}
