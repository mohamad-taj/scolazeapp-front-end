import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:scolaze/core/constants.dart';
import 'dart:math' as math;

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  final CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();

  // داتا تجريبية - جاهزة للاستبدال بـ BLoC لاحقاً
  final Map<DateTime, String> _attendanceMap = {
    DateTime(2026, 5, 1): 'present',
    DateTime(2026, 5, 3): 'absent',
    DateTime(2026, 5, 4): 'present',
    DateTime(2026, 5, 5): 'holiday',
  };

  @override
  Widget build(BuildContext context) {
    // إزالة الـ Directionality اليدوي ليعتمد على إعدادات التطبيق العامة
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Column(
        children: [
          _buildAppBar(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsetsDirectional.all(14),
              child: Column(
                children: [
                  _buildCalendarCard(),
                  const SizedBox(height: 14),
                  const _StatsCardsRow(),
                  const SizedBox(height: 14),
                  const _SummaryDonutCard(),
                  const SizedBox(height: 14),
                  _RecentRecordsList(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    // تحديد أيقونة الرجوع بناءً على اتجاه اللغة
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [kPurpleMid, kPurple],
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
        ),
      ),
      child: SizedBox(
        height: 60,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'سجل الحضور والغياب',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                // يظهر السهم بشكل صحيح حسب اللغة
                icon: Icon(
                  isRtl ? Icons.arrow_back_ios : Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 22,
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: kPurple.withValues(alpha: 0.08), blurRadius: 12),
        ],
      ),
      padding: const EdgeInsets.all(8),
      child: TableCalendar(
        // مستقبلاً سنمرر Locale(context.locale.languageCode) هنا
        locale: 'ar_SA',
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDay,
        calendarFormat: _calendarFormat,
        headerStyle: const HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          titleTextStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1e1b4b),
          ),
          leftChevronIcon: Icon(Icons.chevron_left, color: kPurple),
          rightChevronIcon: Icon(Icons.chevron_right, color: kPurple),
        ),
        calendarBuilders: CalendarBuilders(
          defaultBuilder: (context, day, focusedDay) =>
              _buildDayCell(day, 'none'),
          todayBuilder: (context, day, focusedDay) =>
              _buildDayCell(day, 'today'),
          markerBuilder: (context, day, events) {
            final status =
                _attendanceMap[DateTime(day.year, day.month, day.day)];
            if (status != null) return _buildDayCell(day, status);
            return null;
          },
        ),
        onPageChanged: (focusedDay) => setState(() => _focusedDay = focusedDay),
      ),
    );
  }

  Widget _buildDayCell(DateTime day, String status) {
    Color bg = Colors.transparent;
    Color border = const Color(0xFFe2e8f0);
    Color text = const Color(0xFF1e1b4b);

    if (status == 'today') {
      bg = const Color(0xFF1e1b4b);
      border = bg;
      text = Colors.white;
    } else if (status == 'present') {
      bg = const Color(0xFFede9fe);
      border = kPurple;
      text = kPurple;
    } else if (status == 'absent') {
      bg = const Color(0xFFFFE5EC);
      border = const Color(0xFFFF8FAB);
      text = const Color(0xFFFF8FAB);
    }

    return Center(
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: bg,
          border: Border.all(color: border, width: 1.2),
        ),
        child: Center(
          child: Text(
            '${day.day}',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: text,
            ),
          ),
        ),
      ),
    );
  }
}

// المكونات الإضافية تم تحديثها لتكون Directional

class _StatsCardsRow extends StatelessWidget {
  const _StatsCardsRow();
  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        _StatItem(
          label: 'يوم غياب',
          value: '٥',
          colors: [Color(0xFFFF8FAB), Color(0xFFFF5C8D)],
        ),
        SizedBox(width: 10),
        _StatItem(
          label: 'يوم حضور',
          value: '١٤',
          colors: [kPurpleMid, kPurple],
          icon: '✅',
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label, value;
  final List<Color> colors;
  final String? icon;
  const _StatItem({
    required this.label,
    required this.value,
    required this.colors,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (icon != null)
                  Text(icon!, style: const TextStyle(fontSize: 20)),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryDonutCard extends StatelessWidget {
  const _SummaryDonutCard();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _summaryRow('حضور', '١٤ يوم', kPurple),
              const SizedBox(height: 8),
              _summaryRow('غياب', '٥ أيام', const Color(0xFFFF8FAB)),
              const SizedBox(height: 8),
              _summaryRow('إجازة / عطلة', '١١ يوم', Colors.grey),
            ],
          ),
          const _DonutChart(percentage: 0.74),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
        ),
        const SizedBox(width: 10),
        Text(
          value,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _DonutChart extends StatelessWidget {
  final double percentage;
  const _DonutChart({required this.percentage});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      height: 70,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            painter: _DonutPainter(percentage),
            size: const Size(70, 70),
          ),
          Text(
            '${(percentage * 100).toInt()}٪',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: kPurple,
            ),
          ),
        ],
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final double percentage;
  _DonutPainter(this.percentage);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 5;
    canvas.drawCircle(center, radius, paint..color = const Color(0xFFf1f5f9));
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * percentage,
      false,
      paint..color = kPurple,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class _RecentRecordsList extends StatelessWidget {
  final List<Map<String, String>> records = [
    {'day': 'الأربعاء', 'date': '٢٠ أبريل ٢٠٢٦', 'status': 'present'},
    {'day': 'الثلاثاء', 'date': '١٩ أبريل ٢٠٢٦', 'status': 'absent'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'آخر السجلات',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 10),
        ...records.map((r) => _RecordTile(record: r)),
      ],
    );
  }
}

class _RecordTile extends StatelessWidget {
  final Map<String, String> record;
  const _RecordTile({required this.record});

  @override
  Widget build(BuildContext context) {
    final isPresent = record['status'] == 'present';
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: isPresent
                ? Colors.green.withValues(alpha: 0.1)
                : const Color(0xFFFF8FAB).withValues(alpha: 0.1),
            child: Icon(
              isPresent ? Icons.check_circle_outline : Icons.highlight_off,
              color: isPresent ? Colors.green : const Color(0xFFFF8FAB),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record['day']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                Text(
                  record['date']!,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
          Text(
            isPresent ? 'حاضر' : 'غائب',
            style: TextStyle(
              color: isPresent ? Colors.green : const Color(0xFFFF8FAB),
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

BoxDecoration _cardDecoration() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(15),
  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10)],
);
