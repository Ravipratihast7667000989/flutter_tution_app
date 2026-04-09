import 'dart:convert';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/Screen/Auth/Forgot%20Password%20Screen/forgot_password_screen.dart';
import 'package:untitled/Screen/Auth/Registration%20Screen/registration_screen.dart';
import 'package:untitled/Screen/Dashboard%20Screen/dashboard_screen.dart';
import 'package:untitled/api.dart';
import '../../../Provider/auth_provider.dart';
import '../../../Provider/password_show_hide_provider.dart';
import '../../../Widgets/custom_button.dart';
import '../../../Widgets/custom_input_field.dart';
import '../../Verify OTP Screen/veriy_otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  late SharedPreferences prefs;
  bool isNotValidate = false;
  bool isLoading = false;
  bool isSelected = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    initSharedPrefs();
  }

    // duration: Duration(microseconds: 250),);
    // _scaleAnimation =Tween<double>(
    //     begin: 1.0,end: 1.4
    // ).animate(
    //   CurvedAnimation(
    //       parent: _controller,
    //       curve: Curves.easeOutBack),
    // );
  //   _rotationAnimation = Tween<double>(begin: 0,end: 0.05).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut),);
  // }
  // void _onLongPressStart(LongPressStartDetails details){
  //   _controller.forward();
  // }
  // void _onLongPressEnd(LongPressEndDetails details){
  //   _controller.reverse();
  // }
  // @override
  // void dispose() {
  //   // TODO: implement dispose
  //   _controller.dispose();
  //   super.dispose();
  // }

  void initSharedPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }

  void loginUser() async {
    if (emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
      setState(() => isLoading = true);
      var reqbody = {
        "email": emailController.text,
        "password": passwordController.text,
      };
      var response = await http.post(
        Uri.parse(RestApi.login),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(reqbody),
      );
      var jsonResponse = jsonDecode(response.body);
      if (response.statusCode == 200) {
        var myToken = jsonResponse['token'];
        prefs.setString('token', myToken);
        setState(() => isLoading = false);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DashboardScreen(token: myToken)),
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Center(child: Text('Login Sucessful !'))),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Center(child: Text('Login Fail !'))),
        );
        setState(() => isLoading = false);
      }
    } else {
      setState(() {
        setState(() {
          isNotValidate = true;
        });
      });
    }
  }



  late AnimationController _controller;
  late Animation<double>_scaleAnimation;
  late Animation<double> _rotationAnimation;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                'assets/login.json',
                height: 200.h,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 20.h),
              CustomInputField(
                controller: emailController,
                readOnly: false,
                obscureText: false,
                label: 'Enter E-Mail',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              Consumer<PasswordShowHideProvider>(
                builder: (context, provider, child) {
                  return CustomInputField(
                    controller: passwordController,
                    readOnly: false,
                    obscureText: provider.ispasswordVisible,
                    label: 'Enter Password',
                    keyboardType: null,
                    suffixIcon: IconButton(
                      icon: Icon(
                        provider.ispasswordVisible
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: provider.PasswordVisibility,
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),

              SizedBox(height: 30),
              CustomButton(
                // onTap: () {
                //   // Navigator.push(
                //   //   context,
                //   //   MaterialPageRoute(
                //   //     builder: (_) => DashboardScreen(token: null),
                //   //   ),
                //   // );
                // },
                onTap: isLoading ? null :loginUser,
                child: isLoading
                    ? Center(
                    child: LoadingAnimationWidget.staggeredDotsWave(
                      size: 20, color: Colors.white,
                    ))
                    : Text("Login", style: TextStyle(color: Colors.white)),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(width: 2.w),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => ForgotEmailScreen()),
                      );
                    },
                    child: Text(
                      'Forgot Password ?',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Not have a Account"),
                  SizedBox(width: 2.w),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RegistrationScreen()),
                      );
                    },
                    child: Text(
                      'Sign In',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.h,),
              AutoSizeText("Login With Biometrics"),
             IconButton(
               onPressed: () async {
                 await Provider.of<AuthViewModel>(context, listen: false).login();
                 await Provider.of<AuthViewModel>(context, listen: false)
                     .checkBiometricOnStart(context);
                 Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>DashboardScreen(token: "token"),),);
               },

               color: isSelected ? Colors.green:Colors.black,
               icon: Icon(Icons.fingerprint,size: 80.sp,),
             ),
            ],
          ),
        ),
      ),
    );
  }
}
