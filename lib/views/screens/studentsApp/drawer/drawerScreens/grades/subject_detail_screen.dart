import 'package:flutter/material.dart';
import 'grades_screen.dart';

// ═══════════════════════════════════════════════════════════
//  شاشة تفاصيل المادة
//  - تعرض فصلاً واحداً فقط (الذي دخل منه المستخدم)
//  - لا يوجد مجموع فصل ولا معدل عام — فقط 4 بطاقات علامات
// ═══════════════════════════════════════════════════════════

class SubjectDetailScreen extends StatelessWidget {
  final SubjectDetail subject;
  final int initialSemester; // 1 أو 2 يأتي من الشاشة الرئيسية

  const SubjectDetailScreen({
    super.key,
    required this.subject,
    required this.initialSemester,
  });

  SubjectDetail get s => subject;

  // علامات الفصل المحدد
  double get _exam => initialSemester == 1 ? s.exam1 : s.exam2;
  double get _quiz => initialSemester == 1 ? s.quiz1 : s.quiz2;
  double get _oral => initialSemester == 1 ? s.oral1 : s.oral2;
  double get _homework => initialSemester == 1 ? s.homework1 : s.homework2;

  String get _semLabel => initialSemester == 1 ? 'الفصل الأول' : 'الفصل الثاني';

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F3FF),
        body: Column(
          children: [
            _header(context),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // شريط الفصل المحدد (للعرض فقط — لا يتغير)
                    _semesterBadge(),
                    const SizedBox(height: 20),
                    // عنوان
                    _sectionTitle('تفاصيل علامات $_semLabel'),
                    const SizedBox(height: 14),
                    // 4 بطاقات العلامات
                    _gradesGrid(),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── الهيدر بلون المادة ────────────────────────────────────
  Widget _header(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [s.color, s.color.withValues(alpha: 0.75)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
            color: s.color.withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned(
              top: -50,
              left: -40,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.06),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // زر الرجوع — يمين
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ),
                  // أيقونة المادة + الاسم — وسط
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                            width: 1.5,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            s.emoji,
                            textAlign: TextAlign.center,
                            textScaler: TextScaler.noScaling,
                            style: const TextStyle(fontSize: 28, height: 1.0),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        s.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _semLabel,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── شارة الفصل ───────────────────────────────────────────
  Widget _semesterBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: s.color.withValues(alpha: 0.3), width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A7C3AED),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [s.color, s.color.withValues(alpha: 0.7)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: s.color.withValues(alpha: 0.25),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              _semLabel,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: s.bgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    s.emoji,
                    textScaler: TextScaler.noScaling,
                    style: const TextStyle(fontSize: 18, height: 1.0),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                s.name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E1048),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── عنوان القسم ───────────────────────────────────────────
  Widget _sectionTitle(String t) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [s.color, s.color.withValues(alpha: 0.4)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          t,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E1048),
          ),
        ),
      ],
    );
  }

  // ── شبكة بطاقات العلامات الأربع ──────────────────────────
  Widget _gradesGrid() {
    final items = [
      _GradeItem(
        label: initialSemester == 1
            ? 'علامة المذاكرة الأولى'
            : 'علامة المذاكرة الثانية',
        value: _quiz,
        max: 20,
        icon: '📝',
        color: const Color(0xFF6D28D9),
        bg: const Color(0xFFEDE9FE),
      ),
      _GradeItem(
        label: initialSemester == 1
            ? 'علامة الامتحان الأول'
            : 'علامة الامتحان الثاني',
        value: _exam,
        max: 50,
        icon: '📋',
        color: s.color,
        bg: s.bgColor,
      ),
      _GradeItem(
        label: 'علامة الشفهي',
        value: _oral,
        max: 5,
        icon: '🎤',
        color: const Color(0xFF0891B2),
        bg: const Color(0xFFECFEFF),
      ),
      _GradeItem(
        label: 'الوظائف',
        value: _homework,
        max: 5,
        icon: '📚',
        color: const Color(0xFFD97706),
        bg: const Color(0xFFFFFBEB),
      ),
    ];

    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      childAspectRatio: 1.15,
      physics: const NeverScrollableScrollPhysics(),
      children: items.map(_gradeCard).toList(),
    );
  }

  Widget _gradeCard(_GradeItem item) {
    final pct = (item.value / item.max * 100).clamp(0.0, 100.0);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE9E4FA), width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A7C3AED),
            blurRadius: 12,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // الأيقونة + النسبة
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: item.bg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${pct.toStringAsFixed(0)}%',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: item.color,
                  ),
                ),
              ),
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: item.bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    item.icon,
                    textScaler: TextScaler.noScaling,
                    style: const TextStyle(fontSize: 20, height: 1.0),
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          // العلامة الرقمية
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '/${item.max.toInt()}',
                style: const TextStyle(fontSize: 12, color: Color(0xFF7C6AAA)),
              ),
              const SizedBox(width: 2),
              Text(
                item.value.toStringAsFixed(0),
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  color: item.color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          // اسم العلامة
          Text(
            item.label,
            textAlign: TextAlign.right,
            maxLines: 2,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Color(0xFF7C6AAA),
            ),
          ),
          const SizedBox(height: 8),
          // شريط التقدم
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: Stack(
              children: [
                Container(height: 6, color: item.bg),
                FractionallySizedBox(
                  widthFactor: pct / 100,
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [item.color, item.color.withValues(alpha: 0.5)],
                      ),
                      borderRadius: BorderRadius.circular(5),
                    ),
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

// ── Helper داخلي ─────────────────────────────────────────────
class _GradeItem {
  final String label, icon;
  final double value, max;
  final Color color, bg;
  const _GradeItem({
    required this.label,
    required this.value,
    required this.max,
    required this.icon,
    required this.color,
    required this.bg,
  });
}
