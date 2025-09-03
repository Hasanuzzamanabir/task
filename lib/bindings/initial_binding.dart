import 'package:get/get.dart';
import '../services/api_services.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiService>(() => ApiService());
  }
}