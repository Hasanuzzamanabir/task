import 'package:calmira_health/views/auth/login_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import 'otp_v.dart';

class PassChange extends StatelessWidget {
  const PassChange({super.key});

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
            Image.asset('assets/icons/mark2.png',
              height:152,
              width: 152,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 23),
            const Text(
              'Password Change!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'RobotoFlex',
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Color(0xFF003049),
              ),
            ),  SizedBox(height: 20),
            Text(
              "Your password has been changed \n successfully..",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontFamily:'RobotoFlex' ,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6E6E6E),
              ),
            ),
            const SizedBox(height: 30),


            CustomButton(
              text: 'Back to Login',
              onPressed: () {
                Get.to(LoginScreen());
              },
            ),


          ],
        ),


      )),


    );
  }
}
