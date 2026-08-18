import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // تطبيق نمط الـ Singleton لضمان وجود نسخة واحدة فقط من الاتصال
  static final ApiService _instance = ApiService._internal();
  late Dio dio;

  factory ApiService() {
    return _instance;
  }

  ApiService._internal() {
    dio = Dio(
      BaseOptions(
        // ضع رابط الباك إند الخاص بك هنا (تأكد من أنه ينتهي بـ /api/)
        baseUrl: 'http://127.0.0.1:8000/api/',
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Accept': 'application/json'},
      ),
    );

    // إضافة الـ Interceptor لحقن التوكن تلقائياً
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('auth_token');

          // إذا كان التوكن موجوداً، أضفه إلى الـ Headers
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          return handler.next(options); // أكمل الطلب
        },
        onResponse: (response, handler) {
          return handler.next(response); // أكمل الاستجابة
        },
        onError: (DioException e, handler) {
          // يمكننا معالجة الأخطاء الشائعة هنا لاحقاً (مثل انتهاء صلاحية التوكن 401)
          return handler.next(e);
        },
      ),
    );
  }
}
