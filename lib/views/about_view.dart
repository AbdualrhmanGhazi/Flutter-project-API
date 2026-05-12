import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/recipe_controller.dart';
import '../theme/app_theme.dart';

class AboutView extends GetView<RecipeController> {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    final technologies = [
      'Flutter',
      'GetX',
      'HTTP',
      'REST API',
      'async / await',
      'Obx',
      'FutureBuilder',
      'Material 3',
      'Localization',
      'RTL Support',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('about'.tr),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primary, Color(0xFFFF8C42)],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              borderRadius: BorderRadius.circular(32),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 42,
                  backgroundColor: Colors.white24,
                  child: Icon(
                    Icons.restaurant_menu_rounded,
                    size: 46,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'app_name'.tr,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'student_project'.tr,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _buildCard(
            icon: Icons.info_rounded,
            title: 'project_info'.tr,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'project_description'.tr,
                  style: const TextStyle(height: 1.6, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                Text(
                  'data_note'.tr,
                  style: TextStyle(
                    height: 1.5,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _buildCard(
            icon: Icons.code_rounded,
            title: 'technologies'.tr,
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: technologies.map((tech) => Chip(label: Text(tech))).toList(),
            ),
          ),
          const SizedBox(height: 14),
          _buildCard(
            icon: Icons.api_rounded,
            title: 'api_used'.tr,
            child: const SelectableText(
              'https://dummyjson.com/recipes',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: AppTheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 14),
          _buildCard(
            icon: Icons.language_rounded,
            title: 'language_settings'.tr,
            child: Obx(() {
              // قراءة أي observable بسيط حتى يتم تحديث الواجهة عند تغيير اللغة.
              controller.favoriteUpdateTick.value;
              final languageCode = Get.locale?.languageCode ?? 'ar';

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'current_language'.tr,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  RadioListTile<String>(
                    value: 'ar',
                    groupValue: languageCode,
                    contentPadding: EdgeInsets.zero,
                    title: Text('arabic'.tr),
                    onChanged: (value) {
                      if (value != null) {
                        controller.setLanguage(value);
                        controller.favoriteUpdateTick.value++;
                      }
                    },
                  ),
                  RadioListTile<String>(
                    value: 'en',
                    groupValue: languageCode,
                    contentPadding: EdgeInsets.zero,
                    title: Text('english'.tr),
                    onChanged: (value) {
                      if (value != null) {
                        controller.setLanguage(value);
                        controller.favoriteUpdateTick.value++;
                      }
                    },
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        controller.toggleLanguage();
                        controller.favoriteUpdateTick.value++;
                      },
                      icon: const Icon(Icons.translate_rounded),
                      label: Text('switch_language'.tr),
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.06),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: AppTheme.primary.withOpacity(0.10),
                child: Icon(icon, color: AppTheme.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}
