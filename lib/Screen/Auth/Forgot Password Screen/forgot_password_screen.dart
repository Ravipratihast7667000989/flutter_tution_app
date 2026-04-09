import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:untitled/api.dart';
import '../../../Services/Api Services/api_otp_service.dart';
import '../../../Widgets/custom_button.dart';
import '../../../Widgets/custom_input_field.dart';
import '../../Verify OTP Screen/veriy_otp_screen.dart';

class ForgotEmailScreen extends StatefulWidget {
  @override
  _ForgotEmailScreenState createState() => _ForgotEmailScreenState();
}

class _ForgotEmailScreenState extends State<ForgotEmailScreen> {
  final TextEditingController emailController = TextEditingController();

  bool isLoading = false;
  String message = "";

  Future<void> sendOtpApi() async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      setState(() {
        message = "Please enter email";
      });
      return;
    }

    setState(() {
      isLoading = true;
      message = "";
    });

    try {
      final response = await http.post(
        Uri.parse(RestApi.sendOtp),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email}),
      );

      final data = jsonDecode(response.body);

      setState(() {
        message = data["message"];
      });

      // ✅ Success → automatic navigate OTP screen
      if (response.statusCode == 200) {
        setState(() {});
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => OtpVerifyScreen(email: email)),
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Center(child: Center(child: Text('Send Otp Register Email !')))),
        );
      }
    } catch (e) {
      setState(() {
        message = "API Error: $e";
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Center(child: Center(child: Text('Otp failed !')))),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  //
  //
  //
  // sendOtp() async {
  //   setState(() => loading = true);
  //   var res = await ApiService.sendOtp(emailController.text);
  //   setState(() => loading = false);
  //
  //   if (res['success']) {
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(
  //         builder: (_) => OtpVerifyScreen(email: emailController.text),
  //       ),
  //     );
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text(res['message'])),
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            // action
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 26.sp),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Send OTP",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
            ),
            Text(
              "Register E-Mail Address",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
            ),
            SizedBox(height: 30.h),
            CustomInputField(
              controller: emailController,
              readOnly: false,
              obscureText: false,
              label: 'Enter Register E-mail',
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 30.h),
            // isLoading
            //     ? const CircularProgressIndicator()
            //     : SizedBox(
            //         width: double.infinity,
            //         child: CustomButton(
            //           onTap: sendOtpApi,
            //           child: const Text("Send OTP",style: TextStyle(color: Colors.white),),
            //         ),
            //       ),
            CustomButton(
              onTap: isLoading ? null :sendOtpApi,
              child: isLoading
                  ? const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              )
                  : Text("Send OTP", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
//
// import '../../Verify OTP Screen/veriy_otp_screen.dart';
//
// class SendOtpScreen extends StatefulWidget {
//   const SendOtpScreen({super.key});
//
//   @override
//   State<SendOtpScreen> createState() => _SendOtpScreenState();
// }
//
// class _SendOtpScreenState extends State<SendOtpScreen> {
//   final TextEditingController emailController = TextEditingController();
//
//   bool isLoading = false;
//   String message = "";
//
//   Future<void> sendOtpApi() async {
//     final email = emailController.text.trim();
//
//     if (email.isEmpty) {
//       setState(() {
//         message = "Please enter email";
//       });
//       return;
//     }
//
//     setState(() {
//       isLoading = true;
//       message = "";
//     });
//
//     try {
//       final response = await http.post(
//         Uri.parse("http://10.188.16.250:5000/api/auth/send-otp"),
//         headers: {
//           "Content-Type": "application/json",
//         },
//         body: jsonEncode({
//           "email": email,
//         }),
//       );
//
//       final data = jsonDecode(response.body);
//
//       setState(() {
//         message = data["message"];
//       });
//
//       // ✅ Success → automatic navigate OTP screen
//       if (response.statusCode == 200) {
//         setState(() {
//
//         });
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => OtpVerifyScreen( email:email),
//           ),
//         );
//       }
//     } catch (e) {
//       setState(() {
//         message = "API Error: $e";
//       });
//     }
//
//     setState(() {
//       isLoading = false;
//     });
//   }
//
//   @override
//   void dispose() {
//     emailController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Forgot Password gg"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             TextField(
//               controller: emailController,
//               keyboardType: TextInputType.emailAddress,
//               decoration: const InputDecoration(
//                 hintText: "Enter Email",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             const SizedBox(height: 20),
//
//             isLoading
//                 ? const CircularProgressIndicator()
//                 : SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: sendOtpApi,
//                 child: const Text("Send OTP"),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             Text(message),
//           ],
//         ),
//       ),
//     );
//   }
// }
