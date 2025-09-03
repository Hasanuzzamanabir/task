// lib/bindings/home_binding.dart

import 'package:get/get.dart';
import '../controllers/auth/home_controller.dart'; // আপনার HomeController-এর সঠিক পাথ দিন

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}