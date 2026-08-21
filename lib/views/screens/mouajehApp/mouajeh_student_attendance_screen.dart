import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scolaze/views/screens/mouajehApp/mouajeh_constants.dart';
import 'package:scolaze/views/screens/mouajehApp/mouajeh_shared_widgets.dart';
import '../../../../controllers/supervisor_controllers/student_attendance_controller.dart';

class StudentAttendanceScreen extends StatelessWidget {
  StudentAttendanceScreen({super.key});

  final StudentAttendanceController _controller = Get.put(
    StudentAttendanceController(),
  );

  Color _getAvatarColor(int index) {
    final colors = [
      const Color(0xFFFFF5EB),
      const Color(0xFFEBF5FF),
      const Color(0xFFEDFFF5),
      const Color(0xFFFFF0FB),
      const Color(0xFFF5F0FF),
    ];
    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Obx(() {
      if (_controller.isLoadingSections.value) {
        return const Center(child: CircularProgressIndicator(color: kPrimary));
      }

      if (_controller.errorMessage.isNotEmpty) {
        return Center(
          child: Text(
            _controller.errorMessage.value,
            style: const TextStyle(color: Colors.red),
          ),
        );
      }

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
                      children: _controller.uniqueClasses.map((className) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 7),
                          child: chipButton(
                            context,
                            className,
                            _controller.selectedClass.value == className,
                            () => _controller.selectClass(className),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 14),

                  sectionLabel(context, 'اختر الشعبة'),
                  const SizedBox(height: 10),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _controller.availableDivisions.map((division) {
                        String divLabel = division.sectionName.split(' ').last;
                        return Padding(
                          padding: const EdgeInsets.only(left: 7),
                          child: divisionChip(
                            context,
                            divLabel.length > 2 ? 'ش' : divLabel,
                            _controller.selectedDivision.value?.sectionId ==
                                division.sectionId,
                            () => _controller.selectDivision(division),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 14),

                  Row(
                    children: [
                      Expanded(
                        child: summaryCard(
                          context,
                          _controller.presentCount.toString(),
                          '✅ حاضر',
                          context.isDarkMode
                              ? const Color(0xFF064E3B)
                              : kPresentBg,
                          kPresentColor,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: summaryCard(
                          context,
                          _controller.absentCount.toString(),
                          '❌ غائب',
                          context.isDarkMode
                              ? const Color(0xFF4C0519)
                              : kAbsentBg,
                          kAbsentColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  sectionLabel(
                    context,
                    _controller.selectedDivision.value != null
                        ? '${_controller.selectedDivision.value!.sectionName}  (${_controller.studentsList.length} طلاب)'
                        : 'جاري التحميل...',
                  ),
                  const SizedBox(height: 10),

                  if (_controller.isLoadingStudents.value)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: CircularProgressIndicator(color: kPrimary),
                      ),
                    )
                  else if (_controller.studentsList.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Text('لا يوجد طلاب في هذه الشعبة'),
                      ),
                    )
                  else
                    ..._controller.studentsList.asMap().entries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 9),
                        child: _buildStudentRow(
                          context,
                          entry.value,
                          entry.key,
                        ),
                      );
                    }),
                ],
              ),
            ),
          ),
          _buildSaveButton(context),
          SizedBox(height: bottomPadding > 0 ? bottomPadding : 10),
        ],
      );
    });
  }

  Widget _buildStudentRow(
    BuildContext context,
    AttendanceStudentModel student,
    int index,
  ) {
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
              color: context.isDarkMode
                  ? Colors.white10
                  : _getAvatarColor(index),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Text('👦', style: TextStyle(fontSize: 21)),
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
                  '#${student.studentId}',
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
          Obx(
            () => Row(
              children: [
                _attendanceButton(
                  context,
                  '✅',
                  student.status.value == 'present',
                  context.isDarkMode ? const Color(0xFF064E3B) : kPresentBg,
                  kPresentColor,
                  () => _controller.markPresent(student.studentId),
                ),
                const SizedBox(width: 6),
                _attendanceButton(
                  context,
                  '❌',
                  student.status.value == 'absent',
                  context.isDarkMode ? const Color(0xFF4C0519) : kAbsentBg,
                  kAbsentColor,
                  () => _controller.markAbsent(student.studentId),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _attendanceButton(
    BuildContext context,
    String emoji,
    bool active,
    Color bg,
    Color borderColor,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 34,
        height: 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active
              ? bg
              : (context.isDarkMode ? Colors.white10 : kBackground),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: active ? borderColor : Colors.transparent,
            width: 2,
          ),
        ),
        child: Text(emoji, style: const TextStyle(fontSize: 15)),
      ),
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 4, 18, 10),
      child: GestureDetector(
        onTap: () {
          if (_controller.isSaving.value || _controller.studentsList.isEmpty)
            return;

          String title = _controller.isAttendanceTakenToday.value
              ? 'تأكيد التعديل'
              : 'تأكيد الحفظ';
          String message = _controller.isAttendanceTakenToday.value
              ? 'أنت تقوم بتعديل حضور الطلاب لهذا اليوم، هل تريد الاستمرار؟'
              : 'هل أنت متأكد من حفظ حضور طلاب (${_controller.selectedDivision.value?.sectionName ?? ''})؟';

          showConfirmDialog(
            context,
            title: title,
            message: message,
            onConfirm: () => _controller.submitAttendance(),
          );
        },
        child: Obx(() {
          // تغيير شكل الزر إذا كان الحضور مأخوذاً اليوم
          bool isTaken = _controller.isAttendanceTakenToday.value;
          List<Color> gradientColors = isTaken
              ? [
                  const Color(0xFFD97706),
                  const Color(0xFFF59E0B),
                ] // برتقالي للتعديل
              : [
                  const Color(0xFF6E0CAA),
                  const Color(0xFF8E22DB),
                ]; // بنفسجي للحفظ الجديد

          if (_controller.isSaving.value) {
            gradientColors = [Colors.grey, Colors.grey.shade600];
          }

          return Container(
            height: 52,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradientColors),
              borderRadius: BorderRadius.circular(14),
              boxShadow: _controller.isSaving.value
                  ? []
                  : [
                      BoxShadow(
                        color: gradientColors.first.withValues(alpha: 0.38),
                        blurRadius: 20,
                        offset: const Offset(0, 6),
                      ),
                    ],
            ),
            alignment: Alignment.center,
            child: _controller.isSaving.value
                ? const SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isTaken ? 'تعديل الحضور ✏️' : 'حفظ حضور الطلاب',
                        style: GoogleFonts.cairo(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      if (!isTaken) ...[
                        const SizedBox(width: 8),
                        const Icon(Icons.download, color: Colors.white),
                      ],
                    ],
                  ),
          );
        }),
      ),
    );
  }
}
