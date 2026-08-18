import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scolaze/presentation/screens/mouajehApp/mouajeh_constants.dart';
import 'package:scolaze/presentation/screens/mouajehApp/mouajeh_models.dart';
import 'package:scolaze/presentation/screens/mouajehApp/mouajeh_shared_widgets.dart';

class StudentAttendanceScreen extends StatefulWidget {
  const StudentAttendanceScreen({super.key});

  @override
  State<StudentAttendanceScreen> createState() => _StudentAttendanceScreenState();
}

class _StudentAttendanceScreenState extends State<StudentAttendanceScreen> {
  int selectedClass = 1;
  int selectedDivision = 0;

  static const List<String> classes = [
    'الأول',
    'الثاني',
    'الثالث',
    'الرابع',
    'الخامس',
    'السادس',
  ];
  static const List<String> divisions = ['أ', 'ب', 'ج', 'د'];

  final List<Student> students = [
    Student(
      name: 'أحمد خالد العمري',
      id: '#20240101',
      emoji: '👦',
      avatarColor: const Color(0xFFFFF5EB),
      status: AttendanceStatus.present,
    ),
    Student(
      name: 'نور السالم الحربي',
      id: '#20240102',
      emoji: '👧',
      avatarColor: const Color(0xFFEBF5FF),
      status: AttendanceStatus.present,
    ),
    Student(
      name: 'يوسف عبدالله العمر',
      id: '#20240103',
      emoji: '👦',
      avatarColor: const Color(0xFFEDFFF5),
      status: AttendanceStatus.present,
    ),
    Student(
      name: 'ريم فهد الحربي',
      id: '#20240104',
      emoji: '👧',
      avatarColor: const Color(0xFFFFF0FB),
      status: AttendanceStatus.present,
    ),
    Student(
      name: 'فيصل سعد الأحمد',
      id: '#20240105',
      emoji: '👦',
      avatarColor: const Color(0xFFF5F0FF),
      status: AttendanceStatus.present,
    ),
    Student(
      name: 'لينا محمد السليم',
      id: '#20240106',
      emoji: '👧',
      avatarColor: const Color(0xFFFFF5EB),
      status: AttendanceStatus.present,
    ),
    Student(
      name: 'سلطان عبدالعزيز الشهري',
      id: '#20240107',
      emoji: '👦',
      avatarColor: const Color(0xFFEBF5FF),
      status: AttendanceStatus.present,
    ),
    Student(
      name: 'هند ناصر القرني',
      id: '#20240108',
      emoji: '👧',
      avatarColor: const Color(0xFFEDFFF5),
      status: AttendanceStatus.present,
    ),
  ];

  void setStudentStatus(Student student, AttendanceStatus status) {
    setState(() => student.status = status);
  }

  void saveAttendance() {
    showConfirmDialog(
      context,
      title: 'تأكيد الحفظ',
      message: 'هل أنت متأكد من حفظ حضور الطلاب؟',
      onConfirm: () {
        showSuccessDialog(
          context,
          message: 'تم تسجيل بيانات حضور الطلاب في النظام بنجاح.',
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final present = students.where((s) => s.status == AttendanceStatus.present).length;
    final absent = students.length - present;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sectionLabel(context, 'اختر الصف'),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (int i = 0; i < classes.length; i++) ...[
                        if (i > 0) const SizedBox(width: 7),
                        chipButton(
                          context,
                          classes[i],
                          selectedClass == i,
                          () => setState(() => selectedClass = i),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                sectionLabel(context, 'اختر الشعبة'),
                const SizedBox(height: 10),
                Row(
                  children: [
                    for (int i = 0; i < divisions.length; i++) ...[
                      if (i > 0) const SizedBox(width: 7),
                      divisionChip(
                        context,
                        divisions[i],
                        selectedDivision == i,
                        () => setState(() => selectedDivision = i),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: summaryCard(
                        context,
                        present.toString(),
                        '✅ حاضر',
                        context.isDarkMode ? const Color(0xFF064E3B) : kPresentBg,
                        kPresentColor,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: summaryCard(
                        context,
                        absent.toString(),
                        '❌ غائب',
                        context.isDarkMode ? const Color(0xFF4C0519) : kAbsentBg,
                        kAbsentColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                sectionLabel(
                  context,
                  'الصف ${classes[selectedClass]} — ${divisions[selectedDivision]}  (${students.length} طلاب)',
                ),
                const SizedBox(height: 10),
                for (final student in students)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 9),
                    child: _buildStudentRow(student),
                  ),
              ],
            ),
          ),
        ),
        _buildSaveButton(),
        SizedBox(height: bottomPadding > 0 ? bottomPadding : 10),
      ],
    );
  }

  Widget _buildStudentRow(Student student) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: context.isDarkMode ? Colors.white12 : Colors.transparent,
        ),
        boxShadow: [
          BoxShadow(
            color: kPrimary.withValues(alpha: context.isDarkMode ? 0.15 : 0.07),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.isDarkMode ? Colors.white10 : student.avatarColor,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Text(student.emoji, style: const TextStyle(fontSize: 21)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: GoogleFonts.cairo(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: context.isDarkMode ? Colors.white : kTextDark,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  student.id,
                  style: GoogleFonts.cairo(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: context.isDarkMode ? Colors.white54 : kMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          attendanceButtons(
            context,
            status: student.status,
            onPresent: () => setStudentStatus(student, AttendanceStatus.present),
            onAbsent: () => setStudentStatus(student, AttendanceStatus.absent),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 4, 18, 10),
      child: GestureDetector(
        onTap: saveAttendance,
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)]),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: kPrimary.withValues(alpha: 0.38),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'حفظ حضور الطلاب',
                style: GoogleFonts.cairo(fontSize: 15, fontWeight: FontWeight.w800, color: Colors.white),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.download, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}