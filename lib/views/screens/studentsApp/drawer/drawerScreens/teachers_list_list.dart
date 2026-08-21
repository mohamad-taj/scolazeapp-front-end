import 'package:flutter/material.dart';

// ─── Model ───────────────────────────────────────────────────────────────────

class Teacher {
  final String initials;
  final String name;
  final String subject;
  final Color badgeColor;
  final Color badgeTextColor;
  final String email;
  final String phone;
  final String employeeId;
  final String joined;

  const Teacher({
    required this.initials,
    required this.name,
    required this.subject,
    required this.badgeColor,
    required this.badgeTextColor,
    required this.email,
    required this.phone,
    required this.employeeId,
    required this.joined,
  });
}

final List<Teacher> teachers = const [
  Teacher(
    initials: 'أخ',
    name: 'أحمد خليل',
    subject: 'الرياضيات',
    badgeColor: Color(0xFFECE9FF),
    badgeTextColor: Color(0xFF4A1A8D),
    email: 'a.khalil@scolaze.edu',
    phone: '0991 234 567',
    employeeId: 'TCH-1042',
    joined: 'سبتمبر 2021',
  ),
  Teacher(
    initials: 'لن',
    name: 'لارا ناصر',
    subject: 'العلوم',
    badgeColor: Color(0xFFE3F7EF),
    badgeTextColor: Color(0xFF0F6E56),
    email: 'l.nasser@scolaze.edu',
    phone: '0988 345 678',
    employeeId: 'TCH-1085',
    joined: 'يناير 2020',
  ),
  Teacher(
    initials: 'مح',
    name: 'محمد حسن',
    subject: 'اللغة الإنجليزية',
    badgeColor: Color(0xFFE6F1FB),
    badgeTextColor: Color(0xFF185FA5),
    email: 'm.hassan@scolaze.edu',
    phone: '0944 456 789',
    employeeId: 'TCH-1031',
    joined: 'أكتوبر 2019',
  ),
  Teacher(
    initials: 'رس',
    name: 'رانيا صالح',
    subject: 'اللغة العربية',
    badgeColor: Color(0xFFFAEEDA),
    badgeTextColor: Color(0xFF854F0B),
    email: 'r.saleh@scolaze.edu',
    phone: '0933 567 890',
    employeeId: 'TCH-1067',
    joined: 'مارس 2022',
  ),
  Teacher(
    initials: 'خز',
    name: 'خالد زين',
    subject: 'التاريخ',
    badgeColor: Color(0xFFFAECE7),
    badgeTextColor: Color(0xFF993C1D),
    email: 'k.zein@scolaze.edu',
    phone: '0995 678 901',
    employeeId: 'TCH-1019',
    joined: 'أغسطس 2018',
  ),
  Teacher(
    initials: 'سم',
    name: 'سارة مصطفى',
    subject: 'الفيزياء',
    badgeColor: Color(0xFFFBEAF0),
    badgeTextColor: Color(0xFF993556),
    email: 's.mustafa@scolaze.edu',
    phone: '0977 789 012',
    employeeId: 'TCH-1053',
    joined: 'فبراير 2023',
  ),
];

// ─── Colors ───────────────────────────────────────────────────────────────────

const Color kPurpleDark = Color(0xFF4A1A8D);
const Color kPurpleMid = Color(0xFF7B2FBE);
const Color kPurpleLight = Color(0xFFECE9FF);
const Color kPurpleAccent = Color(0xFF6B3FBF);
const Color kBg = Color(0xFFF5F4FB);
const Color kCardBorder = Color(0xFFE8E4F7);
const Color kSubText = Color(0xFF9580C8);
const Color kHintText = Color(0xFFB0A8D0);

// ─── Teachers Screen ─────────────────────────────────────────────────────────

class TeachersScreen extends StatefulWidget {
  const TeachersScreen({super.key});

  @override
  State<TeachersScreen> createState() => _TeachersScreenState();
}

class _TeachersScreenState extends State<TeachersScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  List<Teacher> get _filtered => _query.isEmpty
      ? teachers
      : teachers
            .where((t) => t.name.contains(_query) || t.subject.contains(_query))
            .toList();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: kBg,
        body: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildSearch(),
                  _buildStats(),
                  _buildSectionLabel(),
                  ..._filtered.map((t) => _TeacherCard(teacher: t)),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [kPurpleDark, kPurpleMid, Color(0xFF9B3FD4)],
        ),
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        right: 20,
        left: 20,
        bottom: 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // زر الرجوع المتوافق مع اتجاه الـ RTL العربي
              GestureDetector(
                onTap: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  }
                },
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 20,
                ),
              ),

              // Logo في أعلى اليسار
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.school_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'SCOLAZE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'الأساتذة المدرسين',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  // ── Search ─────────────────────────────────────────────────────────────────

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE0DCF5), width: 0.5),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            const Icon(Icons.search_rounded, color: kSubText, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _searchController,
                textDirection: TextDirection.rtl,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'ابحث بالاسم أو المادة...',
                  hintStyle: TextStyle(color: kHintText, fontSize: 13),
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
                style: const TextStyle(fontSize: 13),
                onChanged: (v) {
                  setState(() {
                    _query = v.trim();
                  });
                  // ملاحظة للربط اللاحق: هنا سيتم استدعاء الـ bloc event بدلاً من setState
                  // context.read<TeachersBloc>().add(SearchTeachersEvent(query: v.trim()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Stats ──────────────────────────────────────────────────────────────────

  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: _StatPill(
              icon: Icons.people_alt_outlined,
              iconBg: kPurpleLight,
              iconColor: kPurpleAccent,
              value: '${teachers.length}',
              label: 'أستاذ',
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _StatPill(
              icon: Icons.menu_book_rounded,
              iconBg: const Color(0xFFE3F7EF),
              iconColor: const Color(0xFF1D9E75),
              value: '${teachers.map((t) => t.subject).toSet().length}',
              label: 'مادة',
            ),
          ),
        ],
      ),
    );
  }

  // ── Section label ──────────────────────────────────────────────────────────

  Widget _buildSectionLabel() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'جميع الأساتذة',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

// ─── Stat Pill ────────────────────────────────────────────────────────────────

class _StatPill extends StatelessWidget {
  final IconData icon;
  final Color iconBg, iconColor;
  final String value, label;

  const _StatPill({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0DCF5), width: 0.5),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 15),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                label,
                style: const TextStyle(fontSize: 10, color: kSubText),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Teacher Card ─────────────────────────────────────────────────────────────

class _TeacherCard extends StatelessWidget {
  final Teacher teacher;
  const _TeacherCard({required this.teacher});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: GestureDetector(
        onTap: () => _openDetail(context),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: kCardBorder, width: 0.5),
          ),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: kPurpleLight,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFFDDD8F5),
                    width: 1.5,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  teacher.initials,
                  style: const TextStyle(
                    color: kPurpleAccent,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      teacher.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(
                          Icons.menu_book_outlined,
                          size: 11,
                          color: kSubText,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          teacher.subject,
                          style: const TextStyle(fontSize: 12, color: kSubText),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.mail_outline_rounded,
                          size: 11,
                          color: kHintText,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            teacher.email,
                            textDirection: TextDirection.ltr,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontSize: 11,
                              color: kHintText,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: teacher.badgeColor,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  teacher.subject.split(' ').last,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: teacher.badgeTextColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openDetail(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: const Color(0xFF1E0A3C).withValues(alpha: 0.45),
      builder: (_) => TeacherDetailSheet(teacher: teacher),
    );
  }
}

// ─── Teacher Detail Sheet ─────────────────────────────────────────────────────

class TeacherDetailSheet extends StatelessWidget {
  final Teacher teacher;
  const TeacherDetailSheet({super.key, required this.teacher});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        decoration: const BoxDecoration(
          color: kBg,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHero(context),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    label: 'معلومات التواصل',
                    icon: Icons.badge_outlined,
                    fields: [
                      _FieldData(
                        icon: Icons.mail_outline_rounded,
                        iconBg: kPurpleLight,
                        iconColor: kPurpleAccent,
                        key: 'البريد الإلكتروني',
                        value: teacher.email,
                        ltr: true,
                      ),
                      _FieldData(
                        icon: Icons.phone_outlined,
                        iconBg: const Color(0xFFE6F1FB),
                        iconColor: const Color(0xFF185FA5),
                        key: 'رقم الهاتف',
                        value: teacher.phone,
                        ltr: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    label: 'المعلومات الأكاديمية',
                    icon: Icons.school_outlined,
                    fields: [
                      _FieldData(
                        icon: Icons.menu_book_rounded,
                        iconBg: const Color(0xFFE3F7EF),
                        iconColor: const Color(0xFF1D9E75),
                        key: 'المادة',
                        value: teacher.subject,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [kPurpleDark, kPurpleMid],
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 36),
      child: Stack(
        children: [
          // Close button
          Positioned(
            left: 0,
            top: 0,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close_rounded,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
          ),
          // Content
          Column(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.4),
                    width: 2,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  teacher.initials,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: kPurpleAccent,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                teacher.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.menu_book_rounded,
                      color: Colors.white70,
                      size: 13,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      teacher.subject,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required String label,
    required IconData icon,
    required List<_FieldData> fields,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kCardBorder, width: 0.5),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label
          Row(
            children: [
              Icon(icon, size: 13, color: kSubText),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(fontSize: 11, color: kSubText),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...fields.asMap().entries.map((e) {
            final isLast = e.key == fields.length - 1;
            return Column(
              children: [
                _buildField(e.value),
                if (!isLast)
                  const Divider(
                    height: 1,
                    color: Color(0xFFF0ECFF),
                    thickness: 0.5,
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildField(_FieldData f) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: f.iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(f.icon, color: f.iconColor, size: 14),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  f.key,
                  style: const TextStyle(fontSize: 11, color: kSubText),
                ),
                const SizedBox(height: 2),
                Text(
                  f.value,
                  textDirection: f.ltr ? TextDirection.ltr : TextDirection.rtl,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldData {
  final IconData icon;
  final Color iconBg, iconColor;
  final String key, value;
  final bool ltr;
  const _FieldData({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.key,
    required this.value,
    this.ltr = false,
  });
}
