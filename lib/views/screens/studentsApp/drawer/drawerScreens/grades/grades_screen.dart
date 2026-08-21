import 'package:flutter/material.dart';
import 'subject_detail_screen.dart';

// ═══════════════════════════════════════════════════════════
//  نماذج البيانات
// ═══════════════════════════════════════════════════════════

class SubjectDetail {
  final String name;
  final String emoji;
  final Color color;
  final Color bgColor;
  // الفصل الأول
  final double exam1;
  final double quiz1;
  final double oral1;
  final double homework1;
  // الفصل الثاني
  final double exam2;
  final double quiz2;
  final double oral2;
  final double homework2;

  const SubjectDetail({
    required this.name,
    required this.emoji,
    required this.color,
    required this.bgColor,
    required this.exam1,
    required this.quiz1,
    required this.oral1,
    required this.homework1,
    required this.exam2,
    required this.quiz2,
    required this.oral2,
    required this.homework2,
  });

  double get total1 => exam1 + quiz1 + oral1 + homework1;
  double get total2 => exam2 + quiz2 + oral2 + homework2;
  double get overallAvg => (total1 + total2) / 2;
  bool get isPassing => overallAvg >= 60;
}

// ═══════════════════════════════════════════════════════════
//  البيانات التجريبية
// ═══════════════════════════════════════════════════════════

const _subjects = [
  SubjectDetail(
    name: 'الرياضيات',
    emoji: '📐',
    color: Color(0xFF8E22DB),
    bgColor: Color(0xFFF0E6FF),
    exam1: 45,
    quiz1: 18,
    oral1: 9,
    homework1: 8,
    exam2: 47,
    quiz2: 19,
    oral2: 9,
    homework2: 9,
  ),
  SubjectDetail(
    name: 'الفيزياء',
    emoji: '⚡',
    color: Color(0xFF0891B2),
    bgColor: Color(0xFFECFEFF),
    exam1: 43,
    quiz1: 17,
    oral1: 8,
    homework1: 9,
    exam2: 45,
    quiz2: 18,
    oral2: 9,
    homework2: 9,
  ),
  SubjectDetail(
    name: 'الكيمياء',
    emoji: '🧪',
    color: Color(0xFF059669),
    bgColor: Color(0xFFF0FDF4),
    exam1: 42,
    quiz1: 16,
    oral1: 9,
    homework1: 8,
    exam2: 44,
    quiz2: 17,
    oral2: 9,
    homework2: 8,
  ),
  SubjectDetail(
    name: 'اللغة العربية',
    emoji: '📖',
    color: Color(0xFFD97706),
    bgColor: Color(0xFFFFFBEB),
    exam1: 44,
    quiz1: 18,
    oral1: 9,
    homework1: 9,
    exam2: 46,
    quiz2: 19,
    oral2: 9,
    homework2: 9,
  ),
  SubjectDetail(
    name: 'اللغة الإنجليزية',
    emoji: '🌐',
    color: Color(0xFFBE185D),
    bgColor: Color(0xFFFDF2F8),
    exam1: 38,
    quiz1: 16,
    oral1: 8,
    homework1: 8,
    exam2: 40,
    quiz2: 17,
    oral2: 8,
    homework2: 9,
  ),
  SubjectDetail(
    name: 'الأحياء',
    emoji: '🧬',
    color: Color(0xFF0D9488),
    bgColor: Color(0xFFF0FDFA),
    exam1: 44,
    quiz1: 18,
    oral1: 9,
    homework1: 8,
    exam2: 45,
    quiz2: 18,
    oral2: 9,
    homework2: 9,
  ),
];

// ═══════════════════════════════════════════════════════════
//  الشاشة الرئيسية — قائمة المواد
// ═══════════════════════════════════════════════════════════

class GradesScreenContainer extends StatefulWidget {
  const GradesScreenContainer({super.key});
  @override
  State<GradesScreenContainer> createState() => _GradesScreenContainerState();
}

class _GradesScreenContainerState extends State<GradesScreenContainer> {
  int _sem = 1; // 1 أو 2

  double get _semAvg {
    double sum = 0;
    for (final s in _subjects) {
      sum += _sem == 1 ? s.total1 : s.total2;
    }
    return sum / _subjects.length;
  }

  double get _overallAvg {
    double sum = 0;
    for (final s in _subjects) {
      sum += s.overallAvg;
    }
    return sum / _subjects.length;
  }

  bool get _isPassingOverall => _overallAvg >= 60;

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
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // معدل الفصل الحالي
                    _semesterAvgCard(),
                    const SizedBox(height: 20),

                    // عنوان قائمة المواد
                    _sectionTitle('اضغط على المادة لعرض تفاصيل العلامات'),
                    const SizedBox(height: 12),

                    // بطاقات المواد
                    ..._subjects.map(
                      (s) => _SubjectTile(
                        subject: s,
                        semester: _sem,
                        onTap: () => Navigator.push(
                          context,
                          _slideRoute(
                            SubjectDetailScreen(
                              subject: s,
                              initialSemester: _sem,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // المعدل العام الكلي + ناجح/راسب
                    _overallCard(),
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

  // ── الهيدر ────────────────────────────────────────────────
  Widget _header(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF8E22DB), Color(0xFF6E0CAA), Color(0xFF9333EA)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
            color: Color(0x557C3AED),
            blurRadius: 24,
            offset: Offset(0, 8),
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
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.06),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // زر الرجوع + العنوان
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.maybePop(context),
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.3),
                            ),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Text(
                        'المعدل والعلامات',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  // اسم الطالب
                  const Text(
                    'أحمد محمد',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'الصف الثالث الثانوي — علمي',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 18),
                  // محدد الفصل
                  _semesterSelector(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── محدد الفصل ───────────────────────────────────────────
  Widget _semesterSelector() {
    return Row(
      children: [
        _SemBtn(
          label: 'الفصل الأول',
          active: _sem == 1,
          onTap: () => setState(() => _sem = 1),
        ),
        const SizedBox(width: 10),
        _SemBtn(
          label: 'الفصل الثاني',
          active: _sem == 2,
          onTap: () => setState(() => _sem = 2),
        ),
      ],
    );
  }

  // ── بطاقة معدل الفصل ─────────────────────────────────────
  Widget _semesterAvgCard() {
    final avg = _semAvg;
    final pct = (avg / 80 * 100).clamp(0, 100);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color.fromARGB(255, 164, 62, 238), Color(0xFF6E0CAA)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x447C3AED),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'الفصل ${_sem == 1 ? "الأول" : "الثاني"}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'معدل الفصل',
                    style: TextStyle(color: Color(0xBFFFFFFF), fontSize: 11),
                  ),
                  Text(
                    avg.toStringAsFixed(1),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          // شريط التقدم
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Stack(
              children: [
                Container(
                  height: 8,
                  color: Colors.white.withValues(alpha: 0.15),
                ),
                FractionallySizedBox(
                  widthFactor: pct / 100,
                  child: Container(
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${pct.toStringAsFixed(0)}%',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 11,
                ),
              ),
              Text(
                'من 80 درجة',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 11,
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
            gradient: const LinearGradient(
              colors: [Color(0xFF6D28D9), Color(0xFFA78BFA)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            t,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E1048),
            ),
          ),
        ),
      ],
    );
  }

  // ── بطاقة المعدل العام الكلي ──────────────────────────────
  Widget _overallCard() {
    final avg = _overallAvg;
    final pass = _isPassingOverall;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: pass
              ? const Color(0xFF059669).withValues(alpha: 0.3)
              : const Color(0xFFDC2626).withValues(alpha: 0.3),
          width: 1.5,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A7C3AED),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // شريط علوي ملوّن
          Container(
            height: 4,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: pass
                    ? [const Color(0xFF059669), const Color(0xFF34D399)]
                    : [const Color(0xFFDC2626), const Color(0xFFF87171)],
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // ناجح / راسب
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: pass
                        ? [const Color(0xFF059669), const Color(0xFF34D399)]
                        : [const Color(0xFFDC2626), const Color(0xFFF87171)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color:
                          (pass
                                  ? const Color(0xFF059669)
                                  : const Color(0xFFDC2626))
                              .withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Text(
                      pass ? '🎉' : '⚠️',
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      pass ? 'ناجح' : 'راسب',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              // المعدل الكلي
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'المعدل العام الكلي',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF7C6AAA),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    avg.toStringAsFixed(1),
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: pass
                          ? const Color(0xFF059669)
                          : const Color(0xFFDC2626),
                    ),
                  ),
                  Text(
                    'من 80 درجة',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF7C6AAA),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(color: Color(0xFFE9E4FA)),
          const SizedBox(height: 10),
          Text(
            pass
                ? 'أحسنت! معدلك فوق الحد الأدنى للنجاح (60)'
                : 'معدلك أقل من حد النجاح (60)، يرجى التواصل مع الإدارة',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: pass ? const Color(0xFF059669) : const Color(0xFFDC2626),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  بطاقة المادة في القائمة (قابلة للضغط)
// ═══════════════════════════════════════════════════════════

class _SubjectTile extends StatelessWidget {
  final SubjectDetail subject;
  final int semester;
  final VoidCallback onTap;

  const _SubjectTile({
    required this.subject,
    required this.semester,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final total = semester == 1 ? subject.total1 : subject.total2;
    final pct = (total / 80 * 100).clamp(0.0, 100.0);
    final isPassing = total >= 48; // 60% من 80

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: subject.color.withValues(alpha: 0.12),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: subject.color.withValues(alpha: 0.16),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
          const BoxShadow(
            color: Color(0x0D1E1048),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            splashColor: subject.color.withValues(alpha: 0.08),
            highlightColor: subject.color.withValues(alpha: 0.04),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  // شريط اللون الجانبي
                  Container(
                    width: 5,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          subject.color,
                          subject.color.withValues(alpha: 0.35),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 14, 12, 14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // أيقونة المادة
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [subject.bgColor, Colors.white],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: subject.color.withValues(alpha: 0.16),
                                width: 1,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                subject.emoji,
                                style: const TextStyle(fontSize: 24),
                              ),
                            ),
                          ),
                          const SizedBox(width: 13),
                          // الاسم والشريط
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  subject.name,
                                  style: const TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF1E1048),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                // شريط التقدم
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Stack(
                                    children: [
                                      Container(
                                        height: 7,
                                        color: subject.bgColor,
                                      ),
                                      FractionallySizedBox(
                                        widthFactor: pct / 100,
                                        child: Container(
                                          height: 7,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                subject.color,
                                                subject.color.withValues(
                                                  alpha: 0.6,
                                                ),
                                              ],
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: subject.color.withValues(
                                                  alpha: 0.4,
                                                ),
                                                blurRadius: 4,
                                                offset: const Offset(0, 1),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isPassing
                                            ? const Color(0xFFF0FDF4)
                                            : const Color(0xFFFFF1F2),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            isPassing
                                                ? Icons.check_circle_rounded
                                                : Icons.error_rounded,
                                            size: 11,
                                            color: isPassing
                                                ? const Color(0xFF059669)
                                                : const Color(0xFFDC2626),
                                          ),
                                          const SizedBox(width: 3),
                                          Text(
                                            isPassing ? 'ناجح' : 'راسب',
                                            style: TextStyle(
                                              fontSize: 9.5,
                                              fontWeight: FontWeight.w700,
                                              color: isPassing
                                                  ? const Color(0xFF059669)
                                                  : const Color(0xFFDC2626),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      '${pct.toStringAsFixed(0)}%',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: subject.color,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          // فاصل رأسي رفيع
                          Container(
                            width: 1,
                            height: 38,
                            color: const Color(0xFFEDE7FB),
                          ),
                          const SizedBox(width: 12),
                          // الدرجة الإجمالية + سهم
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                total.toStringAsFixed(0),
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                  color: subject.color,
                                  height: 1,
                                ),
                              ),
                              Text(
                                'من 80',
                                style: TextStyle(
                                  fontSize: 8.5,
                                  fontWeight: FontWeight.w600,
                                  color: subject.color.withValues(alpha: 0.55),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                width: 26,
                                height: 26,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      subject.color,
                                      subject.color.withValues(alpha: 0.65),
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: subject.color.withValues(
                                        alpha: 0.35,
                                      ),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.arrow_back_ios_new,
                                  color: Colors.white,
                                  size: 11,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
//  شاشة تفاصيل المادة
// ═══════════════════════════════════════════════════════════

// ═══════════════════════════════════════════════════════════
//  Helpers
// ═══════════════════════════════════════════════════════════

// ignore: unused_element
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

class _SemBtn extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  final Color? activeColor;

  const _SemBtn({
    required this.label,
    required this.active,
    required this.onTap,
  }) : activeColor = null;

  @override
  Widget build(BuildContext context) {
    final c = activeColor ?? const Color(0xFF6D28D9);
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 11),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: active
                ? LinearGradient(colors: [c, c.withValues(alpha: 0.75)])
                : null,
            color: active ? null : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: c.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : [],
          ),
          child: Text(
            label,
            style: TextStyle(
              color: active ? Colors.white : const Color(0xFF7C6AAA),
              fontSize: 12,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

PageRoute _slideRoute(Widget screen) {
  return PageRouteBuilder(
    pageBuilder: (_, a, _) => screen,
    transitionsBuilder: (_, a, _, child) => SlideTransition(
      position: Tween(
        begin: const Offset(-1.0, 0.0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: a, curve: Curves.easeInOutCubic)),
      child: child,
    ),
    transitionDuration: const Duration(milliseconds: 380),
  );
}
