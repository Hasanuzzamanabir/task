// lib/screens/login_screen.dart

import 'package:calmira_health/views/auth/forget_password_view.dart';
import 'package:calmira_health/views/auth/home.dart';
import 'package:calmira_health/views/auth/signup_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';


import '../../controllers/auth/login_controller.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/social_loginbutton.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final LoginController controller = Get.put(LoginController());

    return Scaffold(
      backgroundColor: const Color(0xFFE5F6FF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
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
                  'Welcome back',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily:'Montserrat' ,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6E6E6E),
                  ),
                ),
                const SizedBox(height: 40),


                CustomTextField(
                  controller: controller.emailController,
                  hintText: 'abc@email.com',
                  prefixIcon: Icons.email_outlined,
                ),
                const SizedBox(height: 16),


                Obx(() => CustomTextField(
                  controller: controller.passwordController,
                  hintText: 'Enter your password',
                  prefixIcon: Icons.lock_outline,
                  obscureText: controller.isPasswordHidden.value,
                  suffixIcon: IconButton(
                    icon: Icon(
                      controller.isPasswordHidden.value
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: Colors.grey.shade500,
                    ),
                    onPressed: () {
                      controller.isPasswordHidden.value =
                      !controller.isPasswordHidden.value;
                    },
                  ),
                )),
                const SizedBox(height: 24),

                Obx(() {
                  return controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : SizedBox(
                    width: double.infinity,
                    child:   CustomButton(
                      text: 'Log in',
                      onPressed: controller.performLogin,
                    ),
                  );
                }),


                const SizedBox(height: 24),


                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Obx(() => Transform.scale(
                          scale: 0.8,
                          child: Switch(
                            value: controller.rememberMe.value,
                            onChanged: (value) {
                              controller.rememberMe.value = value;
                            },

                            activeTrackColor: Colors.blue,
                            activeColor: const Color(0xFFFFFFFF),
                          ),
                        )),
                        const Text('Remember Me'),
                      ],
                    ),
                    TextButton(
                      onPressed: () {
                        Get.to(ForgetPasswordView());
                      },
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(color: Color(0xFFFF6457)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),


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
                const SizedBox(height: 40),


                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('New To Medicare? ', style: TextStyle(color: Colors.grey.shade700)),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(
                          color: Color(0xFF0D63D7),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}