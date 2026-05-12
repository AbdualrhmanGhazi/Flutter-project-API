import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/recipe_controller.dart';
import '../models/recipe_model.dart';
import '../theme/app_theme.dart';
import '../widgets/info_pill.dart';
import '../widgets/recipe_image.dart';
import '../widgets/section_title.dart';

class DetailsView extends GetView<RecipeController> {
  const DetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final int id = Get.arguments as int;

    return Scaffold(
      body: FutureBuilder<RecipeModel>(
        future: controller.getRecipeDetails(id),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  '${'error_loading'.tr}\n${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          if (!snapshot.hasData) {
            return Center(child: Text('no_data'.tr));
          }

          final recipe = snapshot.data!;

          return CustomScrollView(
            slivers: [
              _buildAppBar(recipe),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTitle(recipe),
                      const SizedBox(height: 18),
                      _buildInfoPills(recipe),
                      const SizedBox(height: 22),
                      _buildViewOnlyNote(),
                      const SizedBox(height: 26),
                      SectionTitle(title: 'ingredients'.tr),
                      const SizedBox(height: 12),
                      _buildIngredients(recipe),
                      const SizedBox(height: 26),
                      SectionTitle(title: 'instructions'.tr),
                      const SizedBox(height: 12),
                      _buildInstructions(recipe),
                      const SizedBox(height: 32),
                      _buildFavoriteAction(recipe),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  SliverAppBar _buildAppBar(RecipeModel recipe) {
    return SliverAppBar(
      expandedHeight: 340,
      pinned: true,
      backgroundColor: AppTheme.background,
      title: Text('details'.tr),
      actions: [
        Obx(() {
          controller.favoriteUpdateTick.value;
          final isFavorite = controller.isFavorite(recipe.id);

          return IconButton(
            onPressed: () => controller.toggleFavorite(recipe),
            icon: Icon(
              isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: Colors.red,
            ),
          );
        }),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: 'recipe-image-${recipe.id}',
              child: RecipeImage(
                imageUrl: recipe.image,
                height: 340,
                width: double.infinity,
                borderRadius: BorderRadius.zero,
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.45),
                    Colors.transparent,
                    Colors.black.withOpacity(0.18),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(RecipeModel recipe) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          recipe.name,
          style: const TextStyle(
            fontSize: 29,
            fontWeight: FontWeight.w900,
            height: 1.12,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '${recipe.cuisine} • ${controller.difficultyLabel(recipe.difficulty)}',
          style: TextStyle(
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoPills(RecipeModel recipe) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        InfoPill(
          icon: Icons.star_rounded,
          label: '${recipe.rating.toStringAsFixed(1)} ${'rating'.tr}',
          color: Colors.amber.shade800,
        ),
        InfoPill(
          icon: Icons.timer_rounded,
          label: '${recipe.prepTimeMinutes} ${'minutes'.tr} ${'prep'.tr}',
          color: Colors.blue,
        ),
        InfoPill(
          icon: Icons.local_fire_department_rounded,
          label: '${recipe.cookTimeMinutes} ${'minutes'.tr} ${'cook'.tr}',
          color: Colors.deepOrange,
        ),
        InfoPill(
          icon: Icons.people_alt_rounded,
          label: '${recipe.servings} ${'servings'.tr}',
          color: Colors.green,
        ),
        InfoPill(
          icon: Icons.bolt_rounded,
          label: '${recipe.caloriesPerServing} ${'calories'.tr}',
          color: Colors.purple,
        ),
      ],
    );
  }

  Widget _buildViewOnlyNote() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.primary.withOpacity(0.18)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline_rounded, color: AppTheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'view_only_note'.tr,
              style: const TextStyle(
                height: 1.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.darkText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredients(RecipeModel recipe) {
    if (recipe.ingredients.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Text(
          'no_data'.tr,
          style: TextStyle(
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
    }

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: recipe.ingredients.map((ingredient) {
        return Container(
          constraints: const BoxConstraints(maxWidth: 330),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.035),
                blurRadius: 14,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                size: 18,
                color: AppTheme.primary,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  ingredient,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppTheme.darkText,
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                    height: 1.25,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildInstructions(RecipeModel recipe) {
    if (recipe.instructions.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Text(
          'no_data'.tr,
          style: TextStyle(
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
    }

    return Column(
      children: List.generate(recipe.instructions.length, (index) {
        final instruction = recipe.instructions[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor: AppTheme.primary.withOpacity(0.12),
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: AppTheme.primary,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  instruction,
                  style: const TextStyle(
                    height: 1.55,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildFavoriteAction(RecipeModel recipe) {
    return Obx(() {
      controller.favoriteUpdateTick.value;
      final isFavorite = controller.isFavorite(recipe.id);

      return SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton.icon(
          onPressed: () => controller.toggleFavorite(recipe),
          icon: Icon(
            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          ),
          label: Text(
            isFavorite ? 'remove_from_favorites'.tr : 'add_to_favorites'.tr,
          ),
        ),
      );
    });
  }
}
