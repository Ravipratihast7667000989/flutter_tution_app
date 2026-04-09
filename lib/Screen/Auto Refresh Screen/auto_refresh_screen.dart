// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:untitled/Screen/Splash%20Screen/splash_screen.dart';
// import '../../Provider/connectivity_provider.dart';
// import '../No Internet Screen/no_internet_screen.dart';
//
//
// class RootView extends StatelessWidget {
//   const RootView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<InternetViewModel>(
//       builder: (context, vm, _) {
//         return AnimatedSwitcher(
//           duration: const Duration(milliseconds: 300),
//           child: vm.isConnected
//               ? const SplashScreen()
//               : const NoInternetView(),
//         );
//       },
//     );
//   }
// }
