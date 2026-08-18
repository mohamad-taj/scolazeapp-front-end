import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import 'package:scolaze/presentation/screens/mouajehApp/mouajeh_main_shell.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/student_home_screen.dart';
import 'package:scolaze/presentation/screens/teachersApp/teacher_main_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthController authController = Get.put(AuthController());

  String _selectedRole = 'student';
  bool _obscurePassword = true;

  final TextEditingController _idController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // متغيرات للتحقق من الحقول الفارغة
  bool _isIdEmpty = false;
  bool _isPasswordEmpty = false;

  @override
  void dispose() {
    _idController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _performLogin() async {
    // التحقق من الحقول وتحديث حالة الخطأ
    setState(() {
      _isIdEmpty = _idController.text.trim().isEmpty;
      _isPasswordEmpty = _passwordController.text.isEmpty;
    });

    if (_isIdEmpty || _isPasswordEmpty) {
      Get.snackbar(
        'تنبيه',
        'يرجى ملء الحقول الفارغة',
        backgroundColor: const Color.fromARGB(255, 189, 95, 218).withValues(alpha: 0.8),
        colorText: const Color.fromARGB(255, 255, 255, 255),
      );
      return;
    }

    // استدعاء دالة تسجيل الدخول الوهمية (مع تمرير الدور المختار)
    bool isSuccess = await authController.login(
      _idController.text, 
      _passwordController.text,
      _selectedRole
    );

    // إذا نجحت المحاكاة، انتقل للشاشة المناسبة
    if (isSuccess) {
      Widget targetScreen;
      if (_selectedRole == 'student') {
        targetScreen = const StudentsHomeScreen();
      } else if (_selectedRole == 'teacher') {
        targetScreen = const TeacherMainShell();
      } else {
        targetScreen = const MouajehMainNavigation();
      }
      Get.offAll(() => targetScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF221037),
        body: SafeArea(
          top: false,
          bottom: false,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 400,
                child: ClipRect(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CustomPaint(painter: _SchoolPainter()),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment(-0.6, -1),
                            end: Alignment(0, 1),
                            colors: [Color(0x29E7A9C6), Colors.transparent],
                            stops: [0.0, 0.4],
                          ),
                        ),
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0x1A3D1D68),
                              Color(0x0D221037),
                              Color(0x94221037),
                            ],
                            stops: [0.0, 0.45, 1.0],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 52,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0x6B221037),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.22),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 4,
                            height: 4,
                            decoration: const BoxDecoration(
                              color: Color(0xFFE7A9C6),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xFFE7A9C6),
                                  blurRadius: 6,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 7),
                          Text(
                            'SCOLAZE SCHOOL',
                            style: GoogleFonts.cairo(
                              fontSize: 10,
                              letterSpacing: 2.6,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Colors.white, Color(0xFFF2C9DC)],
                        stops: [0.4, 1.0],
                      ).createShader(bounds),
                      child: Text(
                        'Scolaze',
                        style: GoogleFonts.cairo(
                          fontSize: 38,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black.withValues(alpha: 0.4),
                              blurRadius: 24,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Smart School System',
                      style: GoogleFonts.cairo(
                        fontSize: 12,
                        letterSpacing: 1,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.82),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 320,
                left: 0,
                right: 0,
                bottom: 0,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(34),
                    topRight: Radius.circular(34),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(24, 26, 24, 24),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.10),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(34),
                          topRight: Radius.circular(34),
                        ),
                        border: const Border(
                          top: BorderSide(color: Color(0x59FFFFFF), width: 1),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF0F0623,
                            ).withValues(alpha: 0.3),
                            blurRadius: 50,
                            offset: const Offset(0, -20),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(
                              child: Container(
                                width: 56,
                                height: 3,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF7A4FC7),
                                      Color(0xFFE7A9C6),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Row(
                              children: [
                                Text(
                                  'أهلاً بك',
                                  style: GoogleFonts.cairo(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFFFCF8FB),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  '👋',
                                  style: TextStyle(fontSize: 18),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'سجّل دخولك للمتابعة',
                              style: GoogleFonts.cairo(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFFCBB8DA),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'نوع الحساب',
                              style: GoogleFonts.cairo(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.3,
                                color: const Color(0xFFCBB8DA),
                              ),
                            ),
                            const SizedBox(height: 9),
                            Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.06),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.12),
                                ),
                              ),
                              child: Row(
                                children: [
                                  _RoleButton(
                                    label: 'الطالب',
                                    emoji: '📘',
                                    value: 'student',
                                    selected: _selectedRole,
                                    onTap: (v) =>
                                        setState(() => _selectedRole = v),
                                  ),
                                  const SizedBox(width: 6),
                                  _RoleButton(
                                    label: 'الأستاذ',
                                    emoji: '🎓',
                                    value: 'teacher',
                                    selected: _selectedRole,
                                    onTap: (v) =>
                                        setState(() => _selectedRole = v),
                                  ),
                                  const SizedBox(width: 6),
                                  _RoleButton(
                                    label: 'الإدارة',
                                    emoji: '🧭',
                                    value: 'counselor',
                                    selected: _selectedRole,
                                    onTap: (v) =>
                                        setState(() => _selectedRole = v),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),

                            const SizedBox(height: 13),
                            _AuthField(
                              controller: _idController,
                              hint: 'رقم الطالب / المعرّف',
                              icon: Icons.badge_outlined,
                              hasError: _isIdEmpty,
                            ),
                            const SizedBox(height: 13),
                            _AuthField(
                              controller: _passwordController,
                              hint: 'كلمة المرور',
                              icon: Icons.lock_outline_rounded,
                              obscure: _obscurePassword,
                              hasError: _isPasswordEmpty,
                              suffix: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  size: 18,
                                  color: const Color(0xFFCBB8DA),
                                ),
                                onPressed: () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                              ),
                            ),
                            const SizedBox(height: 40),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Material(
                                color: Colors.transparent,
                                child: Obx(
                                  () => InkWell(
                                    onTap: authController.isLoading.value
                                        ? null
                                        : _performLogin,
                                    child: Ink(
                                      height: 52,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(18),
                                        gradient: const LinearGradient(
                                          begin: Alignment.topRight,
                                          end: Alignment.bottomLeft,
                                          colors: [
                                            Color(0xFF7A4FC7),
                                            Color(0xFF3D1D68),
                                            Color(0xFFC97BA6),
                                          ],
                                          stops: [0.0, 0.55, 1.0],
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(
                                              0xFF5A2A78,
                                            ).withValues(alpha: 0.55),
                                            blurRadius: 28,
                                            offset: const Offset(0, 16),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          if (authController.isLoading.value)
                                            const SizedBox(
                                              width: 24,
                                              height: 24,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                                strokeWidth: 2,
                                              ),
                                            )
                                          else ...[
                                            Text(
                                              'تسجيل الدخول',
                                              style: GoogleFonts.cairo(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.white,
                                                letterSpacing: 0.3,
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            const Icon(
                                              Icons.arrow_back_rounded,
                                              size: 18,
                                              color: Colors.white,
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 1,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.white.withValues(alpha: 0),
                                          Colors.white.withValues(alpha: 0.2),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  child: Text(
                                    'أو',
                                    style: GoogleFonts.cairo(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFFCBB8DA),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    height: 1,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.white.withValues(alpha: 0.2),
                                          Colors.white.withValues(alpha: 0),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Center(
                              child: RichText(
                                text: TextSpan(
                                  style: GoogleFonts.cairo(
                                    fontSize: 12.5,
                                    color: const Color(0xFFCBB8DA),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  children: [
                                    const TextSpan(text: 'ليس لديك حساب؟ '),
                                    TextSpan(
                                      text:
                                          'تستطيع الحصول على الحساب من قبل إدارة المدرسة',
                                      style: GoogleFonts.cairo(
                                        fontWeight: FontWeight.w300,
                                        color: const Color(0xFFF2C9DC),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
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
}

class _RoleButton extends StatelessWidget {
  final String label;
  final String emoji;
  final String value;
  final String selected;
  final ValueChanged<String> onTap;

  const _RoleButton({
    required this.label,
    required this.emoji,
    required this.value,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool active = selected == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: active
                ? const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFC97BA6), Color(0xFF3D1D68)],
                  )
                : null,
            boxShadow: active
                ? [
                    BoxShadow(
                      color: const Color(0xFFA0508C).withValues(alpha: 0.55),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: GoogleFonts.cairo(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: active ? Colors.white : const Color(0xFFCBB8DA),
                ),
              ),
              const SizedBox(width: 5),
              Text(emoji, style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscure;
  final Widget? suffix;
  final bool hasError;

  const _AuthField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.suffix,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      textAlign: TextAlign.right,
      style: GoogleFonts.cairo(
        fontSize: 13.5,
        color: const Color(0xFFFCF8FB),
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.cairo(
          fontSize: 13.5,
          color: const Color(0xFF9C85B0),
          fontWeight: FontWeight.w500,
        ),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.07),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Icon(icon, size: 17, color: const Color(0xFFCBB8DA)),
        ),
        prefixIcon: suffix,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: hasError
                ? Colors.redAccent
                : Colors.white.withValues(alpha: 0.16),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: hasError
                ? Colors.redAccent
                : Colors.white.withValues(alpha: 0.16),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: hasError ? Colors.redAccent : const Color(0xFFE7A9C6),
            width: 1.4,
          ),
        ),
      ),
    );
  }
}

class _SchoolPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 390, size.height / 400);

    const skyRect = Rect.fromLTWH(0, 0, 390, 400);
    final skyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF4C2A93),
          Color(0xFF3D1D68),
          Color(0xFF5A2E5E),
          Color(0xFF7A4269),
        ],
        stops: [0.0, 0.45, 0.78, 1.0],
      ).createShader(skyRect);
    canvas.drawRect(skyRect, skyPaint);

    final moonGlowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFFDF0F3).withValues(alpha: 0.65),
          const Color(0xFFFDF0F3).withValues(alpha: 0),
        ],
      ).createShader(const Rect.fromLTWH(272, 16, 100, 100));
    canvas.drawCircle(const Offset(322, 66), 50, moonGlowPaint);
    canvas.drawCircle(
      const Offset(322, 66),
      20,
      Paint()..color = const Color(0xFFFFFBF6),
    );
    canvas.drawCircle(
      const Offset(314, 58),
      3.8,
      Paint()..color = const Color(0xFFEEDDE0).withValues(alpha: 0.5),
    );
    canvas.drawCircle(
      const Offset(330, 72),
      2.6,
      Paint()..color = const Color(0xFFEEDDE0).withValues(alpha: 0.4),
    );

    final starPaint = Paint()..color = Colors.white;
    final stars = <Offset>[
      const Offset(48, 52),
      const Offset(90, 90),
      const Offset(140, 46),
      const Offset(250, 58),
      const Offset(280, 130),
      const Offset(60, 130),
      const Offset(180, 34),
      const Offset(115, 70),
    ];
    final starOpacities = [0.9, 0.6, 0.75, 0.6, 0.5, 0.5, 0.55, 0.5];
    final starRadii = [1.6, 1.1, 1.3, 1.1, 1.1, 1.1, 1.0, 0.9];
    for (var i = 0; i < stars.length; i++) {
      canvas.drawCircle(
        stars[i],
        starRadii[i],
        starPaint..color = Colors.white.withValues(alpha: starOpacities[i]),
      );
    }

    canvas.drawRect(
      const Rect.fromLTWH(-10, 268, 55, 132),
      Paint()..color = const Color(0xFF3F2361).withValues(alpha: 0.55),
    );
    canvas.drawRect(
      const Rect.fromLTWH(30, 250, 34, 150),
      Paint()..color = const Color(0xFF472A6C).withValues(alpha: 0.6),
    );
    canvas.drawRect(
      const Rect.fromLTWH(335, 238, 60, 162),
      Paint()..color = const Color(0xFF4A2A57).withValues(alpha: 0.55),
    );
    canvas.drawRect(
      const Rect.fromLTWH(296, 258, 36, 142),
      Paint()..color = const Color(0xFF54305F).withValues(alpha: 0.55),
    );

    final lampGlowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFFFE3C2).withValues(alpha: 0.9),
          const Color(0xFFFFE3C2).withValues(alpha: 0),
        ],
      ).createShader(const Rect.fromLTWH(99.5, 312, 28, 28));
    canvas.drawRect(
      const Rect.fromLTWH(112, 330, 3, 60),
      Paint()..color = const Color(0xFF2A1848).withValues(alpha: 0.9),
    );
    canvas.drawCircle(const Offset(113.5, 326), 14, lampGlowPaint);
    canvas.drawCircle(
      const Offset(113.5, 326),
      4,
      Paint()..color = const Color(0xFFFFE9C2),
    );
    final lampGlowPaint2 = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFFFE3C2).withValues(alpha: 0.9),
          const Color(0xFFFFE3C2).withValues(alpha: 0),
        ],
      ).createShader(const Rect.fromLTWH(260.5, 312, 28, 28));
    canvas.drawRect(
      const Rect.fromLTWH(273, 330, 3, 60),
      Paint()..color = const Color(0xFF2A1848).withValues(alpha: 0.9),
    );
    canvas.drawCircle(const Offset(274.5, 326), 14, lampGlowPaint2);
    canvas.drawCircle(
      const Offset(274.5, 326),
      4,
      Paint()..color = const Color(0xFFFFE9C2),
    );

    canvas.drawOval(
      Rect.fromCenter(center: const Offset(58, 336), width: 44, height: 60),
      Paint()..color = const Color(0xFF43266E).withValues(alpha: 0.88),
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(44, 322), width: 28, height: 36),
      Paint()..color = const Color(0xFF4A2C78).withValues(alpha: 0.88),
    );
    canvas.drawRect(
      const Rect.fromLTWH(54, 360, 7, 28),
      Paint()..color = const Color(0xFF241338).withValues(alpha: 0.88),
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(332, 328), width: 50, height: 64),
      Paint()..color = const Color(0xFF4A2A5F).withValues(alpha: 0.88),
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(348, 314), width: 30, height: 38),
      Paint()..color = const Color(0xFF523068).withValues(alpha: 0.88),
    );
    canvas.drawRect(
      const Rect.fromLTWH(328, 356, 7, 30),
      Paint()..color = const Color(0xFF241338).withValues(alpha: 0.88),
    );

    final sidePath = Path()
      ..moveTo(302, 222)
      ..lineTo(322, 236)
      ..lineTo(322, 400)
      ..lineTo(302, 400)
      ..close();
    canvas.drawPath(
      sidePath,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF6A3FBE), Color(0xFF2A1550)],
        ).createShader(const Rect.fromLTWH(302, 222, 20, 178)),
    );

    const facadeRect = Rect.fromLTWH(86, 222, 216, 178);
    canvas.drawRect(
      facadeRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF8B62DE), Color(0xFF5F35A8), Color(0xFF341A5E)],
          stops: [0.0, 0.55, 1.0],
        ).createShader(facadeRect),
    );
    canvas.drawRect(
      const Rect.fromLTWH(86, 222, 216, 6),
      Paint()..color = const Color(0xFFB79AE8).withValues(alpha: 0.5),
    );

    final roofPath = Path()
      ..moveTo(70, 222)
      ..lineTo(194, 150)
      ..lineTo(318, 222)
      ..close();
    canvas.drawPath(
      roofPath,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFAF88EE), Color(0xFF7C56D2)],
        ).createShader(const Rect.fromLTWH(70, 150, 248, 72)),
    );
    final roofShadePath = Path()
      ..moveTo(194, 150)
      ..lineTo(318, 222)
      ..lineTo(322, 236)
      ..lineTo(194, 160)
      ..close();
    canvas.drawPath(
      roofShadePath,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFF7A4FC7), Color(0xFF5A3499)],
        ).createShader(const Rect.fromLTWH(194, 150, 128, 86)),
    );
    canvas.drawRect(
      const Rect.fromLTWH(70, 222, 248, 7),
      Paint()..color = const Color(0xFF432A78).withValues(alpha: 0.55),
    );

    final pedimentPath = Path()
      ..moveTo(150, 214)
      ..lineTo(194, 182)
      ..lineTo(238, 214)
      ..close();
    canvas.drawPath(
      pedimentPath,
      Paint()..color = const Color(0xFF7248C4).withValues(alpha: 0.5),
    );
    canvas.drawCircle(
      const Offset(194, 204),
      7,
      Paint()..color = const Color(0xFFB79AE8).withValues(alpha: 0.6),
    );

    final colXs = [102.0, 132.0, 162.0, 224.0, 254.0, 284.0];
    for (final x in colXs) {
      canvas.drawRect(
        Rect.fromLTWH(x, 236, 11, 120),
        Paint()..color = const Color(0xFF6A44BE).withValues(alpha: 0.95),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 3, 234, 17, 6),
          const Radius.circular(1.5),
        ),
        Paint()..color = const Color(0xFF9B72E8).withValues(alpha: 0.85),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 2, 354, 15, 5),
          const Radius.circular(1),
        ),
        Paint()..color = const Color(0xFF432A78).withValues(alpha: 0.7),
      );
      canvas.drawRect(
        Rect.fromLTWH(x, 240, 3, 112),
        Paint()..color = const Color(0xFFB79AE8).withValues(alpha: 0.35),
      );
    }

    final archXs = [94.0, 124.0, 154.0, 216.0, 246.0, 276.0];
    for (final x in archXs) {
      final archPath = Path()
        ..moveTo(x, 258)
        ..quadraticBezierTo(x + 5, 249, x + 10, 258)
        ..lineTo(x + 10, 276)
        ..lineTo(x, 276)
        ..close();
      canvas.drawPath(
        archPath,
        Paint()..color = const Color(0xFFF6CFCF).withValues(alpha: 0.85),
      );
    }

    for (final x in archXs) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x + 2, 296, 7, 10),
          const Radius.circular(1.5),
        ),
        Paint()..color = const Color(0xFFE9C8E0).withValues(alpha: 0.5),
      );
    }

    final entranceGlowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFF7D4C9).withValues(alpha: 0.95),
          const Color(0xFFF0B8C8).withValues(alpha: 0.35),
          const Color(0xFFF0B8C8).withValues(alpha: 0),
        ],
        stops: const [0.0, 0.6, 1.0],
      ).createShader(const Rect.fromLTWH(146, 274, 96, 96));
    canvas.drawCircle(const Offset(194, 322), 48, entranceGlowPaint);

    final entranceOuter = Path()
      ..moveTo(170, 356)
      ..lineTo(170, 318)
      ..arcToPoint(const Offset(218, 318), radius: const Radius.circular(24))
      ..lineTo(218, 356)
      ..close();
    canvas.drawPath(entranceOuter, Paint()..color = const Color(0xFF1B0D3F));

    final entranceInner = Path()
      ..moveTo(180, 356)
      ..lineTo(180, 326)
      ..arcToPoint(const Offset(208, 326), radius: const Radius.circular(14))
      ..lineTo(208, 356)
      ..close();
    canvas.drawPath(entranceInner, Paint()..color = const Color(0xFF3D1D68));

    final stepsOuter = Path()
      ..moveTo(150, 400)
      ..lineTo(238, 400)
      ..lineTo(232, 388)
      ..lineTo(156, 388)
      ..close();
    canvas.drawPath(
      stepsOuter,
      Paint()..color = const Color(0xFF3F2361).withValues(alpha: 0.75),
    );
    final stepsMid = Path()
      ..moveTo(156, 388)
      ..lineTo(232, 388)
      ..lineTo(227, 378)
      ..lineTo(161, 378)
      ..close();
    canvas.drawPath(
      stepsMid,
      Paint()..color = const Color(0xFF4A2A6E).withValues(alpha: 0.6),
    );
    final stepsTop = Path()
      ..moveTo(161, 378)
      ..lineTo(227, 378)
      ..lineTo(222, 368)
      ..lineTo(166, 368)
      ..close();
    canvas.drawPath(
      stepsTop,
      Paint()..color = const Color(0xFF54305F).withValues(alpha: 0.5),
    );

    canvas.drawRect(
      const Rect.fromLTWH(0, 330, 390, 70),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF3F2361).withValues(alpha: 0),
            const Color(0xFF241338).withValues(alpha: 0.9),
          ],
        ).createShader(const Rect.fromLTWH(0, 330, 390, 70)),
    );

    const towerRect = Rect.fromLTWH(170, 96, 48, 70);
    canvas.drawRect(
      towerRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFD3B4EE), Color(0xFF7C56D2)],
        ).createShader(towerRect),
    );
    canvas.drawRect(
      const Rect.fromLTWH(170, 96, 48, 6),
      Paint()..color = const Color(0xFFEADAF7).withValues(alpha: 0.5),
    );

    final domePath = Path()
      ..moveTo(158, 96)
      ..lineTo(194, 58)
      ..lineTo(230, 96)
      ..close();
    canvas.drawPath(
      domePath,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF0DDF5), Color(0xFFC79AE0)],
        ).createShader(const Rect.fromLTWH(158, 58, 72, 38)),
    );

    canvas.drawCircle(
      const Offset(194, 126),
      14,
      Paint()..color = const Color(0xFF3A1F6A),
    );
    canvas.drawCircle(
      const Offset(194, 126),
      14,
      Paint()
        ..color = const Color(0xFFF8ECF3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
    canvas.drawCircle(
      const Offset(194, 126),
      1.6,
      Paint()..color = const Color(0xFFF8ECF3),
    );
    canvas.drawLine(
      const Offset(194, 126),
      const Offset(194, 117),
      Paint()
        ..color = const Color(0xFFF8ECF3)
        ..strokeWidth = 1.4
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      const Offset(194, 126),
      const Offset(200, 129),
      Paint()
        ..color = const Color(0xFFF8ECF3)
        ..strokeWidth = 1.4
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(180, 140, 6, 9),
        const Radius.circular(1),
      ),
      Paint()..color = const Color(0xFFF6CFCF).withValues(alpha: 0.7),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(202, 140, 6, 9),
        const Radius.circular(1),
      ),
      Paint()..color = const Color(0xFFF6CFCF).withValues(alpha: 0.7),
    );

    canvas.drawCircle(
      const Offset(194, 55),
      2.4,
      Paint()..color = const Color(0xFFF0DDF5),
    );
    canvas.drawLine(
      const Offset(194, 53),
      const Offset(194, 24),
      Paint()
        ..color = const Color(0xFFF8ECF3)
        ..strokeWidth = 1.6,
    );
    final flagPath = Path()
      ..moveTo(194, 25)
      ..quadraticBezierTo(210, 28, 194, 40)
      ..close();
    canvas.drawPath(flagPath, Paint()..color = const Color(0xFFE7A9C6));

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
