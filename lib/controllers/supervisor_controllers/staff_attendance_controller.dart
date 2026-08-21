import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../../services/api_service.dart';

// ----------------------------------------------------
// مودلز البيانات
// ----------------------------------------------------
class StaffSectionModel {
  final int sectionId;
  final String sectionName;
  final String className;

  StaffSectionModel({required this.sectionId, required this.sectionName, required this.className});

  factory StaffSectionModel.fromJson(Map<String, dynamic> json) {
    return StaffSectionModel(
      sectionId: json['section_id'] ?? 0,
      sectionName: json['section_name'] ?? '',
      className: json['class_name'] ?? '',
    );
  }
}

class TeacherPeriodModel {
  final int periodId;
  final int periodNumber;
  final String subject;
  final String section;
  RxString status;

  TeacherPeriodModel({
    required this.periodId,
    required this.periodNumber,
    required this.subject,
    required this.section,
    required String initialStatus,
  }) : status = initialStatus.obs;

  factory TeacherPeriodModel.fromJson(Map<String, dynamic> json) {
    return TeacherPeriodModel(
      periodId: json['period_id'] ?? 0,
      periodNumber: json['period_number'] ?? 0,
      subject: json['subject'] ?? '',
      section: json['section'] ?? '',
      initialStatus: json['status'] ?? '',
    );
  }
}

class TeacherWithPeriodsModel {
  final int teacherId;
  final String teacherName;
  final List<TeacherPeriodModel> periods;

  TeacherWithPeriodsModel({required this.teacherId, required this.teacherName, required this.periods});

  factory TeacherWithPeriodsModel.fromJson(Map<String, dynamic> json) {
    var list = json['periods'] as List? ?? [];
    return TeacherWithPeriodsModel(
      teacherId: json['teacher_id'] ?? 0,
      teacherName: json['teacher_name'] ?? '',
      periods: list.map((p) => TeacherPeriodModel.fromJson(p)).toList(),
    );
  }
}

// ----------------------------------------------------
// الكنترولر الرئيسي
// ----------------------------------------------------
class StaffAttendanceController extends GetxController {
  final dio = ApiService().dio;

  var isLoading = true.obs;
  var isSaving = false.obs;
  var errorMessage = ''.obs;

  var teachersList = <TeacherWithPeriodsModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTeachersTodaySchedule();
  }

  // 1. جلب كل الأساتذة وحصصهم
  Future<void> fetchTeachersTodaySchedule() async {
    try {
      isLoading(true);
      errorMessage('');
      
      // ==========================================
      // 🟢 منطقة التحكم بالتاريخ (للعرض أمام اللجنة)
      // ==========================================
      
      // 1. الكود الأصلي (التاريخ الحقيقي الفعلي لليوم):
      // final now = DateTime.now();

      // 2. كود الاختبار (تاريخ وهمي ليوم فيه دوام وحصص - مفعّل حالياً):
      final now = DateTime(2026, 8, 19); 
      
      // ==========================================

      String dateStr = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

      final response = await dio.get('attendance/teachers-today?date=$dateStr');
      
      if (response.statusCode == 200 && response.data['teachers'] != null) {
        List<dynamic> data = response.data['teachers'];
        teachersList.value = data.map((json) => TeacherWithPeriodsModel.fromJson(json)).toList();
      }
    } catch (e) {
      errorMessage.value = 'فشل في جلب جدول الأساتذة لليوم';
    } finally {
      isLoading(false);
    }
  }

  // 2. دوال التحكم بحالة الزر محلياً
  void markPresent(int periodId) {
    for (var teacher in teachersList) {
      var period = teacher.periods.firstWhereOrNull((p) => p.periodId == periodId);
      if (period != null) period.status.value = 'completed';
    }
  }

  void markAbsent(int periodId) {
    for (var teacher in teachersList) {
      var period = teacher.periods.firstWhereOrNull((p) => p.periodId == periodId);
      if (period != null) period.status.value = 'absent';
    }
  }

  // 3. إحصائيات سريعة للعدادات العلوية
  int get totalCompleted => teachersList.fold(0, (sum, t) => sum + t.periods.where((p) => p.status.value == 'completed').length);
  int get totalAbsent => teachersList.fold(0, (sum, t) => sum + t.periods.where((p) => p.status.value == 'absent').length);

  // 4. إرسال البيانات وحفظها في قاعدة البيانات
  Future<bool> submitAttendance() async {
    List<TeacherPeriodModel> evaluatedPeriods = [];
    for (var teacher in teachersList) {
      evaluatedPeriods.addAll(teacher.periods.where((p) => p.status.value.isNotEmpty));
    }

    if (evaluatedPeriods.isEmpty) {
      Get.snackbar('تنبيه', 'لم تقم بتسجيل حضور لأي حصة بعد', backgroundColor: const Color(0xFFF59E0B), colorText: Colors.white);
      return false;
    }

    try {
      isSaving(true);
      
      // ==========================================
      // 🟢 منطقة التحكم بالتاريخ (للعرض أمام اللجنة)
      // ==========================================
      
      // 1. الكود الأصلي (التاريخ الحقيقي الفعلي لليوم):
      // final now = DateTime.now();

      // 2. كود الاختبار (نفس التاريخ الوهمي المستخدم في الجلب - مفعّل حالياً):
      final now = DateTime(2026, 8, 19); 
      
      // ==========================================

      String dateStr = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

      bool allSuccess = true;

      // إرسال طلب لكل حصة تم أخذ حضورها
      for (var period in evaluatedPeriods) {
        final response = await dio.post('periods/${period.periodId}/attendance', data: {
          'session_date': dateStr,
          'status': period.status.value,
        });

        if (response.statusCode != 200 && response.statusCode != 201) allSuccess = false;
      }

      if (allSuccess) {
        Get.back(); 
        Get.snackbar('نجاح', 'تم تسجيل الحضور بنجاح', backgroundColor: const Color(0xFF10B981), colorText: Colors.white);
        return true;
      } else {
        Get.back();
        Get.snackbar('تحذير', 'تم تسجيل بعض الحصص وفشل البعض', backgroundColor: const Color(0xFFF59E0B), colorText: Colors.white);
        return false;
      }
    } catch (e) {
      Get.back();
      Get.snackbar('خطأ', 'حدث خطأ غير متوقع', backgroundColor: Colors.redAccent, colorText: Colors.white);
      return false;
    } finally {
      isSaving(false);
    }
  }
}