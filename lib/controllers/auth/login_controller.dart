

import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../../services/api_services.dart';
import '../../views/auth/home.dart';

class LoginController extends GetxController {

  final ApiService _apiService = Get.find<ApiService>();


  final emailController = TextEditingController(text: "user@gmail.com");
  final passwordController = TextEditingController(text: "user123");


  var isLoading = false.obs;
  var isPasswordHidden = true.obs;
  var rememberMe = false.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void performLogin() async {
    // ইমেল ও পাসওয়ার্ড খালি কিনা তা চেক করা
    final String email = emailController.text.trim();
    final String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        "Input Error",
        "Email and password fields cannot be empty.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    try {

      isLoading.value = true;


      final result = await _apiService.login(email, password);

      // ফলাফল চেক করুন
      if (result != null) {
        // সফল হলে হোম পেজে নেভিগেট করুন এবং আগের সব রুট সরিয়ে দিন
        Get.offAllNamed('/home');
      } else {
        // ব্যর্থ হলে ব্যবহারকারীকে জানান
        Get.snackbar(
          "Login Failed",
          "Invalid credentials provided. Please try again.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.blueGrey,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // কোনো অপ্রত্যাশিত exception হলে ব্যবহারকারীকে জানান
      print("Login Controller Error: $e"); // ডিবাগিং এর জন্য কনসোলে প্রিন্ট করুন
      Get.snackbar(
        "System Error",
        "An unexpected error occurred. Please contact support.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      // সফল হোক বা ব্যর্থ, সবশেষে লোডিং স্টেট বন্ধ করুন
      isLoading.value = false;
    }
  }

  // কন্ট্রোলারটি যখন মেমোরি থেকে মুছে ফেলা হবে, তখন TextEditingController গুলোকেও ডিসপোজ করুন
  // এটি মেমোরি লিক প্রতিরোধ করে
  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}