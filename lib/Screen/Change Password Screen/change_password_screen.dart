// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:untitled/Screen/Auth/Login%20Screen/login_scrren.dart';
// import 'package:untitled/Widgets/custom_input_field.dart';
// import '../../Widgets/custom_button.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
//
// class ChangePasswordScreen extends StatefulWidget {
//   final String email;
//   ChangePasswordScreen({required this.email});
//
//   @override
//   _ChangePasswordScreenState createState() => _ChangePasswordScreenState();
// }
//
// class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
//   // // TextEditingController passController = TextEditingController();
//   // // final TextEditingController confirmPassController = TextEditingController();
//   //
//   // bool obscureNew = true;
//   // bool obscureConfirm = true;
//   //
//    final _newPasswordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();
//    bool isLoading = false;
//    String errorMessage = "";
//
//    Future<void> changePassword() async {
//      final newPassword = _newPasswordController.text.trim();
//      final confirmPassword =
//      _confirmPasswordController.text.trim();
//
//      if (newPassword.isEmpty || confirmPassword.isEmpty) {
//        setState(() {
//          errorMessage = "Please fill all fields";
//        });
//        return;
//      }
//
//      if (newPassword != confirmPassword) {
//        setState(() {
//          errorMessage = "Passwords do not match";
//        });
//        return;
//      }
//
//      setState(() {
//        isLoading = true;
//        errorMessage = "";
//      });
//
//      try {
//        final response = await http.post(
//          Uri.parse("http://10.188.16.250:5000/api/auth/reset-password"),
//          headers: {
//            "Content-Type": "application/json",
//          },
//          body: jsonEncode({
//            "email": widget.email,
//            "newPassword": newPassword,
//            // "confirmPassword": confirmPassword,
//          }),
//        );
//
//        final data = jsonDecode(response.body);
//
//        if (!mounted) return;
//
//        if (response.statusCode == 200 &&
//            data["success"] == true) {
//          ScaffoldMessenger.of(context).showSnackBar(
//            SnackBar(content: Text(data["message"])),
//          );
//
//          // ✅ login screen navigation
//          Navigator.pushAndRemoveUntil(
//            context,
//            MaterialPageRoute(
//              builder: (_) => const LoginScreen(),
//            ),
//                (route) => false,
//          );
//        } else {
//          setState(() {
//            errorMessage =
//                data["message"] ?? "Password reset failed";
//          });
//        }
//      } catch (e) {
//        setState(() {
//          errorMessage = "API Error: $e";
//        });
//      } finally {
//        if (mounted) {
//          setState(() {
//            isLoading = false;
//          });
//        }
//      }
//    }
//
//    @override
//    void dispose() {
//      _newPasswordController.dispose();
//      _confirmPasswordController.dispose();
//      super.dispose();
//    }
//
//
//
//   // void _checkPassword() {
//   //   String newPass = _newPasswordController.text.trim();
//   //   String confirmPass = _confirmPasswordController.text.trim();
//   //
//   //   if (newPass.isEmpty || confirmPass.isEmpty) {
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(
//   //         content: Text("Please fill all fields"),
//   //         backgroundColor: Colors.red,
//   //       ),
//   //     );
//   //   } else if (newPass != confirmPass) {
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(
//   //         content: Text("Passwords do not match"),
//   //         backgroundColor: Colors.red,
//   //       ),
//   //     );
//   //   } else {
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(
//   //         content: Text("Password changed successfully"),
//   //         backgroundColor: Colors.green,
//   //       ),
//   //     );
//   //
//   //     // 🔥 Here call your API
//   //     // changePass() async {
//   //     //   var res = await ApiService.changePassword(
//   //     //       widget.email, _newPasswordController.text);
//   //     //
//   //     //   if (res['success']) {
//   //     //     ScaffoldMessenger.of(context).showSnackBar(
//   //     //       SnackBar(content: Text("Password Changed Successfully")),
//   //     //     );
//   //     //     Navigator.popUntil(context, (route) => route.isFirst);
//   //     //   }
//   //     // }
//   //   }
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.all(10.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             AutoSizeText(
//               "Create New password ",
//               style: TextStyle(fontSize: 25.sp, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 50.h),
//             CustomInputField(
//               controller: _newPasswordController,
//               readOnly: false,
//               obscureText: true,
//               label: 'Enter New Password',
//               keyboardType: null,
//             ),
//             SizedBox(height: 20.h),
//             CustomInputField(
//               controller: _confirmPasswordController,
//               readOnly: false,
//               obscureText: true,
//               label: 'Enter Confirm Password',
//               keyboardType: null,
//             ),
//             SizedBox(height: 20.h),
//             CustomButton(
//               child: Text(
//                 "Change Password",
//                 style: TextStyle(color: Colors.white),
//               ),
//               onTap: ()=>changePassword,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:untitled/Screen/Auth/Login%20Screen/login_scrren.dart';
import 'package:untitled/Widgets/custom_input_field.dart';
import 'package:untitled/Widgets/custom_text.dart';

import '../../Widgets/custom_button.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;

  const ResetPasswordScreen({
    super.key,
    required this.email,
  });

  @override
  State<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState
    extends State<ResetPasswordScreen> {
  final TextEditingController newPasswordController =
  TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();

  bool isLoading = false;
  String errorMessage = "";

  Future<void> changePassword() async {
    final newPassword = newPasswordController.text.trim();
    final confirmPassword =
    confirmPasswordController.text.trim();

    if (newPassword.isEmpty || confirmPassword.isEmpty) {
      setState(() {
        errorMessage = "Please fill all fields";
      });
      return;
    }

    if (newPassword != confirmPassword) {
      setState(() {
        errorMessage = "Passwords do not match";
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = "";
    });

    try {
      final response = await http.post(
        Uri.parse("http://10.188.16.250:5000/api/auth/reset-password"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "email": widget.email,
          "newPassword": newPassword,
          "confirmPassword": confirmPassword,
        }),
      );

      final data = jsonDecode(response.body);

      if (!mounted) return;

      if (response.statusCode == 200) {
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(content: Text(data["message"])),
        // );

        // ✅ login screen navigation
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (_) => const LoginScreen(),
          ),
              (route) => false,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Center(child: Center(child: Text('Password Changed Sucessfully!')))),
        );
      } else {
        setState(() {
          errorMessage =
              data["message"] ?? "Password reset failed";
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Center(child: Center(child: Text('Password Not Changed')))),
          );
        });
      }
    } catch (e) {
      setState(() {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Center(child: Center(child: Text('Password Not Changed')))),
        );
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Change Password"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomInputField(
              controller: newPasswordController,
                readOnly: false,
                obscureText: true,
                label: "Enter New password",
                keyboardType: TextInputType.name),
            const SizedBox(height: 20),

            CustomInputField(
                controller: confirmPasswordController,
                readOnly: false,
                obscureText: true,
                label: "Confirm Password",
                keyboardType: TextInputType.name),
            const SizedBox(height: 20),

            CustomButton(
              onTap: isLoading ? null :changePassword,
              child: isLoading
                  ? const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              )
                  : Text("Reset Password", style: TextStyle(color: Colors.white)),
            ),

            const SizedBox(height: 20),

            if (errorMessage.isNotEmpty)
              Text(
                errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }
}