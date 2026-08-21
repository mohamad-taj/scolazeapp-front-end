import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../../models/teacher_models/homework_model.dart';
import '../../services/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

// تحديث المودل لاستقبال subject_id
class TeacherSectionModel {
  final int assignmentId;
  final int sectionId;
  final String sectionName;
  final int subjectId; // <-- أضفنا هذا
  final String subject;

  TeacherSectionModel({
    required this.assignmentId,
    required this.sectionId,
    required this.sectionName,
    required this.subjectId, // <-- أضفنا هذا
    required this.subject,
  });

  factory TeacherSectionModel.fromJson(Map<String, dynamic> json) {
    return TeacherSectionModel(
      assignmentId: json['assignment_id'] ?? 0,
      sectionId: json['section_id'] ?? 0,
      sectionName: json['section_name'] ?? '',
      subjectId: json['subject_id'] ?? 0, // <-- أضفنا هذا
      subject: json['subject'] ?? '',
    );
  }
}

class HomeworkController extends GetxController {
  var isLoading = true.obs;
  var isUploading = false.obs;
  var isSectionsLoading = false.obs; 

  var homeworksList = <HomeworkModel>[].obs;
  var teacherSections = <TeacherSectionModel>[].obs; 
  
  var errorMessage = ''.obs;

  final dio = ApiService().dio;

  @override
  void onInit() {
    super.onInit();
    fetchHomeworks();
    _loadTeacherSections(); // استدعاء دالة جلب رقم الأستاذ
  }

  // دالة لجلب الـ ID من الذاكرة واستدعاء الشعب
  Future<void> _loadTeacherSections() async {
    final prefs = await SharedPreferences.getInstance();
    // جلب الرقم، وإذا كان المستخدم لم يسجل دخوله (للتجربة) سيعطي الرقم 1 افتراضياً
    int myId = prefs.getInt('user_id') ?? 1; 
    fetchTeacherSections(myId);
  }

  Future<void> fetchHomeworks() async {
    try {
      isLoading(true);
      errorMessage('');
      final response = await dio.get('teacher/homeworks');
      if (response.statusCode == 200 && response.data['homeworks'] != null) {
        List<dynamic> data = response.data['homeworks'];
        var tempList = data.map((json) => HomeworkModel.fromJson(json)).toList();
        tempList.sort((a, b) => b.id.compareTo(a.id));
        homeworksList.value = tempList;
      }
    } on DioException catch (e) {
      errorMessage.value = e.response?.data['message'] ?? 'فشل في جلب الواجبات';
    } catch (e) {
      errorMessage.value = 'حدث خطأ غير متوقع';
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchTeacherSections(int teacherId) async {
    try {
      isSectionsLoading(true);
      final response = await dio.get('teachers/$teacherId/sections');
      
      if (response.statusCode == 200 && response.data['sections'] != null) {
        List<dynamic> data = response.data['sections'];
        teacherSections.value = data.map((json) => TeacherSectionModel.fromJson(json)).toList();
      }
    } catch (e) {
      debugPrint('فشل في جلب صفوف الأستاذ: $e');
    } finally {
      isSectionsLoading(false);
    }
  }

  // التعديل هنا: نطلب sectionId و subjectId بدلاً من assignmentId
  Future<bool> addHomework({
    required String title,
    required String description,
    required String dueDate,
    required String priority,
    required int sectionId,
    required int subjectId,
  }) async {
    try {
      isUploading(true);

      // مطابقة مفاتيح الـ Backend تماماً
      Map<String, dynamic> dataMap = {
        'title': title,
        'description': description,
        'due_date': dueDate,
        'priority': priority,
        'section_id': sectionId,
        'subject_id': subjectId,
      };

      final response = await dio.post('homeworks', data: dataMap);

      if (response.statusCode == 200 || response.statusCode == 201) {
        await fetchHomeworks(); 
        Get.back(); 
        Get.snackbar('نجاح', response.data['message'] ?? 'تم إضافة الواجب بنجاح', backgroundColor: const Color(0xFF10B981), colorText: Colors.white, snackPosition: SnackPosition.BOTTOM);
        return true;
      }
      return false;
    } on DioException catch (e) {
      Get.snackbar('خطأ', e.response?.data['message'] ?? 'فشل في رفع الوظيفة', backgroundColor: Colors.redAccent, colorText: Colors.white, snackPosition: SnackPosition.BOTTOM);
      return false;
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ غير متوقع', backgroundColor: Colors.redAccent, colorText: Colors.white, snackPosition: SnackPosition.BOTTOM);
      return false;
    } finally {
      isUploading(false);
    }
  }
  // 4. حذف الواجب (DELETE)
  Future<void> deleteHomework(int id) async {
    try {
      // بناءً على مسارات الـ API لديك، غالباً الرابط هو:
      final response = await dio.delete('homeworks/$id');

      if (response.statusCode == 200) {
        // نحذفها من القائمة محلياً لتحديث الواجهة فوراً
        homeworksList.removeWhere((item) => item.id == id);
        
        Get.snackbar(
          'تم بنجاح', 
          response.data['message'] ?? 'تم حذف الوظيفة',
          backgroundColor: const Color(0xFFE11D48), 
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
        );
      }
    } on DioException catch (e) {
      Get.snackbar('خطأ', e.response?.data['message'] ?? 'فشل في حذف الوظيفة', backgroundColor: Colors.redAccent, colorText: Colors.white, snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ غير متوقع أثناء الحذف', backgroundColor: Colors.redAccent, colorText: Colors.white, snackPosition: SnackPosition.BOTTOM);
    }
  }
}