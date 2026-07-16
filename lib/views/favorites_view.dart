import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/recipe_controller.dart';
import '../widgets/app_empty_state.dart';
import '../widgets/recipe_card.dart';

class FavoritesView extends GetView<RecipeController> {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('favorites'.tr),
      ),
      body: Obx(() {
        if (controller.favorites.isEmpty) {
          return AppEmptyState(
            icon: Icons.favorite_border_rounded,
            title: 'no_favorites'.tr,
            subtitle: 'empty_favorites_desc'.tr,
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.favorites.length,
          itemBuilder: (context, index) {
            final recipe = controller.favorites[index];

            return RecipeCard(
              recipe: recipe,
              isFavorite: true,
              onFavoriteTap: () => controller.toggleFavorite(recipe),
            );
          },
        );
      }),
    );
  }
}
