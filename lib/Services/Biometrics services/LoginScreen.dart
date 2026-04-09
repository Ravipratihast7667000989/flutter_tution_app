// import 'package:flutter/material.dart';
// import 'package:untitled/Screen/Auth/Login%20Screen/login_scrren.dart';
// import 'package:untitled/Screen/Dashboard%20Screen/dashboard_screen.dart';
// import 'package:untitled/Services/Biometrics%20services/biometric_service.dart';
// import 'package:untitled/Services/Biometrics%20services/stroge_services.dart';
//
// class LoginBiometricScreeen extends StatefulWidget {
//   const LoginBiometricScreeen({super.key});
//
//   @override
//   State<LoginBiometricScreeen> createState() => _LoginBiometricScreeenState();
// }
//
// class _LoginBiometricScreeenState extends State<LoginBiometricScreeen> {
//
//   final biometricsServices = BiometricService();
//   @override
//   void initState() {
//     super.initState();
//     checkBiometric();
//   }
//   Future<void> checkBiometric()async{
//     bool isEnabled = await StrogeServices.isBiometricEnabled();
//     if(isEnabled){
//       bool authenticated = await biometricsServices.authenticate();
//       if(authenticated){
//         Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen(),),);
//       }else{
//         Future.delayed(Duration(seconds: 1),(){
//           checkBiometric();
//         });
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Text("Aurhenticatedb"),
//       ),
//
//     );
//   }
// }
