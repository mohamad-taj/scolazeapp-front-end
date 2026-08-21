import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/teacher_models/teacher_schedule_model.dart';
import '../../services/api_service.dart';
import '../../views/screens/login_screen.dart';

class TeacherScheduleController extends GetxController {
  var isLoading = true.obs;
  // هنا نستخدم قائمة (List) تفاعلية لتخزين عدة حصص
  var scheduleList = <TeacherScheduleModel>[].obs; 
  var errorMessage = ''.obs;

  final dio = ApiService().dio;

  @override
  void onInit() {
    super.onInit();
    // جلب الجدول تلقائياً عند فتح الشاشة
    fetchSchedule(); 
  }

  Future<void> fetchSchedule() async {
    try {
      isLoading(true);
      errorMessage(''); 
      
      // استدعاء رابط الجدول
      final response = await dio.get('teacher/schedule'); 
      
      if (response.statusCode == 200 && response.data['schedule'] != null) {
        // تحويل البيانات القادمة إلى قائمة من النماذج (Models)
        List<dynamic> data = response.data['schedule'];
        scheduleList.value = data.map((json) => TeacherScheduleModel.fromJson(json)).toList();
      } else {
        errorMessage.value = 'لم يتم العثور على جدول';
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        // حماية: إذا انتهت الجلسة، نطرده للوجن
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

  // دالة مساعدة للطوارئ (الخروج الإجباري)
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

