import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/api_service.dart';

// --- المودلز ---
class SupervisorSectionModel {
  final int sectionId;
  final String sectionName;
  final String className;

  SupervisorSectionModel({
    required this.sectionId,
    required this.sectionName,
    required this.className,
  });

  factory SupervisorSectionModel.fromJson(Map<String, dynamic> json) {
    return SupervisorSectionModel(
      sectionId: json['section_id'] ?? 0,
      sectionName: json['section_name'] ?? '',
      className: json['class_name'] ?? '',
    );
  }
}

class AttendanceStudentModel {
  final int studentId;
  final String name;
  final String? photo;
  RxString status;

  AttendanceStudentModel({
    required this.studentId,
    required this.name,
    this.photo,
    required String initialStatus,
  }) : status = initialStatus.obs;

  factory AttendanceStudentModel.fromJson(Map<String, dynamic> json) {
    return AttendanceStudentModel(
      studentId: json['student_id'] ?? json['id'] ?? 0,
      name: json['name'] ?? '',
      photo: json['photo'],
      initialStatus: 'present', // افتراضياً حاضر
    );
  }
}

// --- الكنترولر ---
class StudentAttendanceController extends GetxController {
  final dio = ApiService().dio;

  var isLoadingSections = true.obs;
  var isLoadingStudents = false.obs;
  var isSaving = false.obs;
  var errorMessage = ''.obs;

  // متغير جديد لمعرفة هل تم أخذ الحضور اليوم أم لا
  var isAttendanceTakenToday = false.obs;

  var allSections = <SupervisorSectionModel>[].obs;
  var uniqueClasses = <String>[].obs;
  var selectedClass = ''.obs;
  var availableDivisions = <SupervisorSectionModel>[].obs;
  var selectedDivision = Rxn<SupervisorSectionModel>();
  var studentsList = <AttendanceStudentModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initData();
  }

  Future<void> _initData() async {
    try {
      final response = await dio.get('years/active');
      if (response.statusCode == 200 && response.data['active_year'] != null) {
        int yearId = response.data['active_year']['year_id'];
        await fetchSectionsForYear(yearId);
      } else {
        errorMessage.value = 'لم يتم العثور على سنة دراسية فعالة';
        isLoadingSections(false);
      }
    } catch (e) {
      errorMessage.value = 'فشل الاتصال بالسيرفر لمعرفة السنة الحالية';
      isLoadingSections(false);
    }
  }

  Future<void> fetchSectionsForYear(int yearId) async {
    try {
      final response = await dio.get('years/$yearId/sections');
      if (response.statusCode == 200 && response.data['sections'] != null) {
        List<dynamic> data = response.data['sections'];
        allSections.value = data
            .map((json) => SupervisorSectionModel.fromJson(json))
            .toList();
        uniqueClasses.value = allSections
            .map((e) => e.className)
            .toSet()
            .toList();

        if (uniqueClasses.isNotEmpty) selectClass(uniqueClasses.first);
      }
    } catch (e) {
      errorMessage.value = 'فشل جلب الصفوف والشعب';
    } finally {
      isLoadingSections(false);
    }
  }

  void selectClass(String className) {
    selectedClass.value = className;
    availableDivisions.value = allSections
        .where((s) => s.className == className)
        .toList();
    if (availableDivisions.isNotEmpty) {
      selectDivision(availableDivisions.first);
    } else {
      studentsList.clear();
      selectedDivision.value = null;
    }
  }

  void selectDivision(SupervisorSectionModel division) {
    selectedDivision.value = division;
    fetchStudentsAndAttendance(division.sectionId);
  }

  // --- دالة مدمجة لجلب الطلاب وحضور اليوم معاً ---
  Future<void> fetchStudentsAndAttendance(int sectionId) async {
    try {
      isLoadingStudents(true);
      isAttendanceTakenToday(false); // تصفير الحالة

      // 1. جلب الطلاب
      final studentsResponse = await dio.get('sections/$sectionId/students');
      if (studentsResponse.statusCode == 200 &&
          studentsResponse.data['students'] != null) {
        List<dynamic> data = studentsResponse.data['students'];
        studentsList.value = data
            .map((json) => AttendanceStudentModel.fromJson(json))
            .toList();
      } else {
        studentsList.clear();
        isLoadingStudents(false);
        return;
      }

      // 2. جلب الحضور لمعرفة إذا تم أخذه اليوم
      final attendanceResponse = await dio.get(
        'sections/$sectionId/attendance',
      );
      if (attendanceResponse.statusCode == 200 &&
          attendanceResponse.data['attendance'] != null) {
        List<dynamic> attendanceData = attendanceResponse.data['attendance'];

        // حساب تاريخ اليوم
        final now = DateTime.now();
        String todayStr =
            "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

        bool foundToday = false;

        // مطابقة الحضور مع تاريخ اليوم
        for (var record in attendanceData) {
          if (record['date'] == todayStr) {
            foundToday = true;
            int sId = record['student_id'];
            String sStatus = record['status'];

            // تحديث حالة الطالب في الواجهة لتعكس ما هو محفوظ في الداتا بيز
            var student = studentsList.firstWhereOrNull(
              (s) => s.studentId == sId,
            );
            if (student != null) {
              student.status.value = sStatus;
            }
          }
        }
        // تحديث متغير الواجهة ليتغير شكل الزر
        isAttendanceTakenToday.value = foundToday;
      }
    } catch (e) {
      // في حال فشل جلب الحضور السابق، لا نعطل الشاشة، بل نتركهم حاضرين افتراضياً
      debugPrint('لم نتمكن من جلب الحضور السابق: $e');
    } finally {
      isLoadingStudents(false);
    }
  }

  void markPresent(int studentId) =>
      studentsList.firstWhere((s) => s.studentId == studentId).status.value =
          'present';
  void markAbsent(int studentId) =>
      studentsList.firstWhere((s) => s.studentId == studentId).status.value =
          'absent';

  int get presentCount =>
      studentsList.where((s) => s.status.value == 'present').length;
  int get absentCount =>
      studentsList.where((s) => s.status.value == 'absent').length;

  Future<bool> submitAttendance() async {
    if (selectedDivision.value == null || studentsList.isEmpty) return false;

    try {
      isSaving(true);

      final now = DateTime.now();
      String date =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

      Map<String, String> recordsMap = {};
      for (var student in studentsList) {
        recordsMap[student.studentId.toString()] = student.status.value;
      }

      final response = await dio.post(
        'sections/${selectedDivision.value!.sectionId}/attendance',
        data: {'date': date, 'records': recordsMap},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.back(); // إغلاق نافذة التأكيد
        // بعد نجاح الإرسال، نغير حالة الشاشة لتصبح "تعديل"
        isAttendanceTakenToday.value = true;

        Get.snackbar(
          'نجاح',
          response.data['message'] ?? 'تم حفظ الحضور بنجاح',
          backgroundColor: const Color(0xFF10B981),
          colorText: Colors.white,
        );
        return true;
      }
      return false;
    } on DioException catch (e) {
      Get.back();
      Get.snackbar(
        'خطأ',
        e.response?.data['message'] ?? 'فشل في حفظ الحضور',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return false;
    } catch (e) {
      Get.back();
      Get.snackbar(
        'خطأ',
        'حدث خطأ غير متوقع',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return false;
    } finally {
      isSaving(false);
    }
  }
}
