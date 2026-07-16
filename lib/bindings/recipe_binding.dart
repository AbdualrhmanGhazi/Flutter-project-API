import 'package:get/get.dart';

import '../controllers/recipe_controller.dart';
import '../services/api_service.dart';

// Binding يجهز الـ Service والـ Controller قبل فتح الصفحات
class RecipeBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ApiService>()) {
      Get.lazyPut<ApiService>(() => ApiService(), fenix: true);
    }

    if (!Get.isRegistered<RecipeController>()) {
      Get.lazyPut<RecipeController>(
        () => RecipeController(apiService: Get.find<ApiService>()),
        fenix: true,
      );
    }
  }
}
