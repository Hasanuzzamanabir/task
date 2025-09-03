import 'package:calmira_health/views/auth/login_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/social_loginbutton.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5F6FF),
      body: SafeArea(child: SingleChildScrollView(


        child: Padding(padding:  const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 80),

              const Text(
                'Medicare',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'RobotoFlex',
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D63D7),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Create An Account',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontFamily:'Montserrat' ,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6E6E6E),
                ),
              ),
              const SizedBox(height: 40),
              const CustomTextField(
                hintText: 'User name',
                prefixIcon: Icons.person,
              ),
              const SizedBox(height: 16),


              CustomTextField(
                hintText: 'abc@email.com',
                prefixIcon: Icons.email_outlined,

              ),
              const SizedBox(height: 16),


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
                text: 'Sign Up',
                onPressed: () {
Get.to(LoginScreen());
                },
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Text('Or', style: TextStyle(color: Colors.grey.shade600,fontSize: 20)),
                ],
              ),
              const SizedBox(height: 30),


              SocialLoginButton(
                text: 'Log in with Google',
                icon: Image.asset('assets/icons/Google.png'), onPressed: () {  },
              ),
              const SizedBox(height: 16),
              SocialLoginButton(
                text: 'Log in with Apple',
                icon: Image.asset('assets/icons/appl.png'), onPressed: () {  },
              ),
              const SizedBox(height: 112),




            ],


          ),
      )),








    ));
  }
}
