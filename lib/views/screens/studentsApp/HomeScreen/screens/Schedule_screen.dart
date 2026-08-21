import 'package:flutter/material.dart';
import 'dart:math' as math;

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _orb1Controller;
  late AnimationController _orb2Controller;

  final double dayColumnWidth = 70.0;
  final double subjectCardWidth = 110.0;
  final double cellGap = 10.0;

  final List<String> startTimes = [
    "08:00",
    "08:45",
    "09:45",
    "10:30",
    "11:30",
    "12:15",
    "01:15",
  ];
  final List<String> days = [
    "الأحد",
    "الاثنين",
    "الثلاثاء",
    "الأربعاء",
    "الخميس",
  ];

  final List<List<String>> scheduleData = [
    ["رياضيات", "فيزياء", "كيمياء", "علوم", "عربي", "انكليزي", "رياضة"],
    ["انكليزي", "رياضة", "حاسوب", "رياضيات", "فيزياء", "كيمياء", "علوم"],
    ["كيمياء", "علوم", "عربي", "انكليزي", "رياضة", "حاسوب", "رياضيات"],
    ["حاسوب", "رياضيات", "فيزياء", "كيمياء", "علوم", "عربي", "انكليزي"],
    ["عربي", "انكليزي", "رياضة", "حاسوب", "رياضيات", "فيزياء", "كيمياء"],
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _orb1Controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _orb2Controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _orb1Controller.dispose();
    _orb2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F4FC),
        body: Stack(
          children: [
            _buildBackgroundDecor(),
            Column(
              children: [
                _buildHeader(), // الهيدر المحدث بوضع أفقي متناسق
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    children: [
                      const SizedBox(height: 10),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: _buildAlignedGrid(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundDecor() {
    return Stack(
      children: [
        Positioned(
          top: 200,
          left: -40,
          child: Icon(
            Icons.auto_awesome_mosaic_outlined,
            size: 180,
            color: const Color(0xFF8E22DB).withValues(alpha: 0.02),
          ),
        ),
        Positioned(
          bottom: 50,
          right: -30,
          child: Icon(
            Icons.school_outlined,
            size: 150,
            color: const Color(0xFF8E22DB).withValues(alpha: 0.02),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 120, // أبعاد مثالية ومتناسقة للرأس الأفقي الجديد
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF8E22DB), Color(0xFF6E0CAA)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          _buildFloatingOrb(_orb1Controller, 20, -10, 80),
          _buildFloatingOrb(_orb2Controller, 40, 140, 60),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.center, // محاذاة عمودية في المنتصف
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(
                    height: 70,
                    width: 14,
                  ), // مسافة جانبية مناسبة بين السهم والنص
                  const Text(
                    "برنامج الدوام",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  ScaleTransition(
                    scale: Tween(
                      begin: 1.0,
                      end: 1.08,
                    ).animate(_pulseController),
                    child: const Icon(
                      Icons.calendar_today_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlignedGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SizedBox(width: dayColumnWidth + cellGap),
            for (var time in startTimes)
              Container(
                width: subjectCardWidth,
                margin: EdgeInsetsDirectional.only(start: cellGap),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    time,
                    style: const TextStyle(
                      color: Color(0xFF6E0CAA),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        for (int i = 0; i < days.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Container(
                  width: dayColumnWidth,
                  height: 75,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: Text(
                    days[i],
                    style: const TextStyle(
                      color: Color(0xFF2D1460),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: cellGap),
                for (int j = 0; j < startTimes.length; j++)
                  Container(
                    width: subjectCardWidth,
                    margin: EdgeInsetsDirectional.only(
                      end: j == startTimes.length - 1 ? 0 : cellGap,
                    ),
                    child: SubjectBlock(
                      title: scheduleData[i][j],
                      time: startTimes[j],
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildFloatingOrb(
    AnimationController controller,
    double top,
    double left,
    double size,
  ) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        double angle = controller.value * 2 * math.pi;
        return Positioned(
          top: top + math.sin(angle) * 10,
          left: left + math.cos(angle) * 10,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.06),
            ),
          ),
        );
      },
    );
  }
}

class SubjectBlock extends StatefulWidget {
  final String title;
  final String time;
  const SubjectBlock({super.key, required this.title, required this.time});

  @override
  State<SubjectBlock> createState() => _SubjectBlockState();
}

class _SubjectBlockState extends State<SubjectBlock>
    with SingleTickerProviderStateMixin {
  bool isHovered = false;
  late AnimationController _shineController;

  @override
  void initState() {
    super.initState();
    _shineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
  }

  @override
  void dispose() {
    _shineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => isHovered = true);
        _shineController.forward(from: 0);
      },
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: () {},
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: const Cubic(0.34, 1.56, 0.64, 1),
          height: 75,
          transform: isHovered
              ? (Matrix4.identity()
                  ..translate(0.0, -4.0)
                  ..scale(1.02))
              : Matrix4.identity(),
          decoration: BoxDecoration(
            gradient: _getGradient(widget.title),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isHovered ? 0.12 : 0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                Center(
                  child: Text(
                    widget.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                AnimatedBuilder(
                  animation: _shineController,
                  builder: (context, child) => Positioned(
                    top: 0,
                    bottom: 0,
                    left: (_shineController.value * 250) - 100,
                    child: Transform.rotate(
                      angle: 0.5,
                      child: Container(
                        width: 40,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withValues(alpha: 0),
                              Colors.white.withValues(alpha: 0.15),
                              Colors.white.withValues(alpha: 0),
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
      ),
    );
  }

  Gradient _getGradient(String title) {
    switch (title) {
      case "رياضيات":
        return const LinearGradient(
          colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
        );
      case "فيزياء":
        return const LinearGradient(
          colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
        );
      case "كيمياء":
        return const LinearGradient(
          colors: [Color(0xFF14B8A6), Color(0xFF0D9488)],
        );
      case "علوم":
        return const LinearGradient(
          colors: [Color(0xFF10B981), Color(0xFF059669)],
        );
      case "عربي":
        return const LinearGradient(
          colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
        );
      case "انكليزي":
        return const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
        );
      case "رياضة":
        return const LinearGradient(
          colors: [Color(0xFF06B6D4), Color(0xFF0891B2)],
        );
      case "حاسوب":
        return const LinearGradient(
          colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
        );
      default:
        return const LinearGradient(
          colors: [Color(0xFF8E22DB), Color(0xFF6E0CAA)],
        );
    }
  }
}
