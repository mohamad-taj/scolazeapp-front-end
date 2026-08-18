// library_main_screen.dart
import 'package:flutter/material.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/TheLibrary/data_and_theme.dart';
// استيراد العناصر المشتركة
import 'subject_sections_screen.dart'; // للانتقال إلى الواجهة الداخلية للمادة

class LibraryStudentsScreen extends StatefulWidget {
  final String studentName;
  final String levelLabel;

  const LibraryStudentsScreen({
    super.key,
    this.studentName = 'ياسين',
    this.levelLabel = 'الجذع المشترك العلمي',
  });

  @override
  State<LibraryStudentsScreen> createState() => _LibraryStudentsScreenState();
}

class _LibraryStudentsScreenState extends State<LibraryStudentsScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';
  late final AnimationController _animCtrl;

  int get _totalFiles => kAllSubjects.fold(0, (sum, s) => sum + s.filesCount);
  int get _totalVideos => kAllSubjects.fold(0, (sum, s) => sum + s.videosCount);

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

  List<Subject> get _filtered {
    if (_query.trim().isEmpty) return kAllSubjects;
    return kAllSubjects.where((s) => s.name.contains(_query.trim())).toList();
  }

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
              SliverToBoxAdapter(
                child: _Header(
                  studentName: widget.studentName,
                  levelLabel: widget.levelLabel,
                  totalSubjects: kAllSubjects.length,
                  totalFiles: _totalFiles,
                  totalVideos: _totalVideos,
                ),
              ),
              SliverToBoxAdapter(
                child: _SearchBar(
                  controller: _searchCtrl,
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
              SliverToBoxAdapter(child: _SectionLabel(count: _filtered.length)),
              _filtered.isEmpty
                  ? const SliverFillRemaining(
                      hasScrollBody: false,
                      child: _NoResults(),
                    )
                  : _SubjectsGrid(subjects: _filtered, animCtrl: _animCtrl),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String studentName;
  final String levelLabel;
  final int totalSubjects;
  final int totalFiles;
  final int totalVideos;

  const _Header({
    required this.studentName,
    required this.levelLabel,
    required this.totalSubjects,
    required this.totalFiles,
    required this.totalVideos,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 8, 18, 4),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: AppShadow.colored(AppColors.brand, alpha: 0.30),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(left: -26, top: -36, child: _decorCircle(120, 0.07)),
          Positioned(right: -18, bottom: -46, child: _decorCircle(100, 0.06)),
          Positioned(right: 60, top: 10, child: _decorCircle(30, 0.10)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Material(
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
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.20),
                      ),
                    ),
                    child: const Icon(
                      Icons.auto_stories_rounded,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'أهلاً بك، $studentName 👋',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.school_rounded,
                              size: 13,
                              color: Colors.white.withValues(alpha: 0.75),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              levelLabel,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.8),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  _StatPill(
                    icon: Icons.library_books_rounded,
                    value: '$totalSubjects',
                    label: 'مادة',
                  ),
                  const SizedBox(width: 10),
                  _StatPill(
                    icon: Icons.insert_drive_file_rounded,
                    value: '$totalFiles',
                    label: 'ملف',
                  ),
                  const SizedBox(width: 10),
                  _StatPill(
                    icon: Icons.play_circle_fill_rounded,
                    value: '$totalVideos',
                    label: 'فيديو',
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _decorCircle(double size, double alpha) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white.withValues(alpha: alpha),
    ),
  );
}

class _StatPill extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatPill({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.13),
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(height: 7),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 1),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.72),
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _SearchBar({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.border),
          boxShadow: AppShadow.soft,
        ),
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          textAlign: TextAlign.right,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.ink,
            fontWeight: FontWeight.w600,
          ),
          decoration: InputDecoration(
            hintText: 'ابحث عن مادة دراسية...',
            hintStyle: const TextStyle(
              color: AppColors.placeholder,
              fontWeight: FontWeight.w500,
            ),
            prefixIcon: ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (context, value, _) {
                if (value.text.isEmpty) return const SizedBox.shrink();
                return IconButton(
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.subtext,
                    size: 19,
                  ),
                  onPressed: () {
                    controller.clear();
                    onChanged('');
                  },
                );
              },
            ),
            suffixIcon: const Icon(
              Icons.search_rounded,
              color: AppColors.brand,
              size: 22,
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 8,
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final int count;
  const _SectionLabel({required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 26, 20, 14),
      child: Row(
        children: [
          Text('موادّي الدراسية', style: AppText.h1),
          const Spacer(),
          Text('$count مادة', style: AppText.caption),
        ],
      ),
    );
  }
}

class _NoResults extends StatelessWidget {
  const _NoResults();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: AppColors.brand.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.search_off_rounded,
              size: 38,
              color: AppColors.brand.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: 16),
          Text('لم يتم العثور على مادة بهذا الاسم', style: AppText.body),
        ],
      ),
    );
  }
}

class _SubjectsGrid extends StatelessWidget {
  final List<Subject> subjects;
  final AnimationController animCtrl;

  const _SubjectsGrid({required this.subjects, required this.animCtrl});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 0.86,
        ),
        delegate: SliverChildBuilderDelegate((context, i) {
          final subject = subjects[i];
          final delay = (i * 0.06).clamp(0.0, 0.5);
          final anim = CurvedAnimation(
            parent: animCtrl,
            curve: Interval(delay, 1.0, curve: Curves.easeOutCubic),
          );
          return AnimatedBuilder(
            animation: anim,
            builder: (context, child) => Opacity(
              opacity: anim.value,
              child: Transform.translate(
                offset: Offset(0, 24 * (1 - anim.value)),
                child: child,
              ),
            ),
            child: _SubjectCard(subject: subject),
          );
        }, childCount: subjects.length),
      ),
    );
  }
}

class _SubjectCard extends StatefulWidget {
  final Subject subject;
  const _SubjectCard({required this.subject});

  @override
  State<_SubjectCard> createState() => _SubjectCardState();
}

class _SubjectCardState extends State<_SubjectCard> {
  bool _pressed = false;

  void _open(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 380),
        pageBuilder: (_, anim, _) =>
            SubjectSectionsScreen(subject: widget.subject),
        transitionsBuilder: (_, anim, _, child) {
          final curved = CurvedAnimation(
            parent: anim,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.05),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.subject;
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () => _open(context),
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadow.colored(s.color, alpha: 0.09),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        s.bgColor,
                        Color.lerp(s.bgColor, Colors.white, 0.3)!,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Icon(s.icon, color: s.color, size: 24),
                ),
                const SizedBox(height: 13),
                Text(
                  s.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  s.shortDesc,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: AppColors.subtext,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    Icon(
                      Icons.folder_open_rounded,
                      size: 12,
                      color: s.color.withValues(alpha: 0.75),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${s.totalItems} عنصر',
                      style: TextStyle(
                        fontSize: 10.5,
                        color: s.color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: s.color.withValues(alpha: 0.10),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 10,
                        color: s.color,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
