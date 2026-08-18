import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/ThePerants/grades_screen-2.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/exam_schedule_screen.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/student_home_screen.dart';

import 'absence_screen.dart';
import 'notes_screen.dart';

// ─── Colors ───────────────────────────────────────────────
class AppColors {
  static const bg = Color(0xFFF5F3FF);
  static const border = Color(0xFFE9E4FA);
  static const text = Color(0xFF1E1048);
  static const muted = Color(0xFF7C6AAA);
  static const p2 = Color(0xFF6D28D9);
  static const p3 = Color(0xFF7C3AED);
  static const p4 = Color(0xFF8B5CF6);
  static const p5 = Color(0xFFA78BFA);
  static const p6 = Color(0xFFEDE9FE);
  static const cyan = Color(0xFF0891B2);
  static const cyanBg = Color(0xFFECFEFF);
  static const gold = Color(0xFFD97706);
  static const gold2 = Color(0xFFFBBF24);
  static const goldBg = Color(0xFFFEF3C7);
  static const green = Color(0xFF059669);
  static const green2 = Color(0xFF34D399);
  static const greenBg = Color(0xFFECFDF5);
  static const red = Color(0xFFDC2626);
  static const red2 = Color(0xFFF87171);
  static const redBg = Color(0xFFFEF2F2);
}

// ─── StudentProfile ───────────────────────────────────────
class StudentProfile {
  final String name;
  final String grade;
  final String id;
  final String avatar;
  final String school;

  const StudentProfile({
    required this.name,
    required this.grade,
    required this.id,
    required this.avatar,
    required this.school,
  });
}

// ─── ParentsHomeScreen ────────────────────────────────────
class ParentsHomeScreen extends StatefulWidget {
  const ParentsHomeScreen({super.key});

  @override
  State<ParentsHomeScreen> createState() => _ParentsHomeScreenState();
}

class _ParentsHomeScreenState extends State<ParentsHomeScreen> {
  static const _profile = StudentProfile(
    name: 'أحمد محمد تاج',
    grade: 'الصف الثالث الابتدائي · الشعبة أ',
    id: 'رقم القيد: #20240912',
    avatar: '👦',
    school: 'مدرسة Scolaze النموذجية',
  );

  static const List<dynamic> _recentNotes = [
    {
      'teacher': 'أ. عمر الحسن',
      'subject': 'الرياضيات · منذ ساعة',
      'time': 'منذ ساعة',
      'body':
          'أحمد طالب متميز وأداؤه في الفصل ممتاز. أنصح بمتابعة تمارين المشتقات بشكل أكبر لأن الامتحان القادم سيركز عليها.',
      'avatar': '👨‍🏫',
      'accent1': AppColors.p2,
      'accent2': AppColors.p5,
      'avatarBg': Color(0xFFF3F0FF),
      'unread': true,
    },
    {
      'teacher': 'أ. ليلى المصري',
      'subject': 'اللغة العربية · أمس',
      'time': 'أمس',
      'body':
          'تحسّن أداء أحمد في التعبير الكتابي بشكل ملحوظ. لكن يحتاج إلى مزيد من القراءة لتعزيز ثروته اللغوية.',
      'avatar': '👩‍🏫',
      'accent1': AppColors.gold,
      'accent2': AppColors.gold2,
      'avatarBg': AppColors.goldBg,
      'unread': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          _buildHeader(topPadding),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  const SectionHeader(title: 'الخيارات', badge: 'اطلع'),
                  _buildGridMenu(),
                  const SectionHeader(title: 'آخر الملاحظات', badge: 'جديد'),
                  ..._recentNotes.map(
                    (m) => _HomeMessageCard(
                      teacher: m['teacher'],
                      subject: m['subject'],
                      body: m['body'],
                      avatar: m['avatar'],
                      accent1: m['accent1'],
                      accent2: m['accent2'],
                      avatarBg: m['avatarBg'],
                      unread: m['unread'],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(double topPadding) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, topPadding + 16, 20, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Color(0x336D28D9),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            textDirection: TextDirection.rtl,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                textDirection: TextDirection.rtl,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.25),
                        width: 1.5,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _profile.avatar,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _profile.name,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _profile.school,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.75),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              // 🟢 تعديل قسم الأزرار اليسارية لإضافة زر الرجوع بجانب التنبيهات
              Row(
                children: [
                  const SizedBox(width: 8),
                  // زر الرجوع المضاف حديثاً للخروج من بوابة الأهل
                  // زر الرجوع للخروج من بوابة الأهل والعودة للرئيسية
                  GestureDetector(
                    onTap: () {
                      // 🟢 يفتح الواجهة الرئيسية ويمسح كدسة التنقل لتجنب الشاشة السوداء
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (context) =>
                              const StudentsHomeScreen(), // 👈 تأكد من كتابة اسم واجهتك الرئيسية هنا بدقة (مثلاً HomeScreen)
                        ),
                        (route) => false, // يمسح كل الشاشات السابقة من الذاكرة
                      );
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Row(
              textDirection: TextDirection.rtl,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _profile.grade,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _profile.id,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 10,
                        color: Colors.white.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'نشط',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: AppColors.p2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGridMenu() {
    final menuItems = [
      ('💬', 'الملاحظات', AppColors.p6, const NotesScreen()),
      (
        '📝',
        'الامتحانات',
        AppColors.goldBg,
        const ExamScheduleScreen(),
      ), // يمكنك استبدال null بواجهتك للامتحانات لاحقاً
      (
        '📊',
        'النتائج',
        AppColors.greenBg,
        const GradesScreen(),
      ), // 👈 تم الاستبدال هنا
      ('🚫', 'الغياب', AppColors.redBg, const AbsenceScreen()),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.45,
        ),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return GestureDetector(
            onTap: () => Navigator.push(context, _slide(item.$4)),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border, width: 1.5),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0D7C3AED),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: item.$3,
                      shape: BoxShape.circle,
                    ), // تم التعديل هنا إلى item.$3
                    alignment: Alignment.center,
                    child: Text(item.$1, style: const TextStyle(fontSize: 22)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.$2,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColors.text,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  PageRoute _slide(Widget screen) {
    return PageRouteBuilder(
      pageBuilder: (_, a, _) => screen,
      transitionsBuilder: (_, a, _, child) {
        return SlideTransition(
          position: Tween(
            begin: const Offset(-1, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: a, curve: Curves.easeInOutCubic)),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }
}

// ─── SectionHeader ────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String title;
  final String badge;

  const SectionHeader({super.key, required this.title, required this.badge});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Row(
        textDirection: TextDirection.rtl,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            textDirection: TextDirection.rtl,
            children: [
              Container(
                width: 4,
                height: 16,
                decoration: BoxDecoration(
                  color: AppColors.p3,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.p6,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              badge,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: AppColors.p3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── AppHeader ────────────────────────────────────────────
class AppHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;
  final bool showBack;
  final VoidCallback? onBack;

  const AppHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.showBack = false,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16, topPadding + 12, 16, 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            textDirection: TextDirection.rtl,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(icon, style: const TextStyle(fontSize: 20)),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 11,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (showBack)
            GestureDetector(
              onTap: onBack,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ─── _HomeMessageCard ─────────────────────────────────────
class _HomeMessageCard extends StatelessWidget {
  final String teacher;
  final String subject;
  final String body;
  final String avatar;
  final Color accent1;
  final Color accent2;
  final Color avatarBg;
  final bool unread;

  const _HomeMessageCard({
    required this.teacher,
    required this.subject,
    required this.body,
    required this.avatar,
    required this.accent1,
    required this.accent2,
    required this.avatarBg,
    required this.unread,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: unread
              ? AppColors.p4.withValues(alpha: 0.35)
              : AppColors.border,
          width: 1.5,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A7C3AED),
            blurRadius: 14,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 3,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [accent1, accent2]),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
            child: Row(
              textDirection: TextDirection.rtl,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: avatarBg,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  alignment: Alignment.center,
                  child: Text(avatar, style: const TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        teacher,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subject,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 11,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                if (unread)
                  Container(
                    width: 9,
                    height: 9,
                    decoration: BoxDecoration(
                      color: AppColors.p3,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.p3.withValues(alpha: 0.3),
                          blurRadius: 6,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Text(
              body,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 13,
                color: AppColors.muted,
                height: 1.65,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
