import 'package:flutter/material.dart';
import 'package:scolaze/presentation/screens/login_screen.dart';

// ════════════════════════════════════════════════════════════════════════════
//  MeScreen  —  UI فقط بدون أي dependency خارجية
//  ✦ Dark mode toggle           — setState محلي
//  ✦ Logout dialog تأكيد
//
//  ملاحظة: عند ربط GetX لاحقاً، استبدل _isDark بـ SettingsController.isDark
// ════════════════════════════════════════════════════════════════════════════

class MeScreen extends StatefulWidget {
  /// [onLogout] — مررها من الشاشة الأم للخروج الفعلي.
  /// إذا لم تُمرَّر يرجع للشاشة السابقة فقط.
  final VoidCallback? onLogout;

  const MeScreen({super.key, this.onLogout});

  @override
  State<MeScreen> createState() => _MeScreenState();
}

class _MeScreenState extends State<MeScreen> {
  // ── الألوان ───────────────────────────────────────────────────────────────
  static const Color p1 = Color(0xFF4A0E8F);
  static const Color mainColor = Color(0xFF6E0CAA);
  static const Color p2 = Color(0xFF6D28D9);
  static const Color p3 = Color(0xFF8B5CF6);
  static const Color p4 = Color(0xFFC4B5FD);
  static const Color p5 = Color(0xFFEDE9FE);
  static const Color gold = Color(0xFFF59E0B);
  static const Color lightBg = Color(0xFFF5F3FF);
  static const Color darkBg = Color(0xFF1E0A3C);
  static const Color darkCard = Color(0xFF2A1050);
  static const Color darkMuted = Color(0xFF9D8FCC);
  static const Color muted = Color(0xFF7C6FAD);
  static const Color borderCol = Color(0xFFE8E2F5);
  static const Color darkBorderCol = Color(0xFF3D2870);
  static const Color redColor = Color(0xFFE84545);

  // ── الحالة المحلية (UI فقط — تُنقل لـ GetX لاحقاً) ───────────────────────
  bool _isDark = false;

  // ── helpers ───────────────────────────────────────────────────────────────
  Color get _bg => _isDark ? darkBg : lightBg;
  Color get _cardBg => _isDark ? darkCard : Colors.white;
  Color get _textMain => _isDark ? Colors.white : const Color(0xFF1E0A3C);
  Color get _textMuted => _isDark ? darkMuted : muted;
  Color get _divider => _isDark ? darkBorderCol : borderCol;

  // ── build ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: _bg,
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _buildHero()),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),

                    // ── معلومات شخصية ──────────────────────────────────────
                    _sectionTitle('المعلومات الشخصية'),
                    const SizedBox(height: 12),
                    _buildInfoCard(),
                    const SizedBox(height: 28),

                    // ── إعدادات ────────────────────────────────────────────
                    _sectionTitle('الإعدادات'),
                    const SizedBox(height: 12),
                    _buildSettingsCard(),
                    const SizedBox(height: 28),

                    // ── تسجيل الخروج ───────────────────────────────────────
                    _buildLogoutButton(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  // ══════════════════════════════════════════════════════════════════════════
  //  Hero
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildHero() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [mainColor, mainColor, Color(0xFF9333EA)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -80,
            left: -60,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.06),
              ),
            ),
          ),
          Positioned(
            bottom: -40,
            right: -30,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.07),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // App name
                  const Text(
                    'Scolaze',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 22),
                  // Avatar + name
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildAvatar(),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'ديما عبود',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 24,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                height: 1.2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black26,
                                    blurRadius: 12,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                _tag('الثالث الثانوي', gold),
                                _tag('علمي – أ', p4),
                              ],
                            ),
                          ],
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
    );
  }
  Widget _buildAvatar() {
    return Container(
      width: 84,
      height: 84,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: SweepGradient(
          colors: [gold, Color(0xFFC084FC), p2, Colors.white, gold],
        ),
      ),
      padding: const EdgeInsets.all(3),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [p3, p1],
          ),
          border: Border.all(color: p1, width: 2),
        ),
        child: const Center(
          child: Text(
            'د ع',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _tag(String label, Color dotColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  //  Section title
  // ══════════════════════════════════════════════════════════════════════════
  Widget _sectionTitle(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [p2, p3],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: _textMain,
          ),
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  //  Info card (الأصلي بدون تغيير)
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildInfoCard() {
    return _card(
      Column(
        children: [
          _infoRow(
            '👤',
            const Color(0xFFF3E8FF),
            'الاسم الكامل',
            'ديما عبود',
            true,
          ),
          _infoRow(
            '🎂',
            const Color(0xFFFFF8E7),
            'تاريخ الميلاد',
            '١٥ مارس ٢٠٠٧',
            true,
          ),
          _infoRow(
            '🏫',
            const Color(0xFFEFF6FF),
            'المدرسة',
            'ثانوية الإمام الشافعي',
            true,
          ),
          _infoRow(
            '📚',
            const Color(0xFFEFFDF4),
            'الصف والشعبة',
            'الثالث الثانوي — علمي أ',
            true,
          ),
          _infoRow(
            '📞',
            const Color(0xFFFFF1F2),
            'رقم ولي الأمر',
            '+966 5X XXX XXXX',
            true,
          ),
          _infoRow(
            '🆔',
            const Color(0xFFF3F4F6),
            'الرقم الطلابي',
            'SCZ-2025-0047',
            false,
          ),
        ],
      ),
    );
  }

  Widget _infoRow(
    String emoji,
    Color iconBg,
    String label,
    String value,
    bool hasDivider,
  ) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              _iconBox(emoji, iconBg),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: _textMuted,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      value,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: _textMain,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (hasDivider)
          Divider(
            height: 1,
            thickness: 1,
            color: _divider,
            indent: 16,
            endIndent: 16,
          ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  //  Settings card
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildSettingsCard() {
    return _card(
      Column(
        children: [
          // ── الوضع الداكن ──────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                _iconBox(
                  _isDark ? '🌙' : '☀️',
                  _isDark ? const Color(0xFF2D1A50) : const Color(0xFFFFF8E7),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'الوضع الداكن',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: _textMain,
                    ),
                  ),
                ),
                // Switch مخصص ────────────────────────────────────────────────
                _darkSwitch(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Dark mode custom switch ───────────────────────────────────────────────
  Widget _darkSwitch() {
    return GestureDetector(
      onTap: () => setState(() => _isDark = !_isDark),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        width: 52,
        height: 28,
        decoration: BoxDecoration(
          gradient: _isDark
              ? const LinearGradient(
                  colors: [p2, p3],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                )
              : null,
          color: _isDark ? null : const Color(0xFFD1C4E9),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              left: _isDark ? 25 : 3,
              top: 3,
              child: Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    _isDark ? '🌙' : '☀️',
                    style: const TextStyle(fontSize: 11),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  //  Logout button + dialog
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildLogoutButton() {
    return GestureDetector(
      onTap: _showLogoutDialog,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: redColor.withValues(alpha: 0.45),
            width: 1.5,
          ),
          color: redColor.withValues(alpha: _isDark ? 0.12 : 0.06),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🚪', style: TextStyle(fontSize: 17)),
            const SizedBox(width: 8),
            const Text(
              'تسجيل الخروج',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: redColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 28),
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 22),
            decoration: BoxDecoration(
              color: _cardBg,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: p1.withValues(alpha: 0.18),
                  blurRadius: 40,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // أيقونة
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: redColor.withValues(alpha: 0.10),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text('🚪', style: TextStyle(fontSize: 26)),
                  ),
                ),
                const SizedBox(height: 16),

                // عنوان
                Text(
                  'تسجيل الخروج',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: _textMain,
                  ),
                ),
                const SizedBox(height: 8),

                // نص التأكيد
                Text(
                  'هل أنت متأكد من تسجيل الخروج؟',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _textMuted,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),

                // الأزرار
                Row(
                  children: [
                    // إلغاء
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          decoration: BoxDecoration(
                            color: _isDark
                                ? Colors.white.withValues(alpha: 0.07)
                                : p5,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: _isDark
                                  ? darkBorderCol
                                  : p4.withValues(alpha: 0.5),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'إلغاء',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: _isDark ? const Color(0xFFBBAEE0) : p2,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // تأكيد
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop(); // إغلاق الدايالوج

                          // العودة لصفحة اللوجن ومسح السجل
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                            (route) => false,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [redColor, Color(0xFFFF6B6B)],
                            ),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: redColor.withValues(alpha: 0.35),
                                blurRadius: 14,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'تأكيد',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  //  Shared helpers
  // ══════════════════════════════════════════════════════════════════════════

  /// Rounded card container بنفس ستايل الشاشة
  Widget _card(Widget child) {
    return Container(
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: p1.withValues(alpha: _isDark ? 0.15 : 0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  /// Icon box مربع بنفس ستايل infoRow
  Widget _iconBox(String emoji, Color bg) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(child: Text(emoji, style: const TextStyle(fontSize: 16))),
    );
  }
}

