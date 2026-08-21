import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/api_service.dart';
import '../../models/teacher_models/my_students_model.dart'; 

class MyStudentsController extends GetxController {
  final dio = ApiService().dio;

  // متغيرات الشاشة الأولى (الشعب)
  var isSectionsLoading = true.obs;
  var teacherName = ''.obs;
  var allSections = <StudentSectionModel>[].obs;
  var filteredSections = <StudentSectionModel>[].obs;
  var sectionsErrorMessage = ''.obs;

  // متغيرات الشاشة الثانية (الطلاب)
  var isStudentsLoading = false.obs;
  var sectionStudents = <RealStudentModel>[].obs;
  var studentsErrorMessage = ''.obs;

  // متغيرات الشاشة الثالثة (الرسائل)
  var isMessagesLoading = false.obs;
  var isSending = false.obs;
  var sentMessages = <SentMessageModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadTeacherSections();
  }

  Future<void> _loadTeacherSections() async {
    final prefs = await SharedPreferences.getInstance();
    int myId = prefs.getInt('user_id') ?? 1; 
    fetchSections(myId);
  }

  Future<void> fetchSections(int teacherId) async {
    try {
      isSectionsLoading(true);
      sectionsErrorMessage('');
      final response = await dio.get('teachers/$teacherId/sections');
      if (response.statusCode == 200) {
        teacherName.value = response.data['teacher'] ?? 'الأستاذ';
        if (response.data['sections'] != null) {
          List<dynamic> data = response.data['sections'];
          var tempList = data.map((json) => StudentSectionModel.fromJson(json)).toList();
          allSections.value = tempList;
          filteredSections.value = tempList;
        }
      }
    } on DioException catch (e) {
      sectionsErrorMessage.value = e.response?.data['message'] ?? 'فشل في جلب البيانات';
    } catch (e) {
      sectionsErrorMessage.value = 'حدث خطأ غير متوقع';
    } finally {
      isSectionsLoading(false);
    }
  }

  void searchSections(String query) {
    if (query.isEmpty) {
      filteredSections.value = allSections;
    } else {
      filteredSections.value = allSections.where((s) {
        return s.sectionName.toLowerCase().contains(query.toLowerCase()) ||
               s.subject.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
  }

  int get totalStudents {
    return allSections.fold(0, (sum, item) => sum + item.studentsCount);
  }

  Future<void> fetchSectionStudents(int sectionId) async {
    try {
      isStudentsLoading(true);
      studentsErrorMessage('');
      final response = await dio.get('sections/$sectionId/students');
      
      if (response.statusCode == 200) {
        List<dynamic> data = response.data['students'] ?? [];
        sectionStudents.value = data.map((json) => RealStudentModel.fromJson(json)).toList();
      }
    } on DioException catch (e) {
      studentsErrorMessage.value = e.response?.data['message'] ?? 'غير مصرح أو فشل في الجلب';
    } catch (e) {
      studentsErrorMessage.value = 'حدث خطأ غير متوقع';
    } finally {
      isStudentsLoading(false);
    }
  }

  // -------------------------------------------------------------
  // الميزات الجديدة الخاصة بالرسائل
  // -------------------------------------------------------------

  // جلب الرسائل السابقة لطالب محدد
  Future<void> fetchStudentMessages(int studentId) async {
    try {
      isMessagesLoading(true);
      sentMessages.clear();
      final response = await dio.get('students/$studentId/teacher-message');
      
      if (response.statusCode == 200) {
        List<dynamic> data = response.data['messages'] ?? [];
        sentMessages.value = data.map((json) => SentMessageModel.fromJson(json)).toList();
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في جلب الرسائل السابقة', backgroundColor: Colors.redAccent, colorText: Colors.white);
    } finally {
      isMessagesLoading(false);
    }
  }

  // إرسال رسالة لولي أمر طالب واحد (أضفنا استقبال الـ head)
  Future<bool> sendMessage(int studentId, String head, String content) async {
    try {
      isSending(true);
      final response = await dio.post('students/$studentId/teacher-message', data: {
        'head': head,
        'content': content,
      });

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    } finally {
      isSending(false);
    }
  }

  // إرسال رسائل جماعية (أضفنا استقبال الـ head)
  Future<bool> sendBulkMessages(List<int> studentIds, String head, String content) async {
    try {
      isSending(true);
      bool allSuccess = true;
      
      for (int id in studentIds) {
        final response = await dio.post('students/$id/teacher-message', data: {
          'head': head, 
          'content': content,
        });
        if (response.statusCode != 200 && response.statusCode != 201) {
          allSuccess = false;
        }
      }
      return allSuccess;
    } catch (e) {
      return false;
    } finally {
      isSending(false);
    }
  }
}