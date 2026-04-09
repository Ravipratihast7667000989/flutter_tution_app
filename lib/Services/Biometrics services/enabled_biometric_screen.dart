// import 'package:flutter/material.dart';
// import 'package:untitled/Services/Biometrics%20services/biometric_service.dart';
// import 'package:untitled/Services/Biometrics%20services/stroge_services.dart';
//
// class EnabledBiometricScreen extends StatelessWidget {
//
//    EnabledBiometricScreen({super.key});
//   final biomtricesServices = BiometricService();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: ElevatedButton(
//           onPressed: ()async{
//             bool canUse = await biomtricesServices.canCheckBiometrics();
//             if(canUse){
//               bool authenticated = await biomtricesServices.authenticate();
//               if(authenticated){
//                 await StrogeServices.setBiometricEnable(true);
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text("Biometric Enabled"))
//                 );
//                 Navigator.pop(context);
//               }
//             }
//           },
//           child: Text("Enable Figngerprint")),
//     );
//   }
// }
