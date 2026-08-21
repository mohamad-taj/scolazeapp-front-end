import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scolaze/controllers/settings_controller.dart';
import '../../../controllers/teacher_controllers/teacher_profile_controller.dart';
import '../../../models/teacher_models/teacher_profile_model.dart';
import '../../../../controllers/auth_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsController settingsController =
        Get.find<SettingsController>();
    final TeacherProfileController profileController = Get.put(
      TeacherProfileController(),
    );

    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: Obx(() {
        if (profileController.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF7040BE)),
          );
        }

        if (profileController.errorMessage.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  color: Colors.redAccent,
                  size: 60,
                ),
                const SizedBox(height: 16),
                Text(
                  profileController.errorMessage.value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => profileController.fetchProfile(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7040BE),
                  ),
                  child: const Text(
                    'إعادة المحاولة',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          );
        }

        final profile = profileController.profile.value;
        if (profile == null) {
          return const Center(child: Text('لا توجد بيانات'));
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(context, profile),
              const SizedBox(height: 6),
              _buildStatsRow(context, profile),
              const SizedBox(height: 3),
              _buildInfoSection(context, profile),
              const SizedBox(height: 16),
              _buildSettingsSection(context, settingsController),
              const SizedBox(height: 32),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildHeader(BuildContext context, TeacherProfileModel profile) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFB800), Color(0xFFFF8C00)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white24),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star_rounded, color: Colors.white, size: 16),
                    Text(
                      'أستاذ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.name,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.circle,
                                color: Color(0xFF34D399),
                                size: 8,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                profile.subject,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  _buildAvatar(profile),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar(TeacherProfileModel profile) {
    const String imageBaseUrl = 'http://127.0.0.1:8000/storage/';

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFFFB800), width: 3),
            color: const Color(0xFFEDE9FE),
          ),
          child: ClipOval(
            child: profile.photo != null
                ? Image.network(
                    '$imageBaseUrl${profile.photo}',
                    fit: BoxFit.cover,
                    width: 90,
                    height: 90,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.person_rounded,
                      size: 60,
                      color: Color(0xFF7040BE),
                    ),
                  )
                : const Icon(
                    Icons.person_rounded,
                    size: 60,
                    color: Color(0xFF7040BE),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsRow(BuildContext context, TeacherProfileModel profile) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      transform: Matrix4.translationValues(0, -20, 0),
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7040BE).withValues(alpha: 0.07),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Row(
          children: [
            _StatItem(
              value: profile.ratePerLesson,
              label: 'أجر الحصة',
              icon: Icons.payments_rounded,
            ),
            _buildVerticalDivider(context),
            _StatItem(
              value: profile.sectionsCount.toString(),
              label: 'الصفوف',
              icon: Icons.home_work_rounded,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVerticalDivider(BuildContext context) {
    return Container(
      width: 1,
      height: 50,
      color: context.isDarkMode ? Colors.white12 : const Color(0xFFE8DFFF),
    );
  }

  Widget _buildSettingsSection(
    BuildContext context,
    SettingsController controller,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'الإعدادات',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: context.isDarkMode
                        ? Colors.white
                        : const Color(0xFF2D1660),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 4,
                  height: 20,
                  decoration: BoxDecoration(
                    color: const Color(0xFF7040BE),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () => _SettingsSwitchRow(
              icon: controller.isDarkMode.value
                  ? Icons.dark_mode_rounded
                  : Icons.light_mode_rounded,
              iconBg: controller.isDarkMode.value
                  ? const Color(0xFF1E0A36)
                  : const Color(0xFFFFF7ED),
              iconColor: controller.isDarkMode.value
                  ? const Color(0xFFC084FC)
                  : const Color(0xFFEA580C),
              label: 'مظهر التطبيق',
              sublabel: controller.isDarkMode.value
                  ? 'الوضع الداكن'
                  : 'الوضع الفاتح',
              value: controller.isDarkMode.value,
              onChanged: (_) => controller.toggleTheme(),
            ),
          ),
          Divider(
            height: 1,
            color: context.isDarkMode
                ? Colors.white12
                : const Color(0xFFE8DFFF),
            indent: 16,
            endIndent: 16,
          ),
          _SettingsActionRow(
            icon: Icons.logout_rounded,
            iconBg: const Color(0xFFFEE2E2),
            iconColor: const Color(0xFFDC2626),
            label: 'تسجيل الخروج',
            labelColor: const Color(0xFFDC2626),
            onTap: () => _showLogoutDialog(context),
            isLast: true,
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    final AuthController authController = Get.isRegistered<AuthController>()
        ? Get.find<AuthController>()
        : Get.put(AuthController());

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: context.theme.cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          contentPadding: const EdgeInsets.fromLTRB(24, 28, 24, 8),
          actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.logout_rounded,
                  color: Color(0xFFDC2626),
                  size: 28,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'تسجيل الخروج',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: context.isDarkMode
                      ? Colors.white
                      : const Color(0xFF2D1660),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'هل أنت متأكد من تسجيل الخروج من حسابك؟',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: context.isDarkMode
                      ? Colors.white70
                      : const Color(0xFF9B8FC0),
                ),
              ),
            ],
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: TextButton.styleFrom(
                      backgroundColor: context.isDarkMode
                          ? Colors.white12
                          : const Color(0xFFF5F0FF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    child: Text(
                      'إلغاء',
                      style: TextStyle(
                        color: context.isDarkMode
                            ? Colors.white
                            : const Color(0xFF7040BE),
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      Navigator.pop(ctx);
                      await authController.logout();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFDC2626),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    child: const Text(
                      'خروج',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(BuildContext context, TeacherProfileModel profile) {
    final items = [
      _InfoData(
        icon: Icons.person_rounded,
        iconBg: const Color(0xFFEDE9FE),
        iconColor: const Color(0xFF7040BE),
        label: 'الاسم الكامل',
        value: profile.name,
      ),
      _InfoData(
        icon: Icons.menu_book_rounded,
        iconBg: const Color(0xFFDCFCE7),
        iconColor: const Color(0xFF16A34A),
        label: 'المادة',
        value: profile.subject,
      ),
      _InfoData(
        icon: Icons.account_balance_wallet_rounded,
        iconBg: const Color(0xFFFEF9C3),
        iconColor: const Color(0xFFCA8A04),
        label: 'نظام الراتب',
        value: profile.salaryType == 'per_session'
            ? 'بالحصة'
            : profile.salaryType,
      ),
      _InfoData(
        icon: Icons.email_rounded,
        iconBg: const Color(0xFFE0F2FE),
        iconColor: const Color(0xFF0284C7),
        label: 'البريد الإلكتروني',
        value: profile.email ?? 'غير متوفر',
      ),
      _InfoData(
        icon: Icons.phone_android_rounded,
        iconBg: const Color(0xFFFFF7ED),
        iconColor: const Color(0xFFEA580C),
        label: 'رقم الجوال',
        value: profile.phone ?? 'غير متوفر',
      ),
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'المعلومات الشخصية',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: context.isDarkMode
                        ? Colors.white
                        : const Color(0xFF2D1660),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 4,
                  height: 20,
                  decoration: BoxDecoration(
                    color: const Color(0xFF7040BE),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
          ...items.asMap().entries.map((e) {
            final isLast = e.key == items.length - 1;
            return _InfoRow(data: e.value, isLast: isLast);
          }),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _StatItem({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF7040BE), size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: context.isDarkMode
                  ? Colors.white
                  : const Color(0xFF2D1660),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              color: context.isDarkMode
                  ? Colors.white70
                  : const Color(0xFF9B8FC0),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoData {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final String value;

  const _InfoData({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.value,
  });
}

class _InfoRow extends StatelessWidget {
  final _InfoData data;
  final bool isLast;

  const _InfoRow({required this.data, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    data.label,
                    style: TextStyle(
                      fontSize: 11,
                      color: context.isDarkMode
                          ? Colors.white70
                          : const Color(0xFF9B8FC0),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    data.value,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: context.isDarkMode
                          ? Colors.white
                          : const Color(0xFF2D1660),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: data.iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(data.icon, color: data.iconColor, size: 22),
              ),
            ],
          ),
        ),
        if (!isLast)
          Divider(
            height: 1,
            color: context.isDarkMode
                ? Colors.white12
                : const Color(0xFFE8DFFF),
            indent: 16,
            endIndent: 16,
          ),
      ],
    );
  }
}

class _SettingsSwitchRow extends StatelessWidget {
  final IconData icon;
  final Color iconBg, iconColor;
  final String label, sublabel;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingsSwitchRow({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.sublabel,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Transform.scale(
            scale: 0.85,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: Colors.white,
              activeTrackColor: const Color(0xFF7040BE),
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: context.isDarkMode
                  ? Colors.white24
                  : const Color(0xFFE8DFFF),
            ),
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: context.isDarkMode
                      ? Colors.white70
                      : const Color(0xFF9B8FC0),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                sublabel,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: context.isDarkMode
                      ? Colors.white
                      : const Color(0xFF2D1660),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
        ],
      ),
    );
  }
}

class _SettingsActionRow extends StatelessWidget {
  final IconData icon;
  final Color iconBg, iconColor, labelColor;
  final String label;
  final VoidCallback onTap;
  final bool isLast;

  const _SettingsActionRow({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.labelColor,
    required this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 14, 16, isLast ? 20 : 14),
        child: Row(
          children: [
            Icon(
              Icons.chevron_left_rounded,
              color: context.isDarkMode
                  ? Colors.white24
                  : const Color(0xFFE8DFFF),
              size: 20,
            ),
            const Spacer(),
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: labelColor,
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
          ],
        ),
      ),
    );
  }
}

