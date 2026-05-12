import 'package:get/get.dart';

import '../bindings/recipe_binding.dart';
import '../views/about_view.dart';
import '../views/details_view.dart';
import '../views/favorites_view.dart';
import '../views/home_view.dart';
import '../views/splash_view.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String details = '/details';
  static const String favorites = '/favorites';
  static const String about = '/about';
}

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: RecipeBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: RecipeBinding(),
    ),
    GetPage(
      name: AppRoutes.details,
      page: () => const DetailsView(),
      binding: RecipeBinding(),
    ),
    GetPage(
      name: AppRoutes.favorites,
      page: () => const FavoritesView(),
      binding: RecipeBinding(),
    ),
    GetPage(
      name: AppRoutes.about,
      page: () => const AboutView(),
      binding: RecipeBinding(),
    ),
  ];
}
