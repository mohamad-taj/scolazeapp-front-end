import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scolaze/views/screens/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import '../services/api_service.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  final dio = ApiService().dio;

  // تسجيل الدخول الفعلي مع التحقق الصارم من الدور
  Future<bool> login(
    String username,
    String password,
    String selectedRole,
  ) async {
    try {
      isLoading.value = true;

      final response = await dio.post(
        'login',
        data: {'username': username, 'password': password},
      );

      if (response.statusCode == 200) {
        String apiRole = response.data['role'];

        // --- الحماية الصارمة (Strict Role Validation) ---
        String uiRoleForApi = selectedRole;
        if (selectedRole == 'counselor') {
          uiRoleForApi = 'supervisor';
        }

        if (apiRole != uiRoleForApi) {
          Get.snackbar(
            'خطأ في الصلاحيات',
            'عذراً، بيانات الدخول هذه لا تخص حساب: ${_getRoleNameInArabic(selectedRole)}',
            backgroundColor: Colors.redAccent.withValues(alpha: 0.8),
            colorText: Colors.white,
            duration: const Duration(seconds: 4),
          );
          return false;
        }

        // استخراج التوكن والـ ID من رد السيرفر
        String token = response.data['token'];
        int userId = response.data['user']['id'];

        // حفظ البيانات في الجهاز
        await _saveAuthData(token, apiRole, userId);

        return true;
      }
      return false;
    } on DioException catch (e) {
      String errorMessage = 'فشل تسجيل الدخول، تأكد من بياناتك.';
      if (e.response != null &&
          e.response?.data != null &&
          e.response?.data['message'] != null) {
        errorMessage = e.response?.data['message'];
      }

      Get.snackbar(
        'خطأ',
        errorMessage,
        backgroundColor: Colors.redAccent.withValues(alpha: 0.8),
        colorText: Colors.white,
      );
      return false;
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ غير متوقع');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  String _getRoleNameInArabic(String role) {
    if (role == 'student') return 'الطالب';
    if (role == 'teacher') return 'الأستاذ';
    if (role == 'counselor' || role == 'supervisor') return 'الإدارة';
    return role;
  }

  Future<void> _saveAuthData(String token, String role, int userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
    await prefs.setString('user_role', role);
    await prefs.setInt('user_id', userId);
  }

  Future<void> logout() async {
    try {
      isLoading.value = true;
      // إرسال طلب إلغاء التوكن للباك إند
      await dio.post('logout');
    } catch (e) {
      print('فشل الاتصال بالسيرفر عند تسجيل الخروج: $e');
    } finally {
      // مسح البيانات محلياً
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
      await prefs.remove('user_role');
      await prefs.remove('user_id');

      isLoading.value = false;

      // العودة لشاشة تسجيل الدخول ومسح كافة الشاشات السابقة من الـ Stack
      Get.offAll(() => const LoginScreen());

      Get.snackbar(
        'تنبيه',
        'تم تسجيل الخروج بنجاح',
        backgroundColor: const Color.fromARGB(
          255,
          188,
          85,
          216,
        ).withValues(alpha: 0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
