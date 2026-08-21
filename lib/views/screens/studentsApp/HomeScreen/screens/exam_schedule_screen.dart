import 'package:flutter/material.dart';


class ExamModel {
  final String name;
  final String icon;
  final Color iconBg;
  final String day;
  final Color dayColor;
  final String date;
  final bool isToday;
  final String duration;
  bool isDone;

  ExamModel({
    required this.name,
    required this.icon,
    required this.iconBg,
    required this.day,
    required this.dayColor,
    required this.date,
    required this.isToday,
    required this.duration,
    this.isDone = false,
  });
}

class ExamScheduleScreen extends StatefulWidget {
  const ExamScheduleScreen({super.key});

  @override
  State<ExamScheduleScreen> createState() => _ExamScheduleScreenState();
}

class _ExamScheduleScreenState extends State<ExamScheduleScreen> {
  final List<ExamModel> exams = [
    ExamModel(
      name: 'الرياضيات',
      icon: '📐',
      iconBg: Color(0xFFEDE0FF),
      day: 'الأحد',
      dayColor: Color(0xFF7B2FBE),
      date: '٢ يونيو ٢٠٢٥',
      isToday: true,
      duration: '٢:٣٠',
    ),
    ExamModel(
      name: 'الفيزياء',
      icon: '⚡',
      iconBg: Color(0xFFFFF3CD),
      day: 'الأربعاء',
      dayColor: Color(0xFFE67E22),
      date: '٥ يونيو ٢٠٢٥',
      isToday: false,
      duration: '٢:٠٠',
    ),
    ExamModel(
      name: 'الكيمياء',
      icon: '🧪',
      iconBg: Color(0xFFD5F5E3),
      day: 'الثلاثاء',
      dayColor: Color(0xFF27AE60),
      date: '٨ يونيو ٢٠٢٥',
      isToday: false,
      duration: '٢:٠٠',
    ),
    ExamModel(
      name: 'العلوم',
      icon: '🔬',
      iconBg: Color(0xFFFEF9E7),
      day: 'الخميس',
      dayColor: Color(0xFFF39C12),
      date: '١١ يونيو ٢٠٢٥',
      isToday: false,
      duration: '١:٣٠',
    ),
    ExamModel(
      name: 'اللغة العربية',
      icon: '📖',
      iconBg: Color(0xFFFDEBD0),
      day: 'الاثنين',
      dayColor: Color(0xFFE74C3C),
      date: '١٤ يونيو ٢٠٢٥',
      isToday: false,
      duration: '٢:٠٠',
    ),
    ExamModel(
      name: 'الإنجليزية',
      icon: '🌐',
      iconBg: Color(0xFFD6EAF8),
      day: 'الأربعاء',
      dayColor: Color(0xFF2980B9),
      date: '١٧ يونيو ٢٠٢٥',
      isToday: false,
      duration: '١:٣٠',
    ),
  ];

  bool get allDone => exams.every((e) => e.isDone);

  void _onCheck(int index, bool value) {
    setState(() => exams[index].isDone = value);
    if (allDone) {
      Future.delayed(const Duration(milliseconds: 300), () {
        _showCelebration();
      });
    }
  }

  void _showCelebration() {
    showDialog(
      context: context,
      barrierColor: const Color(0xCC1A1035),
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF7B2FBE).withValues(alpha: 0.5),
                blurRadius: 40,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🎉', style: TextStyle(fontSize: 64)),
              const SizedBox(height: 12),
              const Text(
                'أحسنت! انتهيت من جميع المواد',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF7B2FBE),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'لقد أتممت جميع امتحاناتك بنجاح\nنتمنى لك التوفيق والتفوق 🌟',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF555555),
                  fontWeight: FontWeight.w600,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7B2FBE),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    'شكراً! 🙏',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 231, 231, 235),
        body: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),
              _buildStudentCard(),
              _buildExamTable(),
              _buildNotes(),
              _buildClosingMessage(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF8B35CC), Color(0xFF6A1FAA), Color(0xFF4E0E8A)],
          stops: [0.0, 0.55, 1.0],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
              // تغيير المحاذاة إلى start لتصبح الأيقونة على اليمين في واجهات RTL
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: () => Navigator.maybePop(context),
                    child: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'برنامج\nالامتحان',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1.15,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'الفصل الدراسي الأول 2025/2026',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white60,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                    ),
                    child: Column(
                      children: const [
                        Text(
                          '٣',
                          style: TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'أيام',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white70,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 3,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF7B2FBE), Color(0xFF9B4DDB)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7B2FBE).withValues(alpha: 0.45),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text(
                  'الصف الثالث الثانوي – علمي',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                  ),
                  child: const Text(
                    '✅ مسجل في الامتحانات',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            child: const Center(
              child: Text('🎓', style: TextStyle(fontSize: 28)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExamTable() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      decoration: BoxDecoration(
        color: const Color(0xFFF2EEF9),
        borderRadius: BorderRadius.circular(22),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 22,
                  decoration: BoxDecoration(
                    color: const Color(0xFF7B2FBE),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'جدول الامتحانات',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF2D1060),
                  ),
                ),
              ],
            ),
          ),
          Table(
            columnWidths: const {
              0: FlexColumnWidth(3.2),
              1: FlexColumnWidth(1.8),
              2: FlexColumnWidth(2.4),
              3: FlexColumnWidth(1.9),
              4: FlexColumnWidth(0.7),
            },
            children: [
              TableRow(
                decoration: const BoxDecoration(color: Color(0xFF7B2FBE)),
                children: [
                  _headerCell('المادة', align: TextAlign.right, rightPad: true),
                  _headerCell('اليوم'),
                  _headerCell('التاريخ'),
                  _headerCell('مدة الامتحان'),
                  const SizedBox(),
                ],
              ),
              ...exams.asMap().entries.map((e) => _examRow(e.key, e.value)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _headerCell(
    String text, {
    TextAlign align = TextAlign.center,
    bool rightPad = false,
  }) {
    return Padding(
      padding: EdgeInsets.fromLTRB(rightPad ? 10 : 4, 10, 4, 10),
      child: Text(
        text,
        textAlign: align,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }

  TableRow _examRow(int index, ExamModel exam) {
    final bool isDone = exam.isDone;
    return TableRow(
      decoration: BoxDecoration(
        color: isDone
            ? const Color(0xFFF5F5FA)
            : (index.isEven ? const Color(0xFFFAF7FF) : Colors.white),
        border: const Border(bottom: BorderSide(color: Color(0x147B2FBE))),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 11, 4, 11),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                exam.name,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: isDone
                      ? const Color(0xFFB0B0C0)
                      : const Color(0xFF2D1060),
                  decoration: isDone
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  decorationColor: const Color(0xFFB0B0C0),
                ),
              ),
              const SizedBox(width: 7),
              Opacity(
                opacity: isDone ? 0.35 : 1.0,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: exam.iconBg,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Center(
                    child: Text(
                      exam.icon,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 11),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              decoration: BoxDecoration(
                color: isDone ? const Color(0xFFC5C5D5) : exam.dayColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                exam.day,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                exam.date,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: isDone
                      ? const Color(0xFFC0C0C0)
                      : const Color(0xFF555555),
                  decoration: isDone
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
              if (exam.isToday && !isDone) ...[
                const SizedBox(height: 3),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF7B2FBE),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'اليوم',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        Center(
          child: Text(
            exam.duration,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: isDone ? const Color(0xFFC0C0C0) : const Color(0xFF7B2FBE),
              decoration: isDone
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
            ),
          ),
        ),

        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 11),
            child: GestureDetector(
              onTap: () => _onCheck(exams.indexOf(exam), !exam.isDone),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: isDone ? const Color(0xFF7B2FBE) : Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFF9B4DDB), width: 2),
                ),
                child: isDone
                    ? const Icon(Icons.check, color: Colors.white, size: 13)
                    : null,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNotes() {
    final notes = [
      ('🕗', 'يبدأ الامتحان لكافة المواد في الساعة الثامنة صباحاً.'),
      ('⏰', 'يرجى الحضور قبل ١٥ دقيقة من موعد الامتحان.'),
      ('📋', 'يمنع تسليم ورقة الامتحان قبل مضي نصف الوقت من كل مادة.'),
      ('📵', 'يمنع استخدام الهاتف داخل قاعة الامتحان.'),
      ('🔢', 'يمنع استخدام الآلة الحاسبة.'),
      ('🪪', 'إحضار بطاقة الطالب إلزامية للدخول إلى قاعة الامتحان.'),
      (
        '✏️',
        'يُرجى مراجعة المادة جيداً قبل يوم الامتحان والحرص على النوم الكافي.',
      ),
    ];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7B2FBE).withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 22,
                decoration: BoxDecoration(
                  color: const Color(0xFF7B2FBE),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'ملاحظات مهمة',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF2D1060),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...notes.map(
            (n) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(n.$1, style: const TextStyle(fontSize: 16)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      n.$2,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF3A2060),
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClosingMessage() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF7B2FBE), Color(0xFF9B4DDB)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7B2FBE).withValues(alpha: 0.35),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: const [
          Text(
            'مع تمنياتنا لكم بالنجاح والتفوق 🌟',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'إدارة المدرسة',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Colors.white70,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
