import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scolaze/views/screens/mouajehApp/mouajeh_constants.dart';
import 'package:scolaze/views/screens/mouajehApp/mouajeh_shared_widgets.dart';
import '../../../../controllers/supervisor_controllers/staff_attendance_controller.dart';

class SColors {
  static const purple = Color(0xFF7C3AED);
}

class StaffAttendanceScreen extends StatelessWidget {
  StaffAttendanceScreen({super.key});

  final StaffAttendanceController _controller = Get.put(
    StaffAttendanceController(),
  );
  final RxString staffFilter = 'teacher'.obs;

  static const Map<String, String> staffFilters = {
    'teacher': '👨‍🏫 أستاذ',
    'counselor': '🧭 موجه',
    'admin': '🚪 إذن',
    'library': '📚 مكتبة',
    'guard': '🛡️ حارس',
  };

  Color _getAvatarColor(int index) {
    final colors = [
      const Color(0xFFEBF5FF),
      const Color(0xFFF5F0FF),
      const Color(0xFFFFF5EB),
      const Color(0xFFFFF0FB),
      const Color(0xFFEDFFF5),
    ];
    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Obx(() {
      return Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionLabel(context, 'تصفية حسب الوظيفة'),
                  const SizedBox(height: 10),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (int i = 0; i < staffFilters.length; i++) ...[
                          if (i > 0) const SizedBox(width: 7),
                          filterChip(
                            context,
                            staffFilters.values.elementAt(i),
                            staffFilter.value == staffFilters.keys.elementAt(i),
                            () => staffFilter.value = staffFilters.keys
                                .elementAt(i),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  if (staffFilter.value != 'teacher')
                    _buildFuturePlanPlaceholder(context)
                  else
                    _buildTeacherAttendanceSection(context),
                ],
              ),
            ),
          ),

          if (staffFilter.value == 'teacher')
            _buildSaveButton(context, bottomPadding),
        ],
      );
    });
  }

  Widget _buildFuturePlanPlaceholder(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 40),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: SColors.purple.withValues(alpha: 0.15)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🚀', style: TextStyle(fontSize: 60)),
          const SizedBox(height: 16),
          Text(
            'قريباً في التحديثات القادمة!',
            style: GoogleFonts.cairo(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: context.isDarkMode ? Colors.white : kTextDark,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'تطوير ميزة أخذ الحضور لباقي الأقسام هو جزء من الخطة المستقبلية.',
            style: GoogleFonts.cairo(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: context.isDarkMode ? Colors.white60 : kMuted,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTeacherAttendanceSection(BuildContext context) {
    if (_controller.isLoading.value) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Center(child: CircularProgressIndicator(color: kPrimary)),
      );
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: summaryCard(
                context,
                _controller.totalCompleted.toString(),
                '✅ مكتملة',
                context.isDarkMode ? const Color(0xFF064E3B) : kPresentBg,
                kPresentColor,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: summaryCard(
                context,
                _controller.totalAbsent.toString(),
                '❌ غياب',
                context.isDarkMode ? const Color(0xFF4C0519) : kAbsentBg,
                kAbsentColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        sectionLabel(
          context,
          'قائمة أساتذة المدرسة (${_controller.teachersList.length})',
        ),
        const SizedBox(height: 10),

        if (_controller.teachersList.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('لا يوجد أي أستاذ مسجل في النظام'),
            ),
          )
        else
          ..._controller.teachersList.asMap().entries.map((entry) {
            return _buildTeacherCard(context, entry.value, entry.key);
          }),
      ],
    );
  }

  // بناء بطاقة كاملة للأستاذ تحوي كل حصصه
  Widget _buildTeacherCard(
    BuildContext context,
    TeacherWithPeriodsModel teacher,
    int index,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.isDarkMode
              ? Colors.white12
              : SColors.purple.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: kPrimary.withValues(alpha: context.isDarkMode ? 0.1 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // رأس البطاقة (اسم الأستاذ)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: context.isDarkMode
                  ? Colors.white10
                  : _getAvatarColor(index),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(15),
              ),
            ),
            child: Row(
              children: [
                const Text('👨‍🏫', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                Text(
                  teacher.teacherName,
                  style: GoogleFonts.cairo(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: context.isDarkMode ? Colors.white : kTextDark,
                  ),
                ),
              ],
            ),
          ),

          // عرض الحصص أو عرض رسالة إذا لم يكن لديه حصص
          if (teacher.periods.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              child: Center(
                child: Text(
                  'لا يوجد حصص مجدولة لهذا اليوم',
                  style: GoogleFonts.cairo(
                    fontSize: 12,
                    color: context.isDarkMode ? Colors.white54 : kMuted,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                children: teacher.periods.map((period) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF2980E8,
                            ).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${period.periodNumber}',
                            style: GoogleFonts.cairo(
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF2980E8),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                period.subject,
                                style: GoogleFonts.cairo(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                period.section,
                                style: GoogleFonts.cairo(
                                  fontSize: 10,
                                  color: kMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Obx(
                          () => Row(
                            children: [
                              _attendanceSmallButton(
                                context,
                                '✅',
                                period.status.value == 'completed',
                                kPresentBg,
                                kPresentColor,
                                () => _controller.markPresent(period.periodId),
                              ),
                              const SizedBox(width: 6),
                              _attendanceSmallButton(
                                context,
                                '❌',
                                period.status.value == 'absent',
                                kAbsentBg,
                                kAbsentColor,
                                () => _controller.markAbsent(period.periodId),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _attendanceSmallButton(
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
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active
              ? (context.isDarkMode ? borderColor.withValues(alpha: 0.3) : bg)
              : (context.isDarkMode ? Colors.white10 : kBackground),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: active ? borderColor : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Text(emoji, style: const TextStyle(fontSize: 13)),
      ),
    );
  }

  Widget _buildSaveButton(BuildContext context, double bottomPadding) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        18,
        4,
        18,
        bottomPadding > 0 ? bottomPadding : 10,
      ),
      child: GestureDetector(
        onTap: () {
          if (_controller.isSaving.value || _controller.teachersList.isEmpty)
            return;
          showConfirmDialog(
            context,
            title: 'تأكيد الحفظ',
            message: 'هل أنت متأكد من حفظ سجل حضور الأساتذة لحصص اليوم؟',
            onConfirm: () => _controller.submitAttendance(),
          );
        },
        child: Obx(
          () => Container(
            height: 52,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: _controller.isSaving.value
                    ? [Colors.grey, Colors.grey.shade600]
                    : [const Color(0xFF6E0CAA), const Color(0xFF8E22DB)],
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: _controller.isSaving.value
                  ? []
                  : [
                      BoxShadow(
                        color: kPrimary.withValues(alpha: 0.38),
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
                        'حفظ حضور الموظفين',
                        style: GoogleFonts.cairo(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.download, color: Colors.white),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
