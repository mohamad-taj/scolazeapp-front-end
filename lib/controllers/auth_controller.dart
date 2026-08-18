import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import '../services/api_service.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  final dio = ApiService().dio;

  // تسجيل الدخول الفعلي مع التحقق الصارم من الدور
  Future<bool> login(String username, String password, String selectedRole) async {
    try {
      isLoading.value = true;
      
      // ملاحظة: تأكد أن المسار هنا ('login') يطابق المسار الموجود في البوست مان
      final response = await dio.post('login', data: {
        'username': username,
        'password': password,
      });

      if (response.statusCode == 200) {
        String apiRole = response.data['role'];
        
        // --- الحماية الصارمة (Strict Role Validation) ---
        // توحيد المسميات للمقارنة (لأن الواجهة تستخدم counselor والسيرفر يستخدم supervisor)
        String uiRoleForApi = selectedRole;
        if (selectedRole == 'counselor') {
          uiRoleForApi = 'supervisor';
        }

        // مقارنة الدور المختار مع الدور القادم من السيرفر
        if (apiRole != uiRoleForApi) {
          Get.snackbar(
            'خطأ في الصلاحيات', 
            'عذراً، بيانات الدخول هذه لا تخص حساب: ${_getRoleNameInArabic(selectedRole)}',
            backgroundColor: Colors.redAccent.withValues(alpha: 0.8),
            colorText: Colors.white,
            duration: const Duration(seconds: 4),
          );
          return false; // نرفض الدخول ونوقف العملية
        }

        // إذا تطابق الدور وتمت الموافقة، نحفظ التوكن في الجهاز
        String token = response.data['token'];
        await _saveAuthData(token, apiRole);

        return true; // نجاح العملية
      }
      return false;
      
    } on DioException catch (e) {
      String errorMessage = 'فشل تسجيل الدخول، تأكد من بياناتك.';
      // محاولة جلب رسالة الخطأ القادمة من لارافيل إن وجدت
      if (e.response != null && e.response?.data != null && e.response?.data['message'] != null) {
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

  // دالة مساعدة لترجمة اسم الدور لعرضه في رسالة الخطأ
  String _getRoleNameInArabic(String role) {
    if (role == 'student') return 'الطالب';
    if (role == 'teacher') return 'الأستاذ';
    if (role == 'counselor' || role == 'supervisor') return 'الإدارة';
    return role;
  }

  // دالة داخلية لحفظ بيانات الجلسة في الجهاز
  Future<void> _saveAuthData(String token, String role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
    await prefs.setString('user_role', role);
  }

  // دالة تسجيل الخروج 
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('user_role');
    Get.snackbar('تنبيه', 'تم تسجيل الخروج بنجاح');
  }
}