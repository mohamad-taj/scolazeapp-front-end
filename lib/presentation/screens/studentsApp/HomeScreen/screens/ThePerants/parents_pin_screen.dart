import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/ThePerants/parents_home_screen.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/student_home_screen.dart';

class ParentPinScreen extends StatefulWidget {
  const ParentPinScreen({super.key});

  @override
  State<ParentPinScreen> createState() => _ParentPinScreenState();
}

class _ParentPinScreenState extends State<ParentPinScreen>
    with TickerProviderStateMixin {
  static const String _correctPin = '1234';
  String _pin = '';
  bool _hasError = false;
  bool _showSuccess = false;

  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;
  late AnimationController _successController;
  late AnimationController _modalController;
  late Animation<double> _modalScale;
  bool _showModal = false;

  @override
  void initState() {
    super.initState();

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _shakeAnimation = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );

    _successController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _modalController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _modalScale = CurvedAnimation(
      parent: _modalController,
      curve: Curves.easeOutBack,
    );
  }

  @override
  void dispose() {
    _shakeController.dispose();
    _successController.dispose();
    _modalController.dispose();
    super.dispose();
  }

  void _addDigit(String d) {
    if (_pin.length >= 4 || _showModal) return;
    setState(() {
      _hasError = false;
      _pin += d;
    });
    if (_pin.length == 4) {
      Future.delayed(const Duration(milliseconds: 300), _openModal);
    }
  }

  void _deleteDigit() {
    if (_pin.isEmpty || _showModal) return;
    setState(() {
      _hasError = false;
      _pin = _pin.substring(0, _pin.length - 1);
    });
  }

  void _openModal() {
    setState(() => _showModal = true);
    _modalController.forward();
  }

  void _cancelPin() {
    _modalController.reverse().then((_) {
      setState(() {
        _showModal = false;
        _pin = '';
        _hasError = false;
      });
    });
  }

  void _confirmPin() {
    _modalController.reverse().then((_) {
      setState(() => _showModal = false);
      if (_pin == _correctPin) {
        setState(() => _showSuccess = true);
        Future.delayed(const Duration(milliseconds: 1800), () {
          if (mounted) {
            setState(() {
              _showSuccess = false;
              _pin = '';
            });
            // 👈 الانتقال الفعلي إلى واجهة الأهالي الداخلية بعد إدخال الرمز بنجاح
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const ParentsHomeScreen(),
              ),
            );
          }
        });
      } else {
        setState(() => _hasError = true);
        _shakeController.forward(from: 0);
        Future.delayed(const Duration(milliseconds: 1400), () {
          if (mounted) {
            setState(() {
              _pin = '';
              _hasError = false;
            });
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _background(), // خلفية الواجهة الأصلية
          // 🟢 زر إغلاق (X) للرجوع إلى الواجهة الرئيسية للتلميذ قبل إدخال الرمز
          // زر إغلاق (X) للرجوع
          Positioned(
            top: MediaQuery.of(context).padding.top + 12,
            right: 16,
            child: GestureDetector(
              onTap: () {
                // 🟢 يعود للرئيسية مباشرة ويمسح كدسة التنقل لمنع الشاشة السوداء
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) =>
                        const StudentsHomeScreen(), // 👈 واجهتك الرئيسية
                  ),
                  (route) => false,
                );
              },
              child: Container(
                // بقية تصميم الزر الدائري كما هو بدون تغيير...
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.25),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.close_rounded, // أيقونة الإغلاق الأنيقة
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 56),
                _buildHeader(),
                Expanded(child: _buildContent()),
              ],
            ),
          ),
          if (_showModal) _buildModalOverlay(),
          if (_showSuccess) _buildSuccessOverlay(),
        ],
      ),
    );
  }

  Widget _background() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF9D66FF), Color(0xFF7B42D8), Color(0xFF5C2DA0)],
          stops: [0.0, 0.45, 1.0],
        ),
      ),
      child: Stack(
        children: [
          _decoCircle(-100, null, -80, null, 320),
          _decoCircle(null, 200, null, -70, 220),
          _decoCircle(200, null, -40, null, 160),
          Positioned.fill(child: CustomPaint(painter: _WavePainter())),
        ],
      ),
    );
  }

  Widget _decoCircle(
    double? top,
    double? bottom,
    double? right,
    double? left,
    double size,
  ) {
    return Positioned(
      top: top,
      bottom: bottom,
      right: right,
      left: left,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.06),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: Colors.white.withValues(alpha: 0.15),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.35),
              width: 2,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => Icon(
                Icons.school_rounded,
                size: 44,
                color: Colors.white.withValues(alpha: 0.6),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        ShaderMask(
          shaderCallback: (b) => const LinearGradient(
            colors: [Color(0xFFFFD580), Colors.white, Color(0xFFE8C8FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(b),
          child: const Text(
            'Scolaze',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 2,
              shadows: [
                Shadow(
                  color: Color(0x55000000),
                  offset: Offset(0, 2),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '· Smart School System ·',
          style: TextStyle(
            fontSize: 13,
            color: Colors.white.withValues(alpha: 0.65),
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'بوابة الأهل 👨‍👩‍👧',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 24),
        _buildPinDots(),
        const SizedBox(height: 10),
        AnimatedOpacity(
          opacity: _hasError ? 1 : 0,
          duration: const Duration(milliseconds: 200),
          child: Text(
            '❌ الرمز السري غير صحيح، حاول مجدداً',
            style: TextStyle(
              fontSize: 12,
              color: Colors.pink[100],
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 24),
        _buildNumpad(),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withValues(alpha: 0.6),
                height: 1.6,
              ),
              children: [const TextSpan(text: 'الرمز السري لبوابة الأهالي')],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPinDots() {
    return AnimatedBuilder(
      animation: _shakeAnimation,
      builder: (_, child) {
        final offset = _hasError
            ? Offset(
                8 * (0.5 - (_shakeAnimation.value % 0.25) / 0.25).abs() * 2 - 1,
                0,
              )
            : Offset.zero;
        return Transform.translate(offset: offset * 7, child: child);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(4, (i) {
          final filled = i < _pin.length;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            margin: const EdgeInsets.symmetric(horizontal: 8),
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _hasError
                  ? const Color(0xFFFF6B8A)
                  : filled
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.25),
              border: Border.all(
                color: _hasError
                    ? const Color(0xFFFF6B8A)
                    : Colors.white.withValues(alpha: 0.55),
                width: 2.5,
              ),
              boxShadow: filled && !_hasError
                  ? [
                      BoxShadow(
                        color: Colors.white.withValues(alpha: 0.5),
                        blurRadius: 10,
                      ),
                    ]
                  : null,
            ),
          );
        }),
      ),
    );
  }

  Widget _buildNumpad() {
    final keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '', '0', '⌫'];
    return SizedBox(
      width: 290,
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 11,
        mainAxisSpacing: 11,
        childAspectRatio: 290 / 3 / 64,
        children: keys.map((k) {
          if (k.isEmpty) return const SizedBox.shrink();
          final isDel = k == '⌫';
          return GestureDetector(
            onTap: () => isDel ? _deleteDigit() : _addDigit(k),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 100),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: isDel
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.white.withValues(alpha: 0.13),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.22),
                  width: 1.5,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                  child: Center(
                    child: Text(
                      k,
                      style: TextStyle(
                        fontSize: isDel ? 22 : 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildModalOverlay() {
    return Positioned.fill(
      child: GestureDetector(
        onTap: _cancelPin,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            color: const Color(0xFF1E0A46).withValues(alpha: 0.6),
            child: Center(
              child: GestureDetector(
                onTap: () {},
                child: ScaleTransition(
                  scale: _modalScale,
                  child: Container(
                    width: 320,
                    padding: const EdgeInsets.fromLTRB(26, 30, 26, 24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(
                            0xFF501E96,
                          ).withValues(alpha: 0.35),
                          blurRadius: 60,
                          offset: const Offset(0, 20),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 66,
                          height: 66,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [Color(0xFFEDE7FF), Color(0xFFC4A0FF)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: const Center(
                            child: Text('🔐', style: TextStyle(fontSize: 30)),
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'تأكيد الرمز السري',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF2D1A5A),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            4,
                            (_) => Container(
                              width: 13,
                              height: 13,
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF9D66FF),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'هل أنت متأكد من الرمز السري؟\nسيتم فتح بوابة الأهل عند التأكيد.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                            height: 1.65,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: _cancelPin,
                                child: Container(
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF3EFFF),
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: const Color(0xFFD4C0FF),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      '❌ لا، تراجع',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF6A39B5),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: GestureDetector(
                                onTap: _confirmPin,
                                child: Container(
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF9D66FF),
                                        Color(0xFF6A39B5),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(
                                          0xFF6A39B5,
                                        ).withValues(alpha: 0.4),
                                        blurRadius: 18,
                                        offset: const Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: const Center(
                                    child: Text(
                                      '✅ نعم، تأكيد',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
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
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessOverlay() {
    return Positioned.fill(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF9D66FF), Color(0xFF5C2DA0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 400),
              curve: Curves.elasticOut,
              builder: (_, v, child) => Transform.scale(scale: v, child: child),
              child: const Text('🏠', style: TextStyle(fontSize: 72)),
            ),
            const SizedBox(height: 16),
            const Text(
              'مرحباً بك في بوابة الأهل',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'جاري تحميل البيانات...',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()..color = Colors.white.withValues(alpha: 0.05);
    final paint2 = Paint()..color = Colors.white.withValues(alpha: 0.04);

    final path1 = Path()
      ..moveTo(0, size.height * 0.83)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.76,
        size.width * 0.5,
        size.height * 0.82,
      )
      ..quadraticBezierTo(
        size.width * 0.75,
        size.height * 0.88,
        size.width,
        size.height * 0.81,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path1, paint1);

    final path2 = Path()
      ..moveTo(0, size.height * 0.89)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.83,
        size.width * 0.5,
        size.height * 0.88,
      )
      ..quadraticBezierTo(
        size.width * 0.75,
        size.height * 0.93,
        size.width,
        size.height * 0.87,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
