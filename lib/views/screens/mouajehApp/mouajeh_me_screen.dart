import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scolaze/controllers/settings_controller.dart';
import 'package:scolaze/controllers/auth_controller.dart';
import 'package:scolaze/views/screens/mouajehApp/mouajeh_constants.dart';
import 'package:scolaze/views/screens/mouajehApp/mouajeh_shared_widgets.dart';

/// شاشة "حسابي" الخاصة بالموجه — تعرض بيانات الحساب، الإعدادات، وتسجيل الخروج
class MeScreen extends StatelessWidget {
  const MeScreen({super.key});

  void _confirmLogout(BuildContext context, AuthController authController) {
    showConfirmDialog(
      context,
      title: 'تسجيل الخروج',
      message: 'هل أنت متأكد أنك تريد تسجيل الخروج من حسابك؟',
      confirmLabel: 'تسجيل الخروج',
      confirmColor: kAbsentColor,
      onConfirm: () async {
        // استدعاء دالة الخروج التي ترسله للسيرفر وتمسح البيانات وتوجه للوجن
        await authController.logout();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    final SettingsController settingsController =
        Get.find<SettingsController>();
    // استخدام Get.find إذا كان محقوناً أو Get.put لضمان وجوده
    final AuthController authController = Get.isRegistered<AuthController>()
        ? Get.find<AuthController>()
        : Get.put(AuthController());

    return Directionality(
      textDirection: TextDirection.rtl,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(topPadding),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionLabel(context, 'الإعدادات'),
                  const SizedBox(height: 10),
                  _settingsCard(context, settingsController),
                  const SizedBox(height: 22),
                  sectionLabel(context, 'الحساب'),
                  const SizedBox(height: 10),
                  _logoutButton(context, authController),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(double topPadding) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(22, topPadding + 14, 22, 26),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'حسابي',
            style: GoogleFonts.cairo(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            width: 78,
            height: 78,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.4),
                width: 2,
              ),
            ),
            child: const Text('🧭', style: TextStyle(fontSize: 36)),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '🧭 حساب الموجه',
              style: GoogleFonts.cairo(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _settingsCard(BuildContext context, SettingsController controller) {
    return Container(
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: kPrimary.withValues(alpha: context.isDarkMode ? 0.15 : 0.07),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Obx(
            () => _settingsRow(
              context,
              icon: controller.isDarkMode.value
                  ? Icons.dark_mode_rounded
                  : Icons.light_mode_rounded,
              title: 'الوضع الليلي',
              trailing: Switch(
                value: controller.isDarkMode.value,
                onChanged: (_) => controller.toggleTheme(),
                activeThumbColor: const Color(0xFFC084FC),
                activeTrackColor: kPrimary,
                inactiveTrackColor: context.isDarkMode
                    ? Colors.white24
                    : const Color(0xFFE8DFFF),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _settingsRow(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: context.isDarkMode ? Colors.white10 : kBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Icon(
              icon,
              color: context.isDarkMode ? const Color(0xFFC084FC) : kPrimary,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.cairo(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: context.isDarkMode ? Colors.white : kTextDark,
              ),
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _logoutButton(BuildContext context, AuthController authController) {
    return Obx(() {
      final isLoading = authController.isLoading.value;

      return GestureDetector(
        onTap: isLoading ? null : () => _confirmLogout(context, authController),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: context.isDarkMode ? const Color(0xFF4C0519) : kAbsentBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: kAbsentColor.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isLoading)
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: kAbsentColor,
                  ),
                )
              else ...[
                const Icon(Icons.logout_rounded, color: kAbsentColor, size: 18),
                const SizedBox(width: 8),
                Text(
                  'تسجيل الخروج',
                  style: GoogleFonts.cairo(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: context.isDarkMode
                        ? const Color(0xFFFDA4AF)
                        : kAbsentColor,
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    });
  }
}
