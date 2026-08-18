// subject_sections_screen.dart
import 'package:flutter/material.dart';
import 'package:scolaze/core/constants.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/TheLibrary/data_and_theme.dart'
    hide AppColors;

// استيراد العناصر المشتركة لزر الرجوع
import 'subject_files_screen.dart'; // للانتقال إلى واجهة الملفات
import 'subject_videos_screen.dart'; // للانتقال إلى واجهة الفيديوهات
import 'subject_books_screen.dart'; // للانتقال إلى واجهة الكتب

class SubjectSectionsScreen extends StatelessWidget {
  final Subject subject;
  const SubjectSectionsScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: SafeArea(
          bottom: false,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _SubjectHero(subject: subject)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 26, 20, 12),
                  child: Text('محتوى المادة', style: AppText.h1),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _SectionCard(
                      icon: Icons.insert_drive_file_rounded,
                      title: 'ملفات مهمة',
                      subtitle: 'ملخصات، تمارين، عروض تقديمية',
                      count: subject.filesCount,
                      color: const Color(0xFF2563EB),
                      bgColor: const Color(0xFFE8F0FE),
                      onTap: () => Navigator.push(
                        context,
                        _buildRoute(
                          SubjectFilesScreen(
                            subjectId: subject.id,
                            subjectName: subject.name,
                            subjectColor: subject.color,
                            subjectBg: subject.bgColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _SectionCard(
                      icon: Icons.play_circle_fill_rounded,
                      title: 'الفيديوهات',
                      subtitle: 'دروس مشروحة ومراجعات مصوّرة',
                      count: subject.videosCount,
                      color: const Color(0xFFDC2626),
                      bgColor: const Color(0xFFFDECEC),
                      onTap: () => Navigator.push(
                        context,
                        _buildRoute(
                          SubjectVideosScreen(
                            subjectId: subject.id,
                            subjectName: subject.name,
                            subjectColor: subject.color,
                            subjectBg: subject.bgColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _SectionCard(
                      icon: Icons.menu_book_rounded,
                      title: 'الكتب',
                      subtitle: 'الكتاب المدرسي الرسمي والمراجع',
                      count: subject.booksCount,
                      color: const Color(0xFF16A34A),
                      bgColor: const Color(0xFFE8F9EF),
                      onTap: () => Navigator.push(
                        context,
                        _buildRoute(
                          SubjectBooksScreen(
                            subjectId: subject.id,
                            subjectName: subject.name,
                            subjectColor: subject.color,
                            subjectBg: subject.bgColor,
                          ),
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PageRouteBuilder _buildRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 320),
      pageBuilder: (_, anim, _) => page,
      transitionsBuilder: (_, anim, _, child) {
        final curved = CurvedAnimation(
          parent: anim,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}

class _SubjectHero extends StatelessWidget {
  final Subject subject;
  const _SubjectHero({required this.subject});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 8, 18, 0),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            subject.color,
            Color.lerp(subject.color, Colors.black, 0.28)!,
          ],
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: AppShadow.colored(subject.color, alpha: 0.28),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: -30,
            top: -30,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.07),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Material(
                    color: Colors.white.withValues(alpha: 0.16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      side: BorderSide(
                        color: Colors.white.withValues(alpha: 0.20),
                      ),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      onTap: () => Navigator.of(context).pop(),
                      child: const SizedBox(
                        width: 40,
                        height: 40,
                        child: Icon(
                          Icons.arrow_back_ios_rounded,
                          size: 15,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Icon(subject.icon, color: Colors.white, size: 28),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                subject.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subject.shortDesc,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.82),
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _miniStat(
                    Icons.insert_drive_file_rounded,
                    '${subject.filesCount} ملف',
                  ),
                  const SizedBox(width: 8),
                  _miniStat(
                    Icons.play_circle_fill_rounded,
                    '${subject.videosCount} فيديو',
                  ),
                  const SizedBox(width: 8),
                  _miniStat(
                    Icons.menu_book_rounded,
                    '${subject.booksCount} كتاب',
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniStat(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.white),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final int count;
  final Color color;
  final Color bgColor;
  final VoidCallback onTap;

  const _SectionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.count,
    required this.color,
    required this.bgColor,
    required this.onTap,
  });

  @override
  State<_SectionCard> createState() => _SectionCardState();
}

class _SectionCardState extends State<_SectionCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.98 : 1.0,
        duration: const Duration(milliseconds: 110),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: const Color(0xFFE9E4FA)),
            boxShadow: AppShadow.soft,
          ),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      widget.bgColor,
                      Color.lerp(widget.bgColor, Colors.white, 0.3)!,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Icon(widget.icon, color: widget.color, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.title, style: AppText.h2),
                    const SizedBox(height: 3),
                    Text(
                      widget.subtitle,
                      style: AppText.caption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: widget.color.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  '${widget.count}',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: widget.color,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 13,
                color: AppColors.placeholder,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
