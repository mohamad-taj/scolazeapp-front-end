import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/teacher_models/teacher_profile_model.dart';
import '../../services/api_service.dart';
import '../../views/screens/login_screen.dart'; // تأكد من صحة مسار صفحة اللوجن

class TeacherProfileController extends GetxController {
  var isLoading = true.obs;
  var profile = Rxn<TeacherProfileModel>(); 
  var errorMessage = ''.obs;

  final dio = ApiService().dio;

  @override
  void onInit() {
    super.onInit();
    fetchProfile(); 
  }

  Future<void> fetchProfile() async {
    try {
      isLoading(true);
      errorMessage(''); 
      
      final response = await dio.get('me'); 
      
      if (response.statusCode == 200 && response.data['profile'] != null) {
        profile.value = TeacherProfileModel.fromJson(response.data['profile']);
      } else {
        errorMessage.value = 'لم يتم العثور على بيانات';
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        // السيرفر رفض التوكن، نقوم بالخروج الإجباري فوراً
        await forceLogout();
        return;
      }
      errorMessage.value = e.response?.data['message'] ?? 'فشل في الاتصال بالخادم';
    } catch (e) {
      errorMessage.value = 'حدث خطأ. قد تكون الجلسة غير صالحة.';
    } finally {
      isLoading(false); 
    }
  }

  // دالة طوارئ لمسح التوكن التالف والعودة للوجن
  Future<void> forceLogout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('user_role');
    
    Get.offAll(() => const LoginScreen());
    Get.snackbar(
      'تنبيه', 
      'انتهت صلاحية الجلسة، يرجى تسجيل الدخول مجدداً',
      duration: const Duration(seconds: 4),
    );
  }
}