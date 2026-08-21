// ==================== Models ====================

import 'package:flutter/material.dart';

enum AnnouncementType { urgent, event, general, academic }

class Announcement {
  final String title;
  final String body;
  final String date;
  final String authorInitials;
  final String authorName;
  final AnnouncementType type;
  final bool isPinned;

  const Announcement({
    required this.title,
    required this.body,
    required this.date,
    required this.authorInitials,
    required this.authorName,
    required this.type,
    this.isPinned = false,
  });
}

// ==================== Data ====================

const List<Announcement> announcements = [
  Announcement(
    title: 'تعديل موعد الاختبار النهائي لمادة الرياضيات',
    body:
        'نظراً للظروف الطارئة، تم تعديل موعد اختبار الرياضيات للصفوف العاشرة ليكون يوم الأحد القادم الساعة 9 صباحاً. يُرجى إبلاغ الطلاب والالتزام بالموعد المحدد.',
    date: 'منذ ساعتين',
    authorInitials: 'إد',
    authorName: 'الإدارة المدرسية',
    type: AnnouncementType.urgent,
    isPinned: true,
  ),
  Announcement(
    title: 'الجدول الدراسي للفصل الثاني 2025/2026',
    body:
        'يسعدنا الإعلان عن الجدول الدراسي المحدث للفصل الدراسي الثاني. يمكنكم الاطلاع على التفاصيل الكاملة من خلال قسم "برنامج الدوام" في الواجهة الرئيسية.',
    date: 'اليوم 10:30 ص',
    authorInitials: 'شؤ',
    authorName: 'شؤون الطلاب',
    type: AnnouncementType.general,
  ),
  Announcement(
    title: 'يوم المعرفة العلمي — الخميس القادم',
    body:
        'تدعوكم المدرسة للمشاركة في يوم المعرفة العلمي السنوي. سيتضمن معارض وتجارب علمية وجوائز للمتميزين. التسجيل مفتوح حتى يوم الثلاثاء في مكتب النشاطات.',
    date: 'أمس',
    authorInitials: 'نش',
    authorName: 'نشاطات المدرسة',
    type: AnnouncementType.event,
  ),
  Announcement(
    title: 'إطلاق مكتبة الكترونية جديدة للطلاب',
    body:
        'يسعدنا إعلامكم بإطلاق المكتبة الإلكترونية المحدّثة التي تضم أكثر من 500 كتاب ومرجع دراسي متاح للطلاب مجاناً عبر قسم المكتبة في تطبيق سكولايز.',
    date: 'منذ يومين',
    authorInitials: 'مك',
    authorName: 'قسم المكتبة',
    type: AnnouncementType.academic,
  ),
];

// ==================== Main Screen ====================

class StudentAnnouncementsScreen extends StatefulWidget {
  const StudentAnnouncementsScreen({super.key});

  @override
  State<StudentAnnouncementsScreen> createState() =>
      _StudentAnnouncementsScreenState();
}

class _StudentAnnouncementsScreenState
    extends State<StudentAnnouncementsScreen> {
  int _selectedFilter = 0;

  final List<String> _filters = ['الكل', 'عاجل', 'فعاليات', 'إداري', 'أكاديمي'];

  List<Announcement> get _filtered {
    if (_selectedFilter == 0) return announcements;
    final map = {
      1: AnnouncementType.urgent,
      2: AnnouncementType.event,
      4: AnnouncementType.academic,
    };
    final type = map[_selectedFilter];
    return announcements
        .where((a) => a.type == (type ?? AnnouncementType.general))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final pinned = _filtered.where((a) => a.isPinned).toList();
    final rest = _filtered.where((a) => !a.isPinned).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F2FF),
        body: Column(
          children: [
            _buildHeader(),
            _buildFilterTabs(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                children: [
                  if (pinned.isNotEmpty) ...[
                    _sectionLabel('📌 مثبّت'),
                    const SizedBox(height: 8),
                    ...pinned.map((a) => _AnnouncementCard(announcement: a)),
                  ],
                  if (rest.isNotEmpty) ...[
                    _sectionLabel('🔔 جديد'),
                    const SizedBox(height: 8),
                    ...rest.map((a) => _AnnouncementCard(announcement: a)),
                  ],
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Header (Compact & Professional) ----------

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 25,
      ), // تقليل البادينج الجانبي قليلاً للأيقونة
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.center,
          end: Alignment.topLeft,
          colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
        ), //
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // إضافة زر الرجوع هنا
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Padding(
                padding: EdgeInsets.only(bottom: 12, right: 8),
                child: Icon(
                  Icons.arrow_back_ios_new, // أيقونة الـ iOS الأنيقة
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'الإعلانات',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'تابع آخر الأخبار والتحديثات الهامة',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Filter Tabs (RTL Optimized) ----------

  Widget _buildFilterTabs() {
    return Container(
      color: const Color(0xFFF4F2FF),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        reverse: true,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: List.generate(_filters.length, (i) {
            final isActive = _selectedFilter == i;
            return GestureDetector(
              onTap: () => setState(() => _selectedFilter = i),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isActive ? const Color(0xFF7B2FBE) : Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: const Color(
                              0xFF7B2FBE,
                            ).withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : [],
                ),
                child: Text(
                  _filters[i],
                  style: TextStyle(
                    fontSize: 12,
                    color: isActive ? Colors.white : Colors.grey[600],
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4, top: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Color(0xFF2D1A5E),
        ),
      ),
    );
  }
}

// ==================== Announcement Card ====================

class _AnnouncementCard extends StatelessWidget {
  final Announcement announcement;

  const _AnnouncementCard({required this.announcement});

  void _showFullDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _BadgeWidget(type: announcement.type),
                Text(
                  announcement.date,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              announcement.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D1A5E),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  announcement.body,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF4B5563),
                    height: 1.8,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFEEEDFE),
                  child: Text(
                    announcement.authorInitials,
                    style: const TextStyle(
                      color: Color(0xFF534AB7),
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  announcement.authorName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border(right: BorderSide(color: _getBorderColor(), width: 4)),
      ),
      child: InkWell(
        onTap: () => _showFullDetails(context),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _BadgeWidget(type: announcement.type),
                  Text(
                    announcement.date,
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                announcement.title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D1A5E),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                announcement.body,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 10,
                        backgroundColor: const Color(0xFFEEEDFE),
                        child: Text(
                          announcement.authorInitials,
                          style: const TextStyle(
                            fontSize: 8,
                            color: Color(0xFF534AB7),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        announcement.authorName,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const Text(
                    'قراءة المزيد ←',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF7B2FBE),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getBorderColor() {
    switch (announcement.type) {
      case AnnouncementType.urgent:
        return const Color(0xFFE24B4A);
      case AnnouncementType.event:
        return const Color(0xFF1D9E75);
      default:
        return const Color(0xFF7B2FBE);
    }
  }
}

// ==================== Badge Widget ====================

class _BadgeWidget extends StatelessWidget {
  final AnnouncementType type;
  const _BadgeWidget({required this.type});

  @override
  Widget build(BuildContext context) {
    String label;
    Color bg;
    Color fg;
    switch (type) {
      case AnnouncementType.urgent:
        label = '⚠ عاجل';
        bg = const Color(0xFFFCEBEB);
        fg = const Color(0xFFA32D2D);
        break;
      case AnnouncementType.event:
        label = '🎉 فعالية';
        bg = const Color(0xFFE1F5EE);
        fg = const Color(0xFF0F6E56);
        break;
      case AnnouncementType.academic:
        label = 'أكاديمي';
        bg = const Color(0xFFEEEDFE);
        fg = const Color(0xFF534AB7);
        break;
      case AnnouncementType.general:
        label = 'عام';
        bg = const Color(0xFFEEEDFE);
        fg = const Color(0xFF534AB7);
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }
}
