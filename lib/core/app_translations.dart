import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          'app_name': 'Scolaze',
          'login': 'Login',
          'parent_login': 'Parent Login',
        },
        'ar_SA': {
          'app_name': 'سكولايز',
          'login': 'تسجيل الدخول',
          'parent_login': 'دخول ولي الأمر',
        },
      };
}