import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile, Response;
import 'package:dio/dio.dart';
import '../../models/teacher_models/announcement_model.dart';
import '../../services/api_service.dart';

class AnnouncementController extends GetxController {
  var isLoading = true.obs;
  var isUploading = false.obs;
  var announcementsList = <AnnouncementModel>[].obs;
  var errorMessage = ''.obs;

  final dio = ApiService().dio;

  @override
  void onInit() {
    super.onInit();
    fetchAnnouncements();
  }

  // 1. جلب الإعلانات (GET)
  Future<void> fetchAnnouncements() async {
    try {
      isLoading(true);
      errorMessage('');
      
      final response = await dio.get('Annoucements'); 
      
      if (response.statusCode == 200 && response.data['ads'] != null) {
        List<AnnouncementModel> tempList = [];
        
        if (response.data['ads']['all'] != null) {
          tempList.addAll((response.data['ads']['all'] as List)
              .map((json) => AnnouncementModel.fromJson(json)));
        }
        
        if (response.data['ads']['teachers'] != null) {
          tempList.addAll((response.data['ads']['teachers'] as List)
              .map((json) => AnnouncementModel.fromJson(json)));
        }
        
        tempList.sort((a, b) => b.id.compareTo(a.id));
        announcementsList.value = tempList;
      } else {
        errorMessage.value = 'لم يتم العثور على إعلانات';
      }
    } on DioException catch (e) {
      errorMessage.value = e.response?.data['message'] ?? 'فشل في جلب الإعلانات';
    } catch (e) {
      errorMessage.value = 'حدث خطأ غير متوقع أثناء جلب البيانات';
    } finally {
      isLoading(false);
    }
  }

  // 2. إضافة إعلان (POST)
  Future<bool> addAnnouncement({
    required String title,
    required String content,
    required String type,
    String? imagePath,
  }) async {
    try {
      isUploading(true);

      Map<String, dynamic> dataMap = {
        'title': title,
        'content': content,
        'type': type,
        'target_role': 'all', 
      };

      if (imagePath != null) {
        dataMap['image'] = await MultipartFile.fromFile(imagePath);
      }

      FormData formData = FormData.fromMap(dataMap);

      final response = await dio.post('Annoucements', data: formData);

      if (response.statusCode == 200 || response.statusCode == 201) {
        await fetchAnnouncements();
        Get.back(); 
        Get.snackbar(
          'نجاح', 
          response.data['message'] ?? 'تم إنشاء الإعلان بنجاح',
          backgroundColor: const Color(0xFF059669), 
          colorText: Colors.white,
        );
        return true;
      }
      return false;
    } on DioException catch (e) {
      Get.snackbar('خطأ', e.response?.data['message'] ?? 'فشل في رفع الإعلان', backgroundColor: Colors.redAccent, colorText: Colors.white);
      return false;
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ أثناء الرفع', backgroundColor: Colors.redAccent, colorText: Colors.white);
      return false;
    } finally {
      isUploading(false);
    }
  }

  // 3. تعديل إعلان (PUT عبر POST)
  Future<bool> updateAnnouncement({
    required int id,
    required String title,
    required String content,
    required String type,
    String? imagePath,
  }) async {
    try {
      isUploading(true);

      // نستخدم الحل السحري لتخطي مشكلة لارافيل مع رفع الملفات في الـ PUT
      Map<String, dynamic> dataMap = {
        '_method': 'PUT', // هذه تخبر لارافيل أن الطلب هو تعديل
        'title': title,
        'content': content,
        'type': type,
        'target_role': 'all',
      };

      // نرفق الصورة فقط إذا اختار الأستاذ صورة جديدة
      if (imagePath != null) {
        dataMap['image'] = await MultipartFile.fromFile(imagePath);
      }

      FormData formData = FormData.fromMap(dataMap);

      // نستخدم dio.post وليس dio.put بسبب الـ _method
      final response = await dio.post('announcements/$id', data: formData);

      if (response.statusCode == 200) {
        await fetchAnnouncements(); // تحديث القائمة
        Get.back(); // إغلاق النافذة
        Get.snackbar(
          'نجاح', 
          response.data['message'] ?? 'تم تعديل الإعلان بنجاح',
          backgroundColor: const Color(0xFF059669), 
          colorText: Colors.white,
        );
        return true;
      }
      return false;
    } on DioException catch (e) {
      Get.snackbar('خطأ', e.response?.data['message'] ?? 'فشل في تعديل الإعلان', backgroundColor: Colors.redAccent, colorText: Colors.white);
      return false;
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ أثناء التعديل', backgroundColor: Colors.redAccent, colorText: Colors.white);
      return false;
    } finally {
      isUploading(false);
    }
  }

  // 4. حذف إعلان (DELETE)
  Future<void> deleteAnnouncement(int id) async {
    try {
      // إرسال طلب الحذف للسيرفر
      final response = await dio.delete('announcements/$id');

      if (response.statusCode == 200) {
        // إذا نجح الحذف في السيرفر، نحذفه من القائمة محلياً فوراً (لكي لا نضطر لتحميل كل الإعلانات من جديد)
        announcementsList.removeWhere((item) => item.id == id);
        
        Get.snackbar(
          'تم بنجاح', 
          response.data['message'] ?? 'تم حذف الإعلان',
          backgroundColor: const Color(0xFFE11D48), // لون أحمر غامق يناسب الحذف
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
        );
      }
    } on DioException catch (e) {
      Get.snackbar(
        'خطأ', 
        e.response?.data['message'] ?? 'فشل في حذف الإعلان',
        backgroundColor: Colors.redAccent, 
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'خطأ', 
        'حدث خطأ غير متوقع أثناء الحذف',
        backgroundColor: Colors.redAccent, 
        colorText: Colors.white,
      );
    }
  }
}