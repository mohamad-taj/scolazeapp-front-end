import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:scolaze/views/screens/login_screen.dart';
import 'package:scolaze/views/screens/studentsApp/HomeScreen/student_home_screen.dart';
import 'package:scolaze/views/screens/teachersApp/teacher_main_shell.dart';
import 'package:scolaze/views/screens/mouajehApp/mouajeh_main_shell.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    // انتظار لمدة ثانيتين لعرض الشعار (Splash) قبل التوجيه
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');
    final role = prefs.getString('user_role');

    if (token != null && role != null) {
      // إذا كان التوكن موجوداً، يتم توجيه المستخدم حسب دوره مباشرة
      _routeToHome(role);
    } else {
      // التوجيه الفعلي لشاشة تسجيل الدخول إذا لم يكن هناك توكن
      Get.offAll(() => const LoginScreen());
    }
  }

  void _routeToHome(String role) {
    switch (role) {
      case 'student':
        Get.offAll(() => const StudentsHomeScreen());
        break;
      case 'teacher':
        Get.offAll(() => const TeacherMainShell());
        break;
      case 'supervisor': // <-- التعديل هنا: استخدام كلمة supervisor التي يرسلها الباك إند
        Get.offAll(() => const MouajehMainNavigation());
        break;
      case 'parent':
        // مؤقتاً نعيده للوجن حتى نبرمج واجهة الأهل
        Get.snackbar('مرحباً', 'سيتم تجهيز واجهة الأهل قريباً');
        Get.offAll(() => const LoginScreen());
        break;
      default:
        Get.offAll(() => const LoginScreen());
    }
  }
}
