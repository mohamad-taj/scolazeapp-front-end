import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsController extends GetxController {
  // متغيرات لمراقبة الحالة الحالية (نستخدم obs لتتحدث الواجهة فوراً)
  var isDarkMode = false.obs;
  var currentLanguage = 'ar'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSettings(); // تحميل الإعدادات بمجرد تشغيل المتحكم
  }

  // دالة لجلب الإعدادات من الذاكرة عند فتح التطبيق
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    
    // جلب القيم المحفوظة، وإذا لم تكن موجودة نضع قيماً افتراضية (عربي وفاتح)
    isDarkMode.value = prefs.getBool('isDarkMode') ?? false;
    currentLanguage.value = prefs.getString('language') ?? 'ar';

    // تطبيق الإعدادات فوراً على التطبيق
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
    Get.updateLocale(Locale(currentLanguage.value));
  }

  // دالة تبديل الثيم (تُربط بزر الواجهة)
  Future<void> toggleTheme() async {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
    
    // حفظ الخيار الجديد في الذاكرة
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDarkMode.value);
  }

  // دالة تبديل اللغة (تُربط بزر الواجهة)
  Future<void> toggleLanguage() async {
    currentLanguage.value = currentLanguage.value == 'ar' ? 'en' : 'ar';
    Get.updateLocale(Locale(currentLanguage.value));
    
    // حفظ الخيار الجديد في الذاكرة
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', currentLanguage.value);
  }
}