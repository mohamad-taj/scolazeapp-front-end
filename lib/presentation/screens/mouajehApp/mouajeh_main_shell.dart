import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scolaze/presentation/screens/mouajehApp/mouajeh_constants.dart';
import 'package:scolaze/presentation/screens/mouajehApp/mouajeh_home_screen.dart';
import 'package:scolaze/presentation/screens/mouajehApp/mouajeh_me_screen.dart';

/// يتحكم بالتنقّل بين الشاشة الرئيسية (الحضور) وشاشة "حسابي"
class MouajehMainNavigation extends StatefulWidget {
  const MouajehMainNavigation({super.key});

  @override
  State<MouajehMainNavigation> createState() => _MouajehMainNavigationState();
}

class _MouajehMainNavigationState extends State<MouajehMainNavigation> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        body: IndexedStack(
          index: currentIndex,
          children: const [MouajehHomeScreen(), MeScreen()],
        ),
        bottomNavigationBar: Container(
          padding: EdgeInsets.only(
            bottom: bottomPadding > 0 ? bottomPadding : 8,
            top: 8,
          ),
          decoration: BoxDecoration(
            color: context.theme.cardColor,
            border: Border(
              top: BorderSide(
                color: context.isDarkMode ? Colors.white12 : const Color(0xFFE8DFFF),
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: context.isDarkMode ? 0.3 : 0.08),
                blurRadius: 16,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _navItem(icon: Icons.home_rounded, label: 'الرئيسية', index: 0),
              _navItem(icon: Icons.person_rounded, label: 'حسابي', index: 1),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final active = currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => currentIndex = index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: active
                ? (context.isDarkMode ? const Color(0xFFC084FC) : kPrimary)
                : (context.isDarkMode ? Colors.white60 : kNavInactive),
            size: 24,
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: GoogleFonts.cairo(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: active
                  ? (context.isDarkMode ? const Color(0xFFC084FC) : kPrimary)
                  : (context.isDarkMode ? Colors.white60 : kNavInactive),
            ),
          ),
        ],
      ),
    );
  }
}