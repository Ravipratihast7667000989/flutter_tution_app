import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/Provider/image_provider.dart';
import 'package:untitled/Provider/invoice_provider.dart';
import 'package:untitled/Provider/message_provider.dart';
import 'package:untitled/Provider/setting_provider.dart';
import 'package:untitled/Provider/theme_provider.dart';
import 'package:untitled/untils/app_theme.dart';
import 'Provider/Chat Provider/chat_provider.dart';
import 'Provider/Fetch All Users Provider/fetch_all_users_provider.dart';
import 'Provider/auth_provider.dart';
import 'Provider/connectivity_provider.dart';
import 'Provider/datePicker_provider.dart';
import 'Provider/password_show_hide_provider.dart';
import 'Provider/register_provider.dart';
import 'Screen/Auth/Login Screen/login_scrren.dart';
import 'Screen/Billing Payment Screen/billing_payment_screen.dart';
import 'Screen/Dashboard Screen/dashboard_screen.dart';
import 'Screen/Home Work Screen/home_work_screen.dart';
import 'Screen/Payment Screen/payment_screen.dart';
import 'Screen/Splash Screen/splash_screen.dart';
import 'Screen/Student Account Screen/student_account_screen.dart';
import 'Services/Biometrics services/LoginScreen.dart';
import 'home1.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatViewModel()),
        ChangeNotifierProvider(create: (_) => FetchAllUsersProvider()),
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => ImagePickerViewModel()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => PasswordShowHideProvider()),
        ChangeNotifierProvider(create: (_) => SettingProvider()),
        ChangeNotifierProvider(create: (_) => InvoiceProvider()),
        ChangeNotifierProvider(create: (_) => DatepickerProvider()),
        ChangeNotifierProvider(create: (_) => NetworkViewModel()),
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider(create: (_) => RegistrationProvider()),
        // ChangeNotifierProvider(
        //   create: (_) => ProfileProvider(),
        // ),
        // ChangeNotifierProvider(create: (_) => ProfileViewModel()),
      ],
      child: MyApp(token: prefs.getString('token')),
    ),
  );
}

class MyApp extends StatelessWidget {
  final token;
  const MyApp({super.key, required this.token});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return ScreenUtilInit(
          designSize: Size(360, 690),
          minTextAdapt: true,
          splitScreenMode: true,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: provider.isDark ? AppTheme.darkTheme : AppTheme.lightTheme,
            // home: StudentAttendanceScreen(),
            home: token == null || token.isEmpty
                ? const LoginScreen()
                : DashboardScreen(token: token),

            //     home: ChangePasswordScreen(email: 'ravi@gmail.com',),
          ),
        );
      },
    );
  }
}


//
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:untitled/login1.dart';
// import 'Provider/auth_provider.dart';
// import 'home1.dart';
//
// void main() {
//   runApp(
//     ChangeNotifierProvider(
//       create: (_) => AuthViewModel(),
//       child: const MyApp(),
//     ),
//   );
// }
//
// class MyApp extends StatefulWidget {
//   const MyApp({super.key});
//
//   @override
//   State<MyApp> createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp> {
//
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() {
//       Provider.of<AuthViewModel>(context, listen: false)
//           .checkBiometricOnStart(context);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Consumer<AuthViewModel>(
//         builder: (context, auth, child) {
//           if (auth.isAuthenticated) {
//             return const HomeScreen();
//           } else {
//             return const LoginScreen1();
//           }
//         },
//       ),
//     );
//   }
// }