import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:get/get.dart';
import 'package:scolaze/controllers/settings_controller.dart';
import 'package:scolaze/presentation/screens/splash_screen.dart';

import 'core/app_translations.dart';
import 'core/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // ضبط لون شريط النظام العلوي ليناسب هوية scolaze
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  Get.put(SettingsController());
  // تهيئة التاريخ وتوزيعات اللغة العربية
  initializeDateFormatting().then((_) {
    runApp(const ScolazeApp());
  });
}

class ScolazeApp extends StatelessWidget {
  const ScolazeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Scolaze',
      debugShowCheckedModeBanner: false,

      // إعدادات GetX للترجمة
      translations: AppTranslations(),
      locale: const Locale('ar', 'AE'), // اللغة الافتراضية
      fallbackLocale: const Locale('en', 'US'), // لغة الطوارئ

      // دعم اللغة العربية والاتجاه من اليمين إلى اليسار بشكل عام
      supportedLocales: const [
        Locale('ar', 'AE'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // دمج الثيم الذي أنشأناه مع خط Cairo
      theme: AppTheme.light.copyWith(
        textTheme: ThemeData.light().textTheme.apply(fontFamily: 'Cairo'),
      ),
      darkTheme: AppTheme.dark.copyWith(
        textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Cairo'),
      ),
      themeMode: ThemeMode.system, // يعتمد على جهاز المستخدم مبدئياً

      // نقطة البداية الموحدة للتطبيق
      home: const SplashScreen(),
    );
  }
}