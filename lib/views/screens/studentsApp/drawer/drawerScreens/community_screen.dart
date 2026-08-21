import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  // دالة مخصصة لفتح رابط التلجرام
  Future<void> _launchTelegram() async {
    final Uri url = Uri.parse('https://t.me/scolaze10thgrade');

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('لا يمكن فتح الرابط: $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    // توحيد اتجاه اللغة للعربية
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color.fromARGB(
          255,
          232,
          229,
          229,
        ), // توحيد لون الخلفية مع باقي التطبيق
        appBar: AppBar(
          backgroundColor: const Color(0xFF6E0CAA),
          title: const Text(
            'المجتمع',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
          // استخدام أيقونة الرجوع المتناسقة مع iOS كما في الواجهات السابقة
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
              size: 20,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          elevation: 0,
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 40.0,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // الشعار
                  Image.asset(
                    'assets/images/logoWithTelegram.png',
                    height: 150,
                    fit: BoxFit.contain,
                    // في حال عدم وجود الصورة حالياً لتجنب الخطأ أثناء التجربة
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.groups_rounded,
                      size: 100,
                      color: const Color(0xFF6E0CAA),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // العنوان
                  const Text(
                    'انضم إلى مجتمعنا',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937), // لون داكن احترافي
                    ),
                  ),
                  const SizedBox(height: 16),

                  // النص الوصفي
                  const Text(
                    'مرحباً بكم في مجتمع الطلاب! هذا هو المكان المناسب لمناقشة المواد الدراسية، تبادل النصائح والملخصات، طرح الأسئلة، والتواصل مع زملائكم خارج الفصل الدراسي. دعونا نبني بيئة تعلم تعاونية ممتعة معاً.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF6B7280), // لون رمادي ناعم
                      height: 1.7,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // زر الانضمام
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: _launchTelegram,

                      label: const Text(
                        'انضم الآن لمجموعة Telegram',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      icon: const Icon(
                        Icons.send_to_mobile_sharp,
                        color: Colors.white,
                        size: 20,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6E0CAA),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0, // تصميم Flat عصري
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
