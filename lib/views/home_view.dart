import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/recipe_controller.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../widgets/app_empty_state.dart';
import '../widgets/app_search_bar.dart';
import '../widgets/recipe_card.dart';
import '../widgets/section_title.dart';
import '../widgets/stat_card.dart';

class HomeView extends GetView<RecipeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.fetchRecipes,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _buildHeader(context)),
              SliverToBoxAdapter(child: _buildBody(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primary, Color(0xFFFF8C42)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withOpacity(0.22),
            blurRadius: 28,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.18),
                child: const Icon(
                  Icons.restaurant_menu_rounded,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'app_name'.tr,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 24,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'language'.tr,
                onPressed: controller.toggleLanguage,
                icon: const Icon(Icons.translate_rounded, color: Colors.white),
              ),
              IconButton(
                onPressed: () => Get.toNamed(AppRoutes.favorites),
                icon: const Icon(Icons.favorite_rounded, color: Colors.white),
              ),
              IconButton(
                onPressed: () => Get.toNamed(AppRoutes.about),
                icon:
                    const Icon(Icons.info_outline_rounded, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              'discover_meals'.tr,
              style: TextStyle(
                color: Colors.white.withOpacity(0.92),
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 18),
          AppSearchBar(
            onChanged: (value) => controller.searchQuery.value = value,
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.58,
          child: const Center(child: CircularProgressIndicator()),
        );
      }

      if (controller.errorMessage.value.isNotEmpty) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.58,
          child: AppEmptyState(
            icon: Icons.wifi_off_rounded,
            title: 'error_loading'.tr,
            subtitle: controller.errorMessage.value,
            buttonText: 'try_again'.tr,
            onPressed: controller.fetchRecipes,
          ),
        );
      }

      final recipes = controller.filteredRecipes;

      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SectionTitle(title: 'quick_stats'.tr),
            const SizedBox(height: 12),
            Row(
              children: [
                StatCard(
                  title: 'total_recipes'.tr,
                  value: controller.recipes.length.toString(),
                  icon: Icons.menu_book_rounded,
                  color: AppTheme.primary,
                ),
                const SizedBox(width: 12),
                StatCard(
                  title: 'favorite_recipes'.tr,
                  value: controller.favorites.length.toString(),
                  icon: Icons.favorite_rounded,
                  color: Colors.red,
                ),
                const SizedBox(width: 12),
                StatCard(
                  title: 'avg_rating'.tr,
                  value: controller.averageRating.toStringAsFixed(1),
                  icon: Icons.star_rounded,
                  color: Colors.amber.shade700,
                ),
              ],
            ),
            const SizedBox(height: 22),
            _buildFilterChips(),
            const SizedBox(height: 18),
            SectionTitle(title: 'popular_recipes'.tr),
            const SizedBox(height: 12),
            if (recipes.isEmpty)
              SizedBox(
                height: 260,
                child: AppEmptyState(
                  icon: Icons.search_off_rounded,
                  title: 'no_results'.tr,
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recipes.length,
                itemBuilder: (context, index) {
                  final recipe = recipes[index];

                  return RecipeCard(
                    recipe: recipe,
                    isFavorite: controller.isFavorite(recipe.id),
                    onFavoriteTap: () => controller.toggleFavorite(recipe),
                  );
                },
              ),
          ],
        ),
      );
    });
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 48,
      child: Obx(() {
        // Get the currently selected meal type from the controller
        final selectedMeal = controller.selectedMealType.value;

        return ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: controller.mealTypes.length,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (context, index) {
            final meal = controller.mealTypes[index];
            final isSelected = selectedMeal == meal;

            return ChoiceChip(
              selected: isSelected,
              label: Text(
                controller.mealLabel(meal),
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: isSelected ? AppTheme.primary : Colors.grey.shade800,
                ),
              ),
              onSelected: (_) => controller.changeMealType(meal),
            );
          },
        );
      }),
    );
  }
}
