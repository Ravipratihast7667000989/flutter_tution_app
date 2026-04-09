import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

import '../../Services/Api Services/api_otp_service.dart';
import '../../Widgets/custom_button.dart';
import '../Change Password Screen/change_password_screen.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class OtpVerifyScreen extends StatefulWidget {
  final String email;

  OtpVerifyScreen({required this.email});

  @override
  _OtpVerifyScreenState createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  TextEditingController otpController = TextEditingController();

  bool isLoading = false;
  String message = "";

  Future<void> verifyOtpApi() async {
    final otp = otpController.text.trim();

    if (otp.isEmpty) {
      setState(() {
        message = "Please enter OTP";
      });
      return;
    }

    setState(() {
      isLoading = true;
      message = "";
    });

    try {
      final response = await http.post(
        Uri.parse("http://10.188.16.250:5000/api/auth/verify-otp"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "email": widget.email,
          "otp": otp,
        }),
      );

      final data = jsonDecode(response.body);

      setState(() {
        message = data["message"];
      });

      // ✅ success → navigate reset password
      if (response.statusCode == 200) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ResetPasswordScreen(
              email: widget.email,
            ),
          ),

        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Center(child: Center(child: Text('Otp Valid')))),
        );
      }
    } catch (e) {
      setState(() {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Center(child: Center(child: Text(' Otp Invalid !')))),
        );

      });
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }
  int seconds = 60;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  // mask email

  String maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;

    String name = parts[0];
    String domain = parts[1];

    if (name.length <= 4) {
      return '${name[0]}****@$domain';
    }

    String firstTwo = name.substring(0, 2);
    String lastTwo = name.substring(name.length - 2);

    return '$firstTwo******$lastTwo@$domain';
  }


  void startTimer() {
    seconds = 60;
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      if (seconds == 0) {
        t.cancel();
      } else {
        setState(() => seconds--);
      }
    });
  }
  String errorMessage = "";

  Future<void> verifyOtp() async {
    final otp = otpController.text.trim();

    if (otp.length != 4) {
      setState(() {
        errorMessage = "Please enter valid 6 digit OTP";
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = "";
    });

    try {
      final response = await http.post(
        Uri.parse("http://10.0.2.2:5000/api/verify-otp"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "email": widget.email,
          "otp": otp,
        }),
      );

      final data = jsonDecode(response.body);

      if (!mounted) return;

      if (response.statusCode == 200 && data["success"] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data["message"])),
        );

        // ✅ next screen navigation
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ResetPasswordScreen(
              email: widget.email,
            ),
          ),
        );
      } else {
        setState(() {
          errorMessage = data["message"] ?? "OTP verification failed";
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = "API Error: $e";
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }
  //
  // verifyOtp() async {
  //   var response = await ApiService.verifyOtp(widget.email, otpController.text);
  //
  //   if (response.statusCode == 200) {
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(
  //         builder: (_) => ChangePasswordScreen(email: widget.email),
  //       ),
  //     );
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text("Invalid OTP")),
  //     );
  //   }
  // }
  // Future<void> resendOtpApi() async {
  //   setState(() {
  //     isLoading = true;
  //     message = "";
  //   });
  //
  //   try {
  //     final response = await http.post(
  //       Uri.parse("http://localhost:5000/api/auth/resend-otp"),
  //       headers: {
  //         "Content-Type": "application/json",
  //       },
  //       body: jsonEncode({
  //         "email": widget.email,
  //       }),
  //     );
  //
  //     final data = jsonDecode(response.body);
  //
  //     setState(() {
  //       message = data["message"];
  //     });
  //
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text(data["message"])),
  //     );
  //   } catch (e) {
  //     setState(() {
  //       message = "Resend failed: $e";
  //     });
  //   }
  //
  //   setState(() {
  //     isLoading = false;
  //   });
  //   startTimer();
  // }

  Future<void> resendOtp() async {
    try {
      final response = await http.post(
        Uri.parse("http://10.188.16.250:5000/api/auth/resend-otp"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "email": widget.email,
        }),
      );

      final data = jsonDecode(response.body);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(child: Text(data["message"])),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Resend failed: $e"),
        ),
      );
    }
    startTimer();
  }

  // resendOtp() async {
  //   Future<void> resendOtpApi() async {
  //     setState(() {
  //       isLoading = true;
  //       message = "";
  //     });
  //
  //     try {
  //       final response = await http.post(
  //         Uri.parse("http://10.188.16.250:5000/api/auth/resend-otp"),
  //         headers: {
  //           "Content-Type": "application/json",
  //         },
  //         body: jsonEncode({
  //           "email": widget.email,
  //         }),
  //       );
  //
  //       final data = jsonDecode(response.body);
  //
  //       setState(() {
  //         message = data["message"];
  //       });
  //
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text(data["message"])),
  //       );
  //     } catch (e) {
  //       setState(() {
  //         message = "Resend failed: $e";
  //       });
  //     }
  //
  //     setState(() {
  //       isLoading = false;
  //     });
  //   }
  //   startTimer();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        leading: IconButton(
          onPressed: () {
            // action
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 26.sp),
        ),

      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            // Container(
            //   height: MediaQuery.of(context).size.height * .2,
            //   width: MediaQuery.of(context).size.width,
            //   decoration: BoxDecoration(
            //     image: DecorationImage(
            //       image: NetworkImage(
            //         "https://cdn-icons-png.flaticon.com/128/2165/2165061.png",
            //       ),
            //       fit: BoxFit.contain,
            //     ),
            //   ),
            // ),

            Text("Your OTP"),
            Text("Recevied Register E-mail address"),
            Text(maskEmail(widget.email)),
            SizedBox(height: 30.h,),

            // Text(widget.email),
          Pinput(
          controller: otpController,
          length: 6,
          ),
            SizedBox(height: 40.h,),
            CustomButton(
              onTap: ( )=>verifyOtpApi(),
                child: Text("Verify OTP",style: TextStyle(color: Colors.white),)),
            SizedBox(height: 20.h,),
            seconds == 0
                ? TextButton(onPressed: resendOtp, child: Text("Resend OTP"))
                : Text("Resend in $seconds sec"),

          ],
        ),
      ),
    );
  }
}


//
// import 'package:flutter/material.dart';
//
// class OtpScreen extends StatelessWidget {
//   final String email;
//
//   const OtpScreen({super.key, required this.email});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("OTP Verification"),
//       ),
//       body: Center(
//         child: Text(
//           "OTP sent to $email",
//           style: const TextStyle(fontSize: 18),
//         ),
//       ),
//     );
//   }
// }