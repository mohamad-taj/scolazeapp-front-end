import 'dart:ui'; // ضرورية لاستخدام ImageFilter
import 'package:flutter/material.dart';
import 'package:scolaze/core/constants.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/Announcement_screen.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/student_me.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/Schedule_screen.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/TheLibrary/screens/library_main_screen.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/ThePerants/parents_pin_screen.dart';

import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/exam_schedule_screen.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/homework_screen.dart';
import 'package:scolaze/presentation/screens/studentsApp/drawer/student_drawer.dart';

class ParentsScreen extends StatelessWidget {
  const ParentsScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(
    body: Center(child: Text('واجهة الأهالي', style: TextStyle(fontSize: 20))),
  );
}

class StudentsHomeScreen extends StatefulWidget {
  const StudentsHomeScreen({super.key});

  @override
  State<StudentsHomeScreen> createState() => _StudentsHomeScreenState();
}

class _StudentsHomeScreenState extends State<StudentsHomeScreen> {
  int _currentIndex = 0;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    // تم تعديل الترتيب هنا لتتوافق الشاشات مع الـ index الخاص بكل زر في الـ BottomNav
    _screens = [
      const _HomeContent(), // Index 0 -> الرئيسية
      const ParentPinScreen(), // Index 1 -> خانة الأهالي
      const MeScreen(), // Index 2 -> أنا
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      endDrawer: const ScolazeDrawer(),
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: kWhite,
        boxShadow: [
          BoxShadow(
            color: kPurple.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 134, 32, 212),
        selectedItemColor: kWhite,
        unselectedItemColor: const Color.fromARGB(138, 230, 241, 240),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedLabelStyle: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w600,
        ),
        items: [
          _buildAnimatedNavItem(
            icon: Icons.home_rounded,
            label: 'الرئيسية',
            index: 0,
          ),
          _buildAnimatedNavItem(
            icon: Icons.family_restroom_rounded,
            label: 'خانة الأهالي',
            index: 1,
          ),
          _buildAnimatedNavItem(
            icon: Icons.person_rounded,
            label: 'أنا',
            index: 2,
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildAnimatedNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = _currentIndex == index;
    return BottomNavigationBarItem(
      icon: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: EdgeInsets.all(isSelected ? 6 : 0),
        decoration: BoxDecoration(
          color: isSelected
              ? kPurple.withValues(alpha: 0.09)
              : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: AnimatedScale(
          scale: isSelected ? 1.15 : 1.0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutBack,
          child: Icon(icon),
        ),
      ),
      label: label,
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeroSection(context),
        Expanded(
          child: Container(
            decoration: const BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            transform: Matrix4.translationValues(0, -18, 0),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 18, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 7),
                    const Text(
                      'اهلاً، اسم المستخدم 👋',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2D1460),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'ماذا تريد أن تفعل اليوم؟',
                      style: TextStyle(fontSize: 15, color: Color(0xFF9B8FC0)),
                    ),
                    const SizedBox(height: 20),
                    _buildGrid(context),
                    const SizedBox(height: 20),
                    _buildExamTile(context),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.center,
          end: Alignment.topLeft,
          colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Builder(
                    builder: (ctx) => GestureDetector(
                      onTap: () => Scaffold.of(ctx).openEndDrawer(),
                      child: const Icon(Icons.menu, color: kWhite, size: 26),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 145,
              child: Stack(
                children: [
                  PositionedDirectional(
                    start: 15,
                    top: -7,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Scolaze',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            color: kWhite,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          '   Where Technology\n         Meets Knowledge',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xBFFFFFFF),
                            fontStyle: FontStyle.italic,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const LibraryStudentsScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kWhite,
                            foregroundColor: kPurple,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            shape: const StadiumBorder(),
                            textStyle: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                            elevation: 0,
                          ),
                          child: const Text('ابدأ التعلم'),
                        ),
                      ],
                    ),
                  ),
                  PositionedDirectional(
                    end: 10,
                    top: -10,
                    child: Image.asset(
                      "assets/images/logoscreen.png",
                      width: 130,
                      height: 130,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.broken_image,
                          color: Colors.white,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid(BuildContext context) {
    final tiles = [
      _TileData(
        label: 'برنامج الدوام',
        icon: Icons.schedule_rounded,
        bg: const Color.fromARGB(255, 66, 32, 133),
        iconColor: const Color.fromARGB(255, 255, 255, 255),
        imagePath: 'assets/images/schedule.png',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SchedulePage()),
          );
        },
      ),
      _TileData(
        label: 'إعلانات',
        icon: Icons.campaign_rounded,
        bg: const Color(0xFFF3EAFF),
        iconColor: const Color.fromARGB(255, 254, 253, 255),
        imagePath: 'assets/images/adv.png',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const StudentAnnouncementsScreen(),
            ),
          );
        },
      ),
      _TileData(
        label: 'المكتبة',
        icon: Icons.local_library_rounded,
        bg: const Color(0xFFE8E0FF),
        iconColor: const Color.fromARGB(255, 246, 246, 246),
        imagePath: 'assets/images/library.png',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const LibraryStudentsScreen(),
            ),
          );
        },
      ),
      _TileData(
        label: 'الوظائف',
        icon: Icons.work_rounded,
        bg: const Color(0xFFF8E8FF),
        iconColor: const Color.fromARGB(255, 255, 255, 255),
        imagePath: 'assets/images/homework.png',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const StudentHomeworkScreen(),
            ),
          );
        },
      ),
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.25,
      children: tiles.map(_buildTile).toList(),
    );
  }

  Widget _buildTile(_TileData d) {
    return GestureDetector(
      onTap: d.onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                d.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(color: d.bg.withValues(alpha: 0.3));
                },
              ),
            ),
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 0.95, sigmaY: 0.95),
                child: const SizedBox.shrink(),
              ),
            ),
            Positioned.fill(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(d.icon, color: d.iconColor, size: 32),
                  const SizedBox(height: 6),
                  Text(
                    d.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: d.iconColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExamTile(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ExamScheduleScreen()),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [kPurple, kPurpleLight],
            begin: AlignmentDirectional.centerStart,
            end: AlignmentDirectional.centerEnd,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.event_note_rounded, color: kWhite, size: 20),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                'برنامج الامتحانات',
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: kWhite,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TileData {
  final String label;
  final IconData icon;
  final Color bg;
  final Color iconColor;
  final String imagePath;
  final VoidCallback onTap;

  const _TileData({
    required this.label,
    required this.icon,
    required this.bg,
    required this.iconColor,
    required this.imagePath,
    required this.onTap,
  });
}
