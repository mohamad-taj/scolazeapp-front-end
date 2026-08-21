import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scolaze/views/screens/mouajehApp/mouajeh_constants.dart';
import 'package:scolaze/views/screens/mouajehApp/mouajeh_staff_attendance_screen.dart';
import 'package:scolaze/views/screens/mouajehApp/mouajeh_student_attendance_screen.dart';

class MouajehHomeScreen extends StatefulWidget {
  const MouajehHomeScreen({super.key});

  @override
  State<MouajehHomeScreen> createState() => _MouajehHomeScreenState();
}

class _MouajehHomeScreenState extends State<MouajehHomeScreen> {
  int selectedTab = 0;

  // دالة جديدة لتوليد التاريخ الحالي باللغة العربية
  String _getArabicDate() {
    final now = DateTime.now();

    // مصفوفة أيام الأسبوع (تبدأ من الاثنين في Dart)
    final days = [
      'الاثنين',
      'الثلاثاء',
      'الأربعاء',
      'الخميس',
      'الجمعة',
      'السبت',
      'الأحد',
    ];
    // مصفوفة الأشهر الميلادية
    final months = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ];

    final dayName = days[now.weekday - 1];
    final monthName = months[now.month - 1];

    return '📅 $dayName، ${now.day} $monthName ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        children: [
          _buildTopBar(topPadding),
          _buildTabs(),
          Expanded(
            child: selectedTab == 0
                ? StudentAttendanceScreen()
                : StaffAttendanceScreen(),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(double topPadding) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(22, topPadding + 14, 22, 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
        ),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Scolaze',
                style: GoogleFonts.cairo(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'قسم الحضور',
                style: GoogleFonts.cairo(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '🧭 حساب الإدارة',
                  style: GoogleFonts.cairo(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _getArabicDate(), // <-- تم استبدال التاريخ الثابت بالدالة الديناميكية
                      style: GoogleFonts.cairo(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'الفصل الأول',
                        style: GoogleFonts.cairo(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            left: 10,
            top: 15,
            child: Image.asset(
              'assets/images/logoscreen.png',
              width: 90,
              height: 90,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 75,
                  height: 75,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.image_not_supported,
                    color: Colors.white,
                    size: 24,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Transform.translate(
      offset: const Offset(0, -16),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 18),
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: context.theme.cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: context.isDarkMode ? Colors.white12 : Colors.transparent,
          ),
          boxShadow: [
            BoxShadow(
              color: kPrimary.withValues(
                alpha: context.isDarkMode ? 0.2 : 0.14,
              ),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(child: _buildTab('🎒 حضور الطلاب', 0)),
            Expanded(child: _buildTab('👥 حضور الموظفين', 1)),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String label, int index) {
    final active = selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          gradient: active
              ? const LinearGradient(
                  colors: [kPrimary, Color.fromARGB(255, 224, 136, 202)],
                )
              : null,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: GoogleFonts.cairo(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: active
                ? Colors.white
                : (context.isDarkMode ? Colors.white60 : kMuted),
          ),
        ),
      ),
    );
  }
}
