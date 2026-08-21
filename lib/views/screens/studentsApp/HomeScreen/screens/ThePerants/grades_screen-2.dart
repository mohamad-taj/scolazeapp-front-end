import 'package:flutter/material.dart';

import 'parents_home_screen.dart';

// ─── خانة توثيق العلامات ────────────────────────────────────

class _GradeItem {
  final String subject;
  final String icon;
  final String teacher;
  final int score;
  final String grade;
  final Color c1, c2, iconBg, scoreColor;

  const _GradeItem({
    required this.subject, required this.icon, required this.teacher,
    required this.score, required this.grade,
    required this.c1, required this.c2, required this.iconBg, required this.scoreColor,
  });
}

class GradesScreen extends StatefulWidget {
  const GradesScreen({super.key});
  @override
  State<GradesScreen> createState() => _GradesScreenState();
}

class _GradesScreenState extends State<GradesScreen> {
  final List<bool> _checked = List.filled(6, false);

  static const _grades = [
    _GradeItem(subject: 'الرياضيات', icon: '📐', teacher: 'أ. عمر الحسن',
        score: 92, grade: 'A+', c1: AppColors.p2, c2: AppColors.p5,
        iconBg: Color(0xFFF3F0FF), scoreColor: AppColors.p2),
    _GradeItem(subject: 'الفيزياء', icon: '⚡', teacher: 'أ. خالد الزيد',
        score: 88, grade: 'A', c1: AppColors.cyan, c2: AppColors.p5,
        iconBg: AppColors.cyanBg, scoreColor: AppColors.cyan),
    _GradeItem(subject: 'اللغة العربية', icon: '📚', teacher: 'أ. ليلى المصري',
        score: 95, grade: 'A+', c1: AppColors.gold, c2: AppColors.gold2,
        iconBg: AppColors.goldBg, scoreColor: AppColors.gold),
    _GradeItem(subject: 'الكيمياء', icon: '🧪', teacher: 'أ. سارة النجار',
        score: 79, grade: 'B+', c1: AppColors.green, c2: AppColors.green2,
        iconBg: AppColors.greenBg, scoreColor: AppColors.green),
    _GradeItem(subject: 'اللغة الإنجليزية', icon: '🌍', teacher: 'أ. ريم منصور',
        score: 91, grade: 'A', c1: AppColors.p3, c2: AppColors.p6,
        iconBg: AppColors.p6, scoreColor: AppColors.p3),
    _GradeItem(subject: 'التربية الإسلامية', icon: '🕌', teacher: 'أ. أحمد سالم',
        score: 100, grade: 'A+', c1: AppColors.green, c2: AppColors.green2,
        iconBg: AppColors.greenBg, scoreColor: AppColors.green),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          AppHeader(
            title: 'توثيق علامات الشهر الأول', subtitle: 'نتائج تقييم الطالب الأكاديمي',
            icon: '📊', showBack: true,
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  _summaryBanner(),
                  const SectionHeader(title: 'تفاصيل المواد والعلامات', badge: '6 مواد'),
                  ...List.generate(_grades.length, (index) => _gradeCard(index)),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          _bottomAction(),
        ],
      ),
    );
  }

  Widget _summaryBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [AppColors.p2, AppColors.p4]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Color(0x227C3AED), blurRadius: 12, offset: Offset(0, 4))],
      ),
      child: const Row(
        textDirection: TextDirection.rtl,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('المعدل الحالي المستحق', style: TextStyle(fontSize: 11, color: Colors.white70)),
              SizedBox(height: 2),
              Text('90.83% (ممتاز)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white)),
            ],
          ),
          Row(
            textDirection: TextDirection.rtl,
            children: [
              Icon(Icons.stars_rounded, color: AppColors.gold2, size: 28),
              SizedBox(width: 8),
              Text('الترتيب: الثالث', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
            ],
          )
        ],
      ),
    );
  }

  Widget _gradeCard(int index) {
    final g = _grades[index];
    final isChecked = _checked[index];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isChecked ? AppColors.green.withValues(alpha: 0.3) : AppColors.border, width: 1.5),
        boxShadow: const [BoxShadow(color: Color(0x0A7C3AED), blurRadius: 10, offset: Offset(0, 3))],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              textDirection: TextDirection.rtl,
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(color: g.iconBg, borderRadius: BorderRadius.circular(14)),
                  child: Center(child: Text(g.icon, style: const TextStyle(fontSize: 22))),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(g.subject, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.text)),
                      const SizedBox(height: 2),
                      Text(g.teacher, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  children: [
                    Text('${g.score}/100', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: g.scoreColor)),
                    Text('التقدير: ${g.grade}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.muted)),
                  ],
                ),
              ],
            ),
          ),
          Container(height: 1, color: AppColors.border),
          GestureDetector(
            onTap: () => setState(() => _checked[index] = !_checked[index]),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              color: isChecked ? AppColors.greenBg.withValues(alpha: 0.5) : Colors.transparent,
              child: Row(
                textDirection: TextDirection.rtl,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('توقيع ولي الأمر بالعلم والاطلاع', style: TextStyle(fontSize: 11, color: AppColors.muted, fontWeight: FontWeight.w600)),
                  Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      Icon(isChecked ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded,
                          color: isChecked ? AppColors.green : AppColors.muted, size: 18),
                      const SizedBox(width: 6),
                      Text(isChecked ? 'تم الاطلاع والتوثيق' : 'اضغط للتوثيق بالعلم',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: isChecked ? AppColors.green : AppColors.muted)),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCheckRow(String label, IconData icon, Color color) {
    return Row(
      textDirection: TextDirection.rtl,
      children: [
        Icon(icon, color: color, size: 14),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _bottomAction() {
    final count = _checked.where((c) => c).length;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.border, width: 1.5)),
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('حالة التوقيع الإجمالي', style: TextStyle(fontSize: 10, color: AppColors.muted)),
              const SizedBox(height: 2),
              count == 6 
                  ? _buildCheckRow('تم توثيق الكل بنجاح', Icons.verified_rounded, AppColors.green)
                  : _buildCheckRow('تم توثيق $count من أصل 6 مواد', Icons.info_outline_rounded, AppColors.p2),
            ],
          ),
          GestureDetector(
            onTap: () {
              setState(() => _checked.fillRange(0, 6, true));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('✅ تم تأكيد الاطلاع على جميع العلامات',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w700)),
                  backgroundColor: AppColors.green,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  behavior: SnackBarBehavior.floating,
                  margin: const EdgeInsets.all(16),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.p2, AppColors.p3]),
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [BoxShadow(color: Color(0x447C3AED), blurRadius: 12, offset: Offset(0, 4))],
              ),
              child: const Text('تأكيد الجميع ✓',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}