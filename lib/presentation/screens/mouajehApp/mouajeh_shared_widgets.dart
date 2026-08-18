import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scolaze/presentation/screens/mouajehApp/mouajeh_constants.dart';
import 'package:scolaze/presentation/screens/mouajehApp/mouajeh_models.dart';

/// عنوان قسم صغير مع خط جانبي متدرّج
Widget sectionLabel(BuildContext context, String text) {
  return Row(
    children: [
      Container(
        width: 4,
        height: 15,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [kPrimary, Color(0xFFC89EFF)],
          ),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
      const SizedBox(width: 7),
      Text(
        text,
        style: GoogleFonts.cairo(
          fontSize: 12,
          fontWeight: FontWeight.w800,
          color: context.isDarkMode ? Colors.white : const Color.fromARGB(255, 94, 23, 139),
        ),
      ),
    ],
  );
}

/// بطاقة ملخص (عدد الحاضرين / الغائبين)
Widget summaryCard(BuildContext context, String count, String label, Color bg, Color color) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 12),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      children: [
        Text(
          count,
          style: GoogleFonts.cairo(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: color,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: GoogleFonts.cairo(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: context.isDarkMode ? Colors.white70 : kSumLabel,
          ),
        ),
      ],
    ),
  );
}

/// زوج أزرار (حاضر / غائب)
Widget attendanceButtons(
  BuildContext context, {
  required AttendanceStatus status,
  required VoidCallback onPresent,
  required VoidCallback onAbsent,
}) {
  return Row(
    children: [
      _attendanceButton(
        context,
        '✅',
        status == AttendanceStatus.present,
        context.isDarkMode ? const Color(0xFF064E3B) : kPresentBg,
        kPresentColor,
        onPresent,
      ),
      const SizedBox(width: 6),
      _attendanceButton(
        context,
        '❌',
        status == AttendanceStatus.absent,
        context.isDarkMode ? const Color(0xFF4C0519) : kAbsentBg,
        kAbsentColor,
        onAbsent,
      ),
    ],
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
        color: active ? bg : (context.isDarkMode ? Colors.white10 : kBackground),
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

/// شريحة اختيار عامة (مثل اختيار الصف)
Widget chipButton(BuildContext context, String label, bool active, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
      decoration: BoxDecoration(
        gradient: active ? const LinearGradient(colors: [kPrimary, Color(0xFFAA2115)]) : null,
        color: active ? null : (context.isDarkMode ? Colors.white10 : Colors.white),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: active ? Colors.transparent : (context.isDarkMode ? Colors.white12 : kChipBorder),
          width: 2,
        ),
        boxShadow: active
            ? [
                BoxShadow(
                  color: kPrimary.withValues(alpha: 0.28),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ]
            : null,
      ),
      child: Text(
        label,
        style: GoogleFonts.cairo(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: active ? Colors.white : (context.isDarkMode ? Colors.white70 : kPrimary),
        ),
      ),
    ),
  );
}

/// شريحة دائرية (مثل اختيار الشعبة)
Widget divisionChip(BuildContext context, String label, bool active, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: active ? const LinearGradient(colors: [kPrimary, Color(0xFFAA2115)]) : null,
        color: active ? null : (context.isDarkMode ? Colors.white10 : const Color(0xFFEDE3FF)),
        borderRadius: BorderRadius.circular(10),
        boxShadow: active
            ? [
                BoxShadow(
                  color: kPrimary.withValues(alpha: 0.28),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ]
            : null,
      ),
      child: Text(
        label,
        style: GoogleFonts.cairo(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: active ? Colors.white : (context.isDarkMode ? Colors.white : const Color(0xFF6C3FCF)),
        ),
      ),
    ),
  );
}

/// شريحة تصفية (مثل تصفية الموظفين حسب الوظيفة)
Widget filterChip(BuildContext context, String label, bool active, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
      decoration: BoxDecoration(
        gradient: active ? const LinearGradient(colors: [kPrimary, Color(0xFFAA2115)]) : null,
        color: active ? null : (context.isDarkMode ? Colors.white10 : Colors.white),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: active ? Colors.transparent : (context.isDarkMode ? Colors.white12 : kChipBorder),
          width: 2,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.cairo(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: active ? Colors.white : (context.isDarkMode ? Colors.white70 : kPrimary),
        ),
      ),
    ),
  );
}

/// نافذة تأكيد عامة
void showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'موافق',
  String cancelLabel = 'إلغاء',
  Color confirmColor = kPrimary,
  required VoidCallback onConfirm,
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: context.theme.cardColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            title,
            style: GoogleFonts.cairo(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: context.isDarkMode ? Colors.white : kTextDark,
            ),
          ),
          content: Text(
            message,
            style: GoogleFonts.cairo(
              fontSize: 14,
              color: context.isDarkMode ? Colors.white70 : Colors.black87,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                cancelLabel,
                style: GoogleFonts.cairo(
                  color: context.isDarkMode ? Colors.white60 : kMuted,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: confirmColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              ),
              onPressed: () {
                Navigator.of(context).pop();
                onConfirm();
              },
              child: Text(
                confirmLabel,
                style: GoogleFonts.cairo(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );
    },
  );
}

/// نافذة نجاح عامة
void showSuccessDialog(
  BuildContext context, {
  String title = 'تم الحفظ بنجاح',
  required String message,
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: context.theme.cardColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: context.isDarkMode ? const Color(0xFF064E3B) : kPresentBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle, color: kPresentColor, size: 38),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: GoogleFonts.cairo(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: context.isDarkMode ? Colors.white : kTextDark,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                message,
                textAlign: TextAlign.center,
                style: GoogleFonts.cairo(
                  fontSize: 12,
                  color: context.isDarkMode ? Colors.white70 : Colors.black54,
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    'إغلاق',
                    style: GoogleFonts.cairo(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}