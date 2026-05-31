import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:flutter/material.dart';

class PaymentService {
  static final Razorpay _razorpay = Razorpay();
  
  static void initialize() {
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }
  
  static void openCheckout({
    required double amount,
    required String orderId,
    required String customerName,
    required String customerEmail,
    required String customerPhone,
    required BuildContext context,
  }) {
    var options = {
      'key': 'rzp_test_Sw1HHVUwylOehm', // Replace with your actual API key from razorpay.com
      'amount': (amount * 100).toInt(), // Amount in paise (multiply by 100)
      'name': 'CobblerConnect',
      'description': 'Shoe Repair Service',
      'order_id': orderId,
      'prefill': {
        'contact': customerPhone,
        'email': customerEmail,
        'name': customerName,
      },
      'external': {
        'wallets': ['paytm', 'googlepay', 'amazonpay']
      },
      'theme': {
        'color': '#502916', // Your brand color
      }
    };
    
    _razorpay.open(options);
  }
  
  static void _handlePaymentSuccess(PaymentSuccessResponse response) {
    debugPrint('Payment Successful: ${response.paymentId}');
  }
  
  static void _handlePaymentError(PaymentFailureResponse response) {
    debugPrint('Payment Failed: ${response.code} - ${response.message}');
  }
  
  static void _handleExternalWallet(ExternalWalletResponse response) {
    debugPrint('External Wallet: ${response.walletName}');
  }
  
  static void dispose() {
    _razorpay.clear();
  }
}
