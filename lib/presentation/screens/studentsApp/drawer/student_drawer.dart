import 'package:flutter/material.dart';
import 'package:scolaze/core/constants.dart';
import 'package:scolaze/presentation/screens/studentsApp/drawer/drawerScreens/attendance_screen.dart';
import 'package:scolaze/presentation/screens/studentsApp/drawer/drawerScreens/community_screen.dart';
import 'package:scolaze/presentation/screens/studentsApp/drawer/drawerScreens/grades/grades_screen.dart';
import 'package:scolaze/presentation/screens/studentsApp/drawer/drawerScreens/teachers_list_list.dart';

class ScolazeDrawer extends StatefulWidget {
  const ScolazeDrawer({super.key});

  @override
  State<ScolazeDrawer> createState() => _ScolazeDrawerState();
}

class _ScolazeDrawerState extends State<ScolazeDrawer> {

  final bool _langExpanded = false;

  void _navigateTo(Widget screen) {
    if (!mounted) return;
    Navigator.pop(context); // إغلاق الدرور
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF1A0533),
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [kPurple, kPurple],
                // استخدام Directional لضمان اتجاه التدرج
                begin: AlignmentDirectional.topStart,
                end: AlignmentDirectional.bottomEnd,
              ),
            ),
            // استخدام EdgeInsetsDirectional بدلاً من fromLTRB
            padding: const EdgeInsetsDirectional.fromSTEB(18, 50, 18, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 26,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.person, color: kWhite, size: 28),
                ),
                const SizedBox(height: 10),
                const Text(
                  'اسم الطالب',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: kWhite,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'طالب • الصف العاشر',
                  style: TextStyle(fontSize: 10, color: Color(0x8CFFFFFF)),
                ),
              ],
            ),
          ),

          // Menu items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _drawerItem(
                  icon: Icons.calendar_today_rounded,
                  label: 'الحضور',
                  onTap: () => _navigateTo(const AttendanceScreen()),
                ),

                _divider(),

                _drawerItem(
                  icon: Icons.bar_chart_rounded,
                  label: 'العلامات والمعدل',
                  onTap: () => _navigateTo(const GradesScreenContainer()),
                ),

                _divider(),

                _drawerItem(
                  icon: Icons.supervisor_account_rounded,
                  label: 'الأساتذة المدرسين',
                  onTap: () => _navigateTo(const TeachersScreen()),
                ),

                _divider(),

                _drawerItem(
                  icon: Icons.people_rounded,
                  label: 'المجتمع',
                  onTap: () => _navigateTo(const CommunityScreen()),
                ),

                _divider(),
              ],
            ),
          ),

          // Logout
          const Text(
            'version 1.0.0',
            style: TextStyle(color: Colors.blueGrey, fontSize: 12),
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String label,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      dense: true,
      // استخدام محاذاة أفقية متساوية
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 0),
      leading: Icon(icon, color: const Color(0xFFC4A0FF), size: 18),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFFE8D8FF),
        ),
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }

  Widget _divider() => Container(
    height: 1,
    margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
    color: Colors.white12,
  );

  Widget _langChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white10,
        border: Border.all(color: Colors.white24, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: Color(0xFFC4A0FF),
        ),
      ),
    );
  }
}
