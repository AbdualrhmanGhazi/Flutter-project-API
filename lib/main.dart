import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

import 'localization/app_translations.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SmartRecipesApp());
}

class SmartRecipesApp extends StatelessWidget {
  const SmartRecipesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Recipes',
      theme: AppTheme.lightTheme,

      // إعدادات الترجمة باستخدام GetX
      translations: AppTranslations(),
      locale: const Locale('ar'), // اللغة الافتراضية: العربية
      fallbackLocale: const Locale('en'),
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],

      // ضمان اتجاه RTL عند العربية و LTR عند الإنجليزية
      builder: (context, child) {
        final locale = Get.locale ?? const Locale('ar');
        return Directionality(
          textDirection: locale.languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        );
      },

      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
      defaultTransition: Transition.cupertino,
    );
  }
}
