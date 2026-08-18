import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scolaze/presentation/screens/teachersApp/teacher_announcements.dart';
import 'package:scolaze/presentation/screens/teachersApp/teacher_upload_homework.dart';

class TeacherHomeScreen extends StatelessWidget {
  const TeacherHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor, // ديناميكي
        body: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 22),
                    _buildQuickCards(context),
                    const SizedBox(height: 22),
                    _buildSectionTitle(context),
                    const SizedBox(height: 12),
                    _buildSchedule(context),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader({
    double avatarWidth = 66.0,
    double avatarHeight = 66.0,
  }) {
    double fontSize = avatarWidth * 0.39;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: 'Scolaze',
                            style: TextStyle(
                              color: Color(0xE6FFFFFF),
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: avatarWidth,
                            height: avatarHeight,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.35),
                                width: 3,
                              ),
                              gradient: const LinearGradient(
                                colors: [Color(0xFF9B59B6), Color(0xFF6C3483)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.28),
                                  blurRadius: 18,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                '👨‍🏫',
                                style: TextStyle(fontSize: fontSize),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: -3,
                            left: -2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFFFFB800),
                                    Color(0xFFFF8C00),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: const Color(0xFF3A1870),
                                  width: 2,
                                ),
                              ),
                              child: const Text(
                                '⭐ أستاذ',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'مرحباً بك،',
                              style: TextStyle(
                                color: Color(0x99FFFFFF),
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'محمد أحمد السالم',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 11,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.14),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.22),
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                '📗 الرياضيات',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              left: 15,
              top: 30,
              child: Image.asset(
                'assets/images/logoscreen.png',
                width: 95,
                height: 95,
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
      ),
    );
  }

  Widget _buildQuickCards(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const UploadHomeworkScreen(),
                ),
              );
            },
            child: const _QuickCard(
              isHomework: true,
              icon: '📝',
              count: '5',
              label: 'الواجبات',
              sub: 'واجبات نشطة',
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TeacherAnnouncementsScreen(),
                ),
              );
            },
            child: const _QuickCard(
              isHomework: false,
              icon: '📢',
              count: '3',
              label: 'الإعلانات',
              sub: 'إعلانات جديدة',
            ),
          ),
        ),
      ],
    );
  }
}

Widget _buildSectionTitle(BuildContext context) {
  return Row(
    children: [
      Container(
        width: 4,
        height: 20,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF7040BE), Color(0xFF9B6FE0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      const SizedBox(width: 9),
      Text(
        'جدول الأسبوع',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: context.isDarkMode ? Colors.white : const Color(0xFF2D1660),
        ),
      ),
    ],
  );
}

Widget _buildSchedule(BuildContext context) {
  const List<_ScheduleItem> rows = [
    _ScheduleItem(
      time: '8:00',
      period: 'ص',
      className: 'الصف الأول – أ',
      students: '28 طالب · رياضيات',
      day: 'السبت',
      isActive: true,
    ),
    _ScheduleItem(
      time: '8:00',
      period: 'ص',
      className: 'الصف الأول – ب',
      students: '30 طالب · رياضيات',
      day: 'الثلاثاء',
      isActive: false,
    ),
    _ScheduleItem(
      time: '10:00',
      period: 'ص',
      className: 'الصف الثاني – أ',
      students: '26 طالب · رياضيات',
      day: 'الأربعاء',
      isActive: false,
    ),
    _ScheduleItem(
      time: '9:30',
      period: 'ص',
      className: 'الصف الثاني – ب',
      students: '29 طالب · رياضيات',
      day: 'الأحد',
      isActive: false,
    ),
    _ScheduleItem(
      time: '11:00',
      period: 'ص',
      className: 'الصف الثالث – أ',
      students: '14 طالب · رياضيات',
      day: 'الاثنين',
      isActive: false,
    ),
  ];

  return Container(
    decoration: BoxDecoration(
      color: context.theme.cardColor, // ديناميكي حسب الثيم
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: context.isDarkMode ? Colors.white12 : const Color(0xFFE8DFFF),
        width: 1.5,
      ),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF7040BE).withValues(alpha: 0.07),
          blurRadius: 22,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF3A1870), Color(0xFF6030AA)],
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '📅 حصصك الأسبوعية',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.28),
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '5 حصص',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ...rows.map((row) => _buildScheduleRow(context, row)),
        ],
      ),
    ),
  );
}

Widget _buildScheduleRow(BuildContext context, _ScheduleItem item) {
  return Container(
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(
          color: context.isDarkMode ? Colors.white10 : const Color(0xFFF0EBF9),
          width: 1,
        ),
      ),
    ),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    child: Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              item.time,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: item.isActive
                    ? const Color(0xFF9D55EE)
                    : (context.isDarkMode ? Colors.white70 : const Color(0xFF4A4A4A)),
              ),
            ),
            Text(
              item.period,
              style: TextStyle(
                fontSize: 11,
                color: context.isDarkMode ? Colors.white54 : const Color(0xFF9B8FC0),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(width: 16),
        Container(
          width: 3,
          height: 36,
          decoration: BoxDecoration(
            color: item.isActive
                ? const Color(0xFFFFB800)
                : (context.isDarkMode ? Colors.white24 : const Color(0xFFE8DFFF)),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.className,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: context.isDarkMode ? Colors.white : const Color(0xFF2D1660),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                item.students,
                style: TextStyle(
                  fontSize: 11,
                  color: context.isDarkMode ? Colors.white60 : const Color(0xFF75689A),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: item.isActive
                ? (context.isDarkMode ? const Color(0xFF3A3015) : const Color(0xFFFFFAEB))
                : (context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF)),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: item.isActive
                  ? const Color(0xFFFFEAA7)
                  : (context.isDarkMode ? Colors.white24 : const Color(0xFFE8DFFF)),
            ),
          ),
          child: Text(
            item.day,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: item.isActive
                  ? const Color(0xFFFF8C00)
                  : (context.isDarkMode ? Colors.white70 : const Color(0xFF7040BE)),
            ),
          ),
        ),
      ],
    ),
  );
}

class _QuickCard extends StatelessWidget {
  final bool isHomework;
  final String icon;
  final String count;
  final String label;
  final String sub;

  const _QuickCard({
    required this.isHomework,
    required this.icon,
    required this.count,
    required this.label,
    required this.sub,
  });

  @override
  Widget build(BuildContext context) {
    final List<Color> gradientColors = isHomework
        ? [const Color(0xFF7040BE), const Color(0xFF8E54E9)]
        : [
            const Color.fromARGB(255, 254, 125, 202),
            const Color.fromARGB(255, 249, 100, 202),
          ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withValues(alpha: 0.3),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Text(icon, style: const TextStyle(fontSize: 18)),
              ),
              Text(
                count,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            sub,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.65),
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  'عرض الكل',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(width: 4),
                Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleItem {
  final String time;
  final String period;
  final String className;
  final String students;
  final String day;
  final bool isActive;

  const _ScheduleItem({
    required this.time,
    required this.period,
    required this.className,
    required this.students,
    required this.day,
    required this.isActive,
  });
}