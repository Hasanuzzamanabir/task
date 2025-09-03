import 'package:calmira_health/views/auth/pass_change.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class CreateNew extends StatelessWidget {
  const CreateNew({super.key});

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
              'Create new password',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'RobotoFlex',
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Color(0xFF003049),
              ),
            ),  SizedBox(height: 20),
            Text(
              "Your new password must be unique from \n those previously used.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontFamily:'RobotoFlex' ,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6E6E6E),
              ),
            ),
            const SizedBox(height: 40),


            CustomTextField(
              hintText: 'Enter your password',
              prefixIcon: Icons.lock_outline,
              suffixIcon: IconButton(
                icon: Icon(
                  Icons.visibility_off_outlined,
                ),
                onPressed: () {

                },
              ),
            ),   const SizedBox(height: 16),


            CustomTextField(
              hintText: 'Confirm password',
              prefixIcon: Icons.lock_outline,
              suffixIcon: IconButton(
                icon: Icon(
                  Icons.visibility_off_outlined,
                ),
                onPressed: () {

                },
              ),
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: 'Save',
              onPressed: () {
                Get.to(PassChange());

              },
            ),


          ],
        ),


      )),




    );
  }
}
