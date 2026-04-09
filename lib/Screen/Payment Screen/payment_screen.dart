// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:razorpay_flutter/razorpay_flutter.dart';
//
// class PaymentScreen extends StatefulWidget {
//   const PaymentScreen({super.key});
//
//   @override
//   State<PaymentScreen> createState() => _PaymentScreenState();
// }
//
// class _PaymentScreenState extends State<PaymentScreen> {
//   final TextEditingController amountController = TextEditingController();
//   late Razorpay razorpay;
//
//   @override
//   void initState() {
//     super.initState();
//
//     razorpay = Razorpay();
//     razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handleSuccess);
//     razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handleError);
//   }
//
//   Future<void> createOrderAndPay() async {
//     final amount = int.tryParse(amountController.text);
//
//     if (amount == null || amount <= 0) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Enter valid amount")),
//       );
//       return;
//     }
//
//     final response = await http.post(
//       Uri.parse("http://10.188.16.250:5000/api/auth/verify-payment"),
//           // "https://tution-app-4xvj.onrender.com/api/auth/create-order"),
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({"amount": amount}),
//     );
//
//     final data = jsonDecode(response.body);
//
//     var options = {
//       "key": "rzp_test_Sac9vjQk2vijSx",
//       "amount": data["amount"],
//       "order_id": data["orderId"],
//       "name": "Smart Tution Center",
//       "description": "Payment",
//       "prefill": {
//         "contact": "7667000989",
//         "email": "ravipratihast69@gmail.com",
//       },
//       'method': {
//         'upi': true,
//         'card': true,
//         'netbanking': true,
//         'wallet': true,
//         'emi': true,
//         'paylater': true,
//       }
//     };
//
//     razorpay.open(options);
//   }
//
//   void handleSuccess(PaymentSuccessResponse response) async {
//     await http.post(
//       Uri.parse("http://10.188.16.250:5000/api/auth/create-order"),
//           // "https://tution-app-4xvj.onrender.com/api/auth/verify-payment"),
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({
//         "razorpay_order_id": response.orderId,
//         "razorpay_payment_id": response.paymentId,
//         "razorpay_signature": response.signature,
//       }),
//     );
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Payment Success")),
//     );
//   }
//
//   void handleError(PaymentFailureResponse response) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(response.message ?? "Payment Failed")),
//     );
//   }
//
//   @override
//   void dispose() {
//     razorpay.clear();
//     amountController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Tution Payment")),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             TextField(
//               controller: amountController,
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(
//                 hintText: "Enter amount",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: createOrderAndPay,
//               child: const Text("Pay Now"),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:untitled/api.dart';

import '../PaymentDoneScreen/paymentDoneScreen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final TextEditingController amountController = TextEditingController();
  late Razorpay razorpay;

  @override
  void initState() {
    super.initState();

    razorpay = Razorpay();
    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handleSuccess);
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handleError);
  }

  Future<void> createOrderAndPay() async {
    final amount = int.tryParse(amountController.text.trim());

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter valid amount")),
      );
      return;
    }

    /// ✅ create-order API
    final response = await http.post(
      Uri.parse(RestApi.createOrder),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"amount": amount}),
    );

    final data = jsonDecode(response.body);

    var options = {
      "key": "rzp_test_Sac9vjQk2vijSx",
      "amount": data["order"]["amount"], // paise from backend
      "order_id": data["order"]["id"],
      "name": "Smart Tution Center",
      "description": "Payment",
      "prefill": {
        "contact": "7667000989",
        "email": "ravipratihast69@gmail.com",
      },
      "method": {
        "upi": true,
        "card": true,
        "netbanking": true,
        "wallet": true,
        "emi": true,
        "paylater": true,
      }
    };

    razorpay.open(options);
  }

  /// ✅ verify-payment API
  void handleSuccess(PaymentSuccessResponse response) async {
    await http.post(
      Uri.parse("https://tution-app-4xvj.onrender.com/api/auth/verify-payment"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "razorpay_order_id": response.orderId,
        "razorpay_payment_id": response.paymentId,
        "razorpay_signature": response.signature,
      }),

    );


    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Payment Success")),

    );
  }

  void handleError(PaymentFailureResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(response.message ?? "Payment Failed")),
    );
  }

  @override
  void dispose() {
    razorpay.clear();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tution Payment")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Enter amounth",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: createOrderAndPay,
              child: const Text("Pay Now"),
            )
          ],
        ),
      ),
    );
  }
}