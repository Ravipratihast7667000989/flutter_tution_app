// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'Provider/auth_provider.dart';
//
// class LoginScreen1 extends StatelessWidget {
//   const LoginScreen1({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () async {
//             await Provider.of<AuthViewModel>(context, listen: false).login();
//             await Provider.of<AuthViewModel>(context, listen: false)
//                 .checkBiometricOnStart(context);
//           },
//           child: const Text("Login"),
//         ),
//       ),
//     );
//   }
// }