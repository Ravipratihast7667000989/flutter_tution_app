// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../Provider/connectivity_provider.dart';
//
// class NoInternetScreen extends StatelessWidget {
//   const NoInternetScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.wifi_off, size: 80),
//             const SizedBox(height: 16),
//             const Text('No Internet Connection'),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 context.read<NetworkViewModel>().checkInternet();
//               },
//               child: const Text('Retry'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
