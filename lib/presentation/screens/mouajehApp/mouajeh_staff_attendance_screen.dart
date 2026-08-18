import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scolaze/presentation/screens/mouajehApp/mouajeh_constants.dart';
import 'package:scolaze/presentation/screens/mouajehApp/mouajeh_models.dart';
import 'package:scolaze/presentation/screens/mouajehApp/mouajeh_shared_widgets.dart';

class StaffAttendanceScreen extends StatefulWidget {
  const StaffAttendanceScreen({super.key});

  @override
  State<StaffAttendanceScreen> createState() => _StaffAttendanceScreenState();
}

class _StaffAttendanceScreenState extends State<StaffAttendanceScreen> {
  String staffFilter = 'all';

  static const Map<String, String> staffFilters = {
    'all': 'الكل',
    'teacher': '👨‍🏫 أستاذ',
    'counselor': '🧭 موجه',
    'admin': '🚪 إذن',
    'library': '📚 مكتبة',
    'guard': '🛡️ حارس',
  };

  final List<StaffMember> staff = [
    StaffMember(
      name: 'أ. محمد العبدالله',
      badgeText: '👨‍🏫 أستاذ — رياضيات',
      roleKey: 'teacher',
      emoji: '👨‍🏫',
      avatarColor: const Color(0xFFEBF5FF),
      badgeColor: const Color(0xFF2980E8),
      status: AttendanceStatus.present,
    ),
    StaffMember(
      name: 'أ. نورة الشمري',
      badgeText: '👨‍🏫 أستاذة — عربي',
      roleKey: 'teacher',
      emoji: '👩‍🏫',
      avatarColor: const Color(0xFFEBF5FF),
      badgeColor: const Color(0xFF2980E8),
      status: AttendanceStatus.present,
    ),
    StaffMember(
      name: 'أ. فاطمة الزهراني',
      badgeText: '🧭 موجهة طلابية',
      roleKey: 'counselor',
      emoji: '🧭',
      avatarColor: const Color(0xFFF5F0FF),
      badgeColor: kPrimary,
      status: AttendanceStatus.present,
    ),
    StaffMember(
      name: 'أ. خالد السليم',
      badgeText: '🚪 موظف إذن',
      roleKey: 'admin',
      emoji: '🚪',
      avatarColor: const Color(0xFFFFF5EB),
      badgeColor: const Color(0xFFE8A020),
      status: AttendanceStatus.present,
    ),
    StaffMember(
      name: 'أ. ريم القحطاني',
      badgeText: '📚 أمينة مكتبة',
      roleKey: 'library',
      emoji: '📚',
      avatarColor: const Color(0xFFFFF0FB),
      badgeColor: const Color(0xFFD63FBF),
      status: AttendanceStatus.present,
    ),
    StaffMember(
      name: 'أ. سعد الدوسري',
      badgeText: '🛡️ حارس أمن',
      roleKey: 'guard',
      emoji: '🛡️',
      avatarColor: const Color(0xFFEDFFF5),
      badgeColor: kPresentColor,
      status: AttendanceStatus.present,
    ),
    StaffMember(
      name: 'أ. عمر الغامدي',
      badgeText: '👨‍🏫 أستاذ — علوم',
      roleKey: 'teacher',
      emoji: '👨‍🏫',
      avatarColor: const Color(0xFFEBF5FF),
      badgeColor: const Color(0xFF2980E8),
      status: AttendanceStatus.present,
    ),
  ];

  List<StaffMember> get filteredStaff {
    if (staffFilter == 'all') return staff;
    return staff.where((member) => member.roleKey == staffFilter).toList();
  }

  void setStaffStatus(StaffMember member, AttendanceStatus status) {
    setState(() => member.status = status);
  }

  void saveAttendance() {
    showConfirmDialog(
      context,
      title: 'تأكيد الحفظ',
      message: 'هل أنت متأكد من حفظ حضور الموظفين؟',
      onConfirm: () {
        showSuccessDialog(
          context,
          message: 'تم تسجيل بيانات حضور الموظفين في النظام بنجاح.',
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final present = staff.where((s) => s.status == AttendanceStatus.present).length;
    final absent = staff.length - present;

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
                          staffFilter == staffFilters.keys.elementAt(i),
                          () => setState(() => staffFilter = staffFilters.keys.elementAt(i)),
                        ),
                      ],
                    ],
                  ),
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
                sectionLabel(context, 'قائمة الموظفين (${filteredStaff.length})'),
                const SizedBox(height: 10),
                for (final member in filteredStaff)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 9),
                    child: _buildStaffRow(member),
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

  Widget _buildStaffRow(StaffMember member) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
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
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.isDarkMode ? Colors.white10 : member.avatarColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(member.emoji, style: const TextStyle(fontSize: 23)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  style: GoogleFonts.cairo(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: context.isDarkMode ? Colors.white : kTextDark,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: member.badgeColor.withValues(alpha: context.isDarkMode ? 0.25 : 0.12),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Text(
                    member.badgeText,
                    style: GoogleFonts.cairo(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: member.badgeColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          attendanceButtons(
            context,
            status: member.status,
            onPresent: () => setStaffStatus(member, AttendanceStatus.present),
            onAbsent: () => setStaffStatus(member, AttendanceStatus.absent),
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
                'حفظ حضور الموظفين',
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