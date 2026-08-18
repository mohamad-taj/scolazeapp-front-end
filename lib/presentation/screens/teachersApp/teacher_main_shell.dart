import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scolaze/presentation/screens/teachersApp/teacher_home_screen.dart';
import 'package:scolaze/presentation/screens/teachersApp/teacher_my_students_screen.dart';
import 'package:scolaze/presentation/screens/teachersApp/teacher_me.dart';

class TeacherMainShell extends StatefulWidget {
  const TeacherMainShell({super.key});

  @override
  State<TeacherMainShell> createState() => _TeacherMainShellState();
}

class _TeacherMainShellState extends State<TeacherMainShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    TeacherHomeScreen(),
    MyStudentsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        // خلفية ديناميكية حسب الثيم
        backgroundColor: context.theme.scaffoldBackgroundColor,
        body: IndexedStack(index: _currentIndex, children: _screens),
        bottomNavigationBar: _buildBottomNav(context),
      ),
    );
  }

  // بناء شريط التنقل السفلي المتناسق مع الهوية ويدعم الوضع الداكن
  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.theme.cardColor, // يتغير لون الخلفية تلقائياً بين الفاتح والداكن
        border: Border(
          top: BorderSide(
            color: context.isDarkMode ? Colors.white12 : const Color(0xFFE8DFFF),
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: context.isDarkMode ? 0.3 : 0.08),
            blurRadius: 18,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: const EdgeInsets.only(top: 10, bottom: 16),
      child: Row(
        children: [
          _ShellNavItem(
            icon: '🏠',
            label: 'الرئيسية',
            isActive: _currentIndex == 0,
            onTap: () => setState(() => _currentIndex = 0),
          ),
          _ShellNavItem(
            icon: '👨‍👩‍👧',
            label: 'الطلاب',
            isActive: _currentIndex == 1,
            onTap: () => setState(() => _currentIndex = 1),
          ),
          _ShellNavItem(
            icon: '🧑🏻‍💼',
            label: 'ملفي',
            isActive: _currentIndex == 2,
            onTap: () => setState(() => _currentIndex = 2),
          ),
        ],
      ),
    );
  }
}

class _ShellNavItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _ShellNavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(icon, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isActive
                    ? const Color(0xFF9D55EE) // لون أفتح قليلاً ليتناسب بوضوح مع الوضع الداكن
                    : (context.isDarkMode ? Colors.white60 : const Color(0xFFB0A0D0)),
              ),
            ),
            if (isActive) ...[
              const SizedBox(height: 2),
              Container(
                width: 5,
                height: 5,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF9D55EE),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}