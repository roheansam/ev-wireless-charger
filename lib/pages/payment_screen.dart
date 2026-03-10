import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'charging_screen.dart';

class PaymentScreen extends StatefulWidget {

  final String charger;

  PaymentScreen({required this.charger});

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {

  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();

    _razorpay = Razorpay();

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
  }

  void openCheckout() {

    var options = {
      'key': 'rzp_test_SOKs6TEBGIz8cj',
      'amount': 1000,
      'name': 'NexVolt Charging',
      'description': widget.charger,
    };

    _razorpay.open(options);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ChargingScreen()),
    );
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print("Payment Failed");
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Start Charging")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text("Station: ${widget.charger}"),
            SizedBox(height: 20),

            Text("Price: ₹10 / 10 minutes"),
            SizedBox(height: 30),

            ElevatedButton(
              child: Text("Pay & Start Charging"),
              onPressed: openCheckout,
            )
          ],
        ),
      ),
    );
  }
}