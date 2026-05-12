import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/recipe_model.dart';
import '../services/api_service.dart';

// Controller مسؤول عن إدارة الحالة والمنطق باستخدام GetX
class RecipeController extends GetxController {
  final ApiService apiService;

  RecipeController({required this.apiService});

  final RxList<RecipeModel> recipes = <RecipeModel>[].obs;
  final RxList<RecipeModel> favorites = <RecipeModel>[].obs;

  // رقم بسيط لتحديث الواجهات التي تعتمد على حالة المفضلة أو اللغة
  final RxInt favoriteUpdateTick = 0.obs;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  final RxString searchQuery = ''.obs;
  final RxString selectedMealType = 'All'.obs;

  final List<String> mealTypes = [
    'All',
    'Breakfast',
    'Lunch',
    'Dinner',
    'Snack',
    'Dessert',
  ];

  @override
  void onInit() {
    super.onInit();
    fetchRecipes();
  }

  // قائمة الوصفات بعد البحث والفلترة
  List<RecipeModel> get filteredRecipes {
    final query = searchQuery.value.trim().toLowerCase();
    final meal = selectedMealType.value.toLowerCase();

    return recipes.where((recipe) {
      final matchesSearch = query.isEmpty ||
          recipe.name.toLowerCase().contains(query) ||
          recipe.cuisine.toLowerCase().contains(query) ||
          recipe.tags.join(' ').toLowerCase().contains(query);

      final matchesMeal = meal == 'all' ||
          recipe.mealType.map((e) => e.toLowerCase()).contains(meal);

      return matchesSearch && matchesMeal;
    }).toList();
  }

  // متوسط التقييمات لجميع الوصفات

  double get averageRating {
    if (recipes.isEmpty) {
      return 0;
    }

    final total = recipes.fold<double>(0, (sum, item) => sum + item.rating);
    return total / recipes.length;
  }

// جلب الوصفات من API وتحديث الحالة
  Future<void> fetchRecipes() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await apiService.fetchRecipes(limit: 50);
      recipes.assignAll(result);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<RecipeModel> getRecipeDetails(int id) async {
    // إذا كانت الوصفة موجودة في القائمة نعيدها مباشرة لتقليل طلبات API
    final localIndex = recipes.indexWhere((recipe) => recipe.id == id);
    if (localIndex != -1) {
      return recipes[localIndex];
    }

    try {
      return await apiService.getRecipeDetails(id);
    } catch (_) {
      final favIndex = favorites.indexWhere((recipe) => recipe.id == id);
      if (favIndex != -1) {
        return favorites[favIndex];
      }

      rethrow;
    }
  }

  bool isFavorite(int id) {
    return favorites.any((recipe) => recipe.id == id);
  }

// إضافة أو إزالة وصفة من المفضلة وتحديث الواجهات المتأثرة
  void toggleFavorite(RecipeModel recipe) {
    if (isFavorite(recipe.id)) {
      favorites.removeWhere((item) => item.id == recipe.id);
      Get.snackbar(
        'favorites'.tr,
        'favorite_removed'.tr,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    } else {
      favorites.add(recipe);
      Get.snackbar(
        'favorites'.tr,
        'favorite_added'.tr,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    }

    favoriteUpdateTick.value++;
  }

// تغيير نوع الوجبة وتحديث الوصفات المعروضة
  void changeMealType(String mealType) {
    selectedMealType.value = mealType;
  }

// التحقق مما إذا كانت اللغة الحالية هي العربية لتحديد اتجاه النص والعناصر
  bool get isArabic => Get.locale?.languageCode == 'ar';

// تبديل اللغة بين العربية والإنجليزية
  void toggleLanguage() {
    final nextLocale = isArabic ? const Locale('en') : const Locale('ar');
    Get.updateLocale(nextLocale);
    favoriteUpdateTick.value++;
  }

// تعيين لغة معينة وتحديث الواجهات المتأثرة
  void setLanguage(String languageCode) {
    Get.updateLocale(Locale(languageCode));
    favoriteUpdateTick.value++;
  }

// تحويل مستوى الصعوبة إلى نص قابل للعرض بناءً على اللغة الحالية
  String difficultyLabel(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return 'difficulty_easy'.tr;
      case 'medium':
        return 'difficulty_medium'.tr;
      case 'hard':
        return 'difficulty_hard'.tr;
      default:
        return difficulty;
    }
  }

// تحويل نوع الوجبة إلى نص قابل للعرض بناءً على اللغة الحالية
  String mealLabel(String mealType) {
    switch (mealType.toLowerCase()) {
      case 'breakfast':
        return 'breakfast'.tr;
      case 'lunch':
        return 'lunch'.tr;
      case 'dinner':
        return 'dinner'.tr;
      case 'snack':
        return 'snack'.tr;
      case 'dessert':
        return 'dessert'.tr;
      default:
        return 'all'.tr;
    }
  }
}
