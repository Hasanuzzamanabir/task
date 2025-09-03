import 'package:calmira_health/views/auth/otp_v.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5F6FF),
      body: SafeArea(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
SizedBox(height: 80),
          Image.asset('assets/icons/L.png',
          height:31,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 15.89),

          const Text(
            'Medicare',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'RobotoFlex',
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0D63D7),
            ),
          ),
          SizedBox(height: 80),
          const Text(
            'Forgot Password?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'RobotoFlex',
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Color(0xFF003049),
            ),
          ),  SizedBox(height: 20),
          Text(
            "Don't worry! Please enter the email \n address linked with your account.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontFamily:'RobotoFlex' ,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6E6E6E),
            ),
          ),
          const SizedBox(height: 40),


          const CustomTextField(
            hintText: 'abc@email.com',
            prefixIcon: Icons.email_outlined,
          ),
          const SizedBox(height: 24),
          CustomButton(
            text: 'Send',
            onPressed: () {
              Get.to(OtpV());
            },
          ),


        ],
      ),


      )),


    );
  }
}
