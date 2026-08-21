import 'package:flutter/material.dart';

// =============================================
// MODEL
// =============================================
enum HomeworkPriority { urgent, medium, normal }

class HomeworkModel {
  final String subject;
  final String teacherName;
  final String classInfo;
  final String lessonName;
  final String publishTime;
  final String description;
  final DateTime deadline;
  final HomeworkPriority priority;

  HomeworkModel({
    required this.subject,
    required this.teacherName,
    required this.classInfo,
    required this.lessonName,
    required this.publishTime,
    required this.description,
    required this.deadline,
    required this.priority,
  });

  bool get isDone => DateTime.now().isAfter(deadline);
}

// =============================================
// MOCK DATA — احذف هذا عند الربط مع الباك إند
// =============================================
final List<HomeworkModel> mockHomework = [
  // ── قيد التسليم (مواعيد مستقبلية) ──────────────────────────
  HomeworkModel(
    subject: 'فيزياء',
    teacherName: 'أ. عمر الرشيد',
    classInfo: 'الأول الثانوي — شعبة أ',
    lessonName: 'قوانين نيوتن',
    publishTime: '09:00 ص',
    description:
        'احل المسائل من الصفحة 72 إلى 75 مع رسم مخططات القوى لكل مسألة.',
    deadline: DateTime(2027, 8, 1),
    priority: HomeworkPriority.urgent,
  ),
  HomeworkModel(
    subject: 'تاريخ',
    teacherName: 'أ. نورة الحربي',
    classInfo: 'الأول الثانوي — شعبة أ',
    lessonName: 'الدولة العثمانية',
    publishTime: '11:00 ص',
    description: 'اكتب بحثاً لا يقل عن صفحتين عن أسباب سقوط الدولة العثمانية.',
    deadline: DateTime(2027, 8, 10),
    priority: HomeworkPriority.normal,
  ),
  // ── مكتملة (مواعيد منتهية) ───────────────────────────────────
  HomeworkModel(
    subject: 'رياضيات',
    teacherName: 'أ. محمد الأحمد',
    classInfo: 'الأول الثانوي — شعبة أ',
    lessonName: 'المعادلات التربيعية',
    publishTime: '10:30 ص',
    description:
        'حل تمارين الفصل الثالث من الصفحة 45 إلى 48، مع إظهار خطوات الحل كاملة.',
    deadline: DateTime(2025, 6, 20),
    priority: HomeworkPriority.urgent,
  ),
  HomeworkModel(
    subject: 'علوم',
    teacherName: 'أ. سارة العمري',
    classInfo: 'الأول الثانوي — شعبة أ',
    lessonName: 'الخلية وأجزاؤها',
    publishTime: '08:15 ص',
    description:
        'اكتب تقريراً مختصراً عن أجزاء الخلية النباتية والحيوانية مع رسم توضيحي.',
    deadline: DateTime(2025, 7, 5),
    priority: HomeworkPriority.medium,
  ),
  HomeworkModel(
    subject: 'لغة عربية',
    teacherName: 'أ. خالد النمر',
    classInfo: 'الأول الثانوي — شعبة أ',
    lessonName: 'النحو والصرف',
    publishTime: '01:00 م',
    description: 'أعرب الجمل الواردة في صفحة 60 وحدد نوع كل كلمة مع ذكر السبب.',
    deadline: DateTime(2025, 7, 10),
    priority: HomeworkPriority.normal,
  ),
];

// =============================================
// MAIN SCREEN
// =============================================
class StudentHomeworkScreen extends StatefulWidget {
  const StudentHomeworkScreen({super.key});

  @override
  State<StudentHomeworkScreen> createState() => _StudentHomeworkScreenState();
}

class _StudentHomeworkScreenState extends State<StudentHomeworkScreen> {
  bool _showPending = true; // true = قيد التسليم ، false = مكتملة

  @override
  Widget build(BuildContext context) {
    final pending = mockHomework.where((h) => !h.isDone).toList();
    final done = mockHomework.where((h) => h.isDone).toList();
    final list = _showPending ? pending : done;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F5FF),
        body: Column(
          children: [
            _buildHeader(context),
            // ── Toggle ──────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 4),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE9FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(4),
                child: Row(
                  children: [
                    _TabBtn(
                      label: 'قيد التسليم',
                      count: pending.length,
                      active: _showPending,
                      onTap: () => setState(() => _showPending = true),
                    ),
                    _TabBtn(
                      label: 'مكتملة',
                      count: done.length,
                      active: !_showPending,
                      onTap: () => setState(() => _showPending = false),
                    ),
                  ],
                ),
              ),
            ),
            // ── List ─────────────────────────────────────────────
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 20),
                children: [
                  if (list.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 60),
                      child: Column(
                        children: [
                          Icon(
                            Icons.inbox_outlined,
                            size: 48,
                            color: Colors.purple.shade200,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            _showPending
                                ? 'لا توجد وظائف قيد التسليم'
                                : 'لا توجد وظائف مكتملة',
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF9B7FCC),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...list.map(
                      (h) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _HomeworkCard(homework: h),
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

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: const Color(0xFF7B2FBE),
      padding: const EdgeInsets.only(top: 40, bottom: 20, right: 18, left: 18),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const Expanded(
            child: Column(
              children: [
                Text(
                  'الوظائف',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'جميع وظائفك الدراسية',
                  style: TextStyle(color: Colors.white60, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 26),
        ],
      ),
    );
  }
}

// =============================================
// TAB BUTTON
// =============================================
class _TabBtn extends StatelessWidget {
  final String label;
  final int count;
  final bool active;
  final VoidCallback onTap;

  const _TabBtn({
    required this.label,
    required this.count,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF6E0CAA) : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: active ? Colors.white : const Color(0xFF7B2FBE),
                ),
              ),
              const SizedBox(width: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: active
                      ? Colors.white.withValues(alpha: 0.25)
                      : const Color(0xFF6E0CAA).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: active ? Colors.white : const Color(0xFF6E0CAA),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================
// HOMEWORK CARD WIDGET
// =============================================
class _HomeworkCard extends StatelessWidget {
  final HomeworkModel homework;

  const _HomeworkCard({required this.homework});

  @override
  Widget build(BuildContext context) {
    final isDone = homework.isDone;
    final headerColor = isDone
        ? const Color(0xFF6E0CAA)
        : const Color(0xFF7B2FBE);

    return GestureDetector(
      onTap: () => _showDetail(context),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE0C8FF), width: 0.5),
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: headerColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    homework.subject,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        color: Colors.white60,
                        size: 13,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        homework.publishTime,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Body
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _InfoRow(
                    icon: Icons.person_outline,
                    text: homework.teacherName,
                    isDone: isDone,
                  ),
                  const SizedBox(height: 6),
                  _InfoRow(
                    icon: Icons.school_outlined,
                    text: homework.classInfo,
                    isDone: isDone,
                  ),
                  const SizedBox(height: 6),
                  _InfoRow(
                    icon: Icons.description_outlined,
                    text: homework.lessonName,
                    isDone: isDone,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F5FF),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: const Color(0xFFE8D8FF),
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      homework.description,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDone ? Colors.grey : const Color(0xFF444444),
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Footer
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: Color(0xFFF0E0FF), width: 0.5),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _PriorityBadge(priority: homework.priority),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_outlined,
                        size: 12,
                        color: Color(0xFF7B2FBE),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${homework.deadline.year}/${homework.deadline.month}/${homework.deadline.day}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF888888),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _StatusBadge(isDone: isDone),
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

  void _showDetail(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _HomeworkDetailSheet(homework: homework),
    );
  }
}

// =============================================
// INFO ROW
// =============================================
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isDone;

  const _InfoRow({
    required this.icon,
    required this.text,
    required this.isDone,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor = isDone
        ? const Color(0xFF9CA3AF)
        : const Color(0xFF7B2FBE);
    return Row(
      children: [
        Icon(icon, size: 14, color: iconColor),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(fontSize: 12, color: Color(0xFF222222)),
        ),
      ],
    );
  }
}

// =============================================
// PRIORITY BADGE
// =============================================
class _PriorityBadge extends StatelessWidget {
  final HomeworkPriority priority;

  const _PriorityBadge({required this.priority});

  @override
  Widget build(BuildContext context) {
    Color dotColor;
    Color bgColor;
    Color textColor;
    String label;

    switch (priority) {
      case HomeworkPriority.urgent:
        dotColor = const Color(0xFFEF4444);
        bgColor = const Color(0xFFFEE2E2);
        textColor = const Color(0xFF991B1B);
        label = 'عاجلة';
        break;
      case HomeworkPriority.medium:
        dotColor = const Color(0xFFF59E0B);
        bgColor = const Color(0xFFFEF3C7);
        textColor = const Color(0xFF92400E);
        label = 'متوسطة';
        break;
      case HomeworkPriority.normal:
        dotColor = const Color(0xFF10B981);
        bgColor = const Color(0xFFD1FAE5);
        textColor = const Color(0xFF065F46);
        label = 'عادية';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================
// STATUS BADGE
// =============================================
class _StatusBadge extends StatelessWidget {
  final bool isDone;

  const _StatusBadge({required this.isDone});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFFD1FAE5) : const Color(0xFFEDE9FF),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        isDone ? 'مكتملة' : 'قيد التسليم',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: isDone ? const Color(0xFF065F46) : const Color(0xFF5B21B6),
        ),
      ),
    );
  }
}

// =============================================
// DETAIL BOTTOM SHEET
// =============================================
class _HomeworkDetailSheet extends StatelessWidget {
  final HomeworkModel homework;

  const _HomeworkDetailSheet({required this.homework});

  @override
  Widget build(BuildContext context) {
    final isDone = homework.isDone;
    final headerColor = isDone
        ? const Color(0xFF6E0CAA)
        : const Color(0xFF7B2FBE);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE0C8FF), width: 0.5),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: headerColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(19),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    homework.subject,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white70,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
            // Body
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _DetailField(
                          label: 'الأستاذ',
                          value: homework.teacherName,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _DetailField(
                          label: 'الصف والشعبة',
                          value: homework.classInfo,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _DetailField(
                          label: 'اسم الدرس',
                          value: homework.lessonName,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _DetailField(
                          label: 'وقت النشر',
                          value: homework.publishTime,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'وصف الوظيفة',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF9B7FCC),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F5FF),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: const Color(0xFFE8D8FF),
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      homework.description,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF333333),
                        height: 1.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _DetailField(
                          label: 'تاريخ التسليم',
                          value:
                              '${homework.deadline.year}/${homework.deadline.month}/${homework.deadline.day}',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'الأولوية',
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFF9B7FCC),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            _PriorityBadge(priority: homework.priority),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Footer
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: Color(0xFFF0E0FF), width: 0.5),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _StatusBadge(isDone: isDone),
                  const Text(
                    'للقراءة فقط',
                    style: TextStyle(fontSize: 12, color: Color(0xFF9B7FCC)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================
// DETAIL FIELD
// =============================================
class _DetailField extends StatelessWidget {
  final String label;
  final String value;

  const _DetailField({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFF9B7FCC),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(fontSize: 13, color: Color(0xFF1A0040)),
        ),
      ],
    );
  }
}
