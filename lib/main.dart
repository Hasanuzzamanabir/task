import 'package:calmira_health/bindings/home_binding.dart';
import 'package:calmira_health/views/auth/create_new.dart';
import 'package:calmira_health/views/auth/forget_password_view.dart';
import 'package:calmira_health/views/auth/home.dart';
import 'package:calmira_health/views/auth/login_view.dart';
import 'package:calmira_health/views/auth/otp_v.dart';
import 'package:calmira_health/views/auth/pass_change.dart';
import 'package:calmira_health/views/auth/signup_view.dart';
import 'package:calmira_health/views/auth/splash%20-screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'bindings/initial_binding.dart';
import 'bindings/login_binding.dart';


void main() {

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

      ),
      initialBinding: InitialBinding(),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const Splashscreen()),
        GetPage(name: '/login', page: () => const LoginScreen(), binding: LoginBinding()),
        GetPage(name: '/signupView', page: () => const SignupView()),
        GetPage(name: '/forgetPasswordView', page: () => const ForgetPasswordView()),
        GetPage(name: '/otpv', page: () => const OtpV()),
        GetPage(name: '/createNew', page: () => const CreateNew()),
        GetPage(name: '/passchange', page: () => PassChange()),
        GetPage(name: '/home', page: () => Home(), binding: HomeBinding()),
      ],
    );
  }
}

