import 'package:flutter/material.dart';

import 'parents_home_screen.dart';

// ─── خانة تبريرات الغياب ────────────────────────────────────

class AbsenceScreen extends StatefulWidget {
  const AbsenceScreen({super.key});
  @override
  State<AbsenceScreen> createState() => _AbsenceScreenState();
}

class _AbsenceScreenState extends State<AbsenceScreen> {
  int _selectedReason = 0;
  final _controller = TextEditingController();
  bool _submitted = false;

  final _reasons = [
    ('🤒', 'مرض'),
    ('🏥', 'موعد طبي'),
    ('👨‍👩‍👦', 'ظروف عائلية'),
    ('✈️', 'سفر'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          AppHeader(
            title: 'تبرير الغياب',
            subtitle: 'تقديم عذر رسمي',
            icon: '📅',
            showBack: true,
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                children: [
                  const SectionHeader(title: 'سجل الغياب', badge: '2 أيام'),
                  _absenceRecord(
                    'الأحد 8 يونيو 2025',
                    'الدوام كاملاً — 7:30 ص حتى 2:00 م',
                    '6 حصص',
                    'غير مبرر',
                    AppColors.red,
                    const Color(0xFFFEF2F2),
                  ),
                  _absenceRecord(
                    'الخميس 28 مايو 2025',
                    'تأخر عن الطابور الصباحي',
                    'حصة واحدة',
                    'تم التبرير',
                    AppColors.green,
                    const Color(0xFFECFDF5),
                  ),

                  const SectionHeader(
                    title: 'تقديم تبرير غياب جديد',
                    badge: 'طلب',
                  ),
                  _buildForm(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _absenceRecord(
    String date,
    String desc,
    String duration,
    String status,
    Color color,
    Color bg,
  ) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D7C3AED),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Icon(Icons.calendar_today_rounded, color: color, size: 20),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  date,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$desc · $duration',
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(fontSize: 11, color: AppColors.muted),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    if (_submitted) {
      return Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: AppColors.green.withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        child: const Column(
          children: [
            Icon(Icons.check_circle_rounded, color: AppColors.green, size: 48),
            SizedBox(height: 12),
            Text(
              'تم إرسال الطلب بنجاح',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: AppColors.text,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'ستقوم إدارة المدرسة بمراجعة العذر وتحديث السجل فوراً.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.muted,
                height: 1.5,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A7C3AED),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Text(
            '1. اختر تاريخ الغياب المراد تبريره',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.bg.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: const Row(
              textDirection: TextDirection.rtl,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'الأحد 8 يونيو 2025 (الدوام كاملاً)',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Icon(Icons.arrow_drop_down_rounded, color: AppColors.muted),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            '2. سبب الغياب الرئيسي',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            textDirection: TextDirection.rtl,
            children: List.generate(_reasons.length, (index) {
              final isSelected = _selectedReason == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedReason = index),
                  child: Container(
                    margin: EdgeInsets.only(
                      left: index == _reasons.length - 1 ? 0 : 6,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.p6 : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isSelected ? AppColors.p3 : AppColors.border,
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _reasons[index].$1,
                          style: const TextStyle(fontSize: 20),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _reasons[index].$2,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: isSelected ? AppColors.p2 : AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          const Text(
            '3. تفاصيل إضافية أو نص التبرير (اختياري)',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _controller,
            maxLines: 3,
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 13, color: AppColors.text),
            decoration: InputDecoration(
              hintText: 'اكتب هنا أي تفاصيل تود إطلاع الإدارة عليها...',
              hintStyle: const TextStyle(fontSize: 12, color: AppColors.muted),
              filled: true,
              fillColor: AppColors.bg.withValues(alpha: 0.3),
              contentPadding: const EdgeInsets.all(12),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.p3, width: 1.5),
              ),
            ),
          ),
          const SizedBox(height: 20),
          _submitBtn(context),
        ],
      ),
    );
  }

  Widget _submitBtn(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() => _submitted = true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              '✅ تم إرسال التبرير بنجاح',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w700,
              ),
            ),
            backgroundColor: AppColors.green,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x557C3AED),
              blurRadius: 16,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'إرسال التبرير',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 6),
            Icon(Icons.arrow_back, color: Colors.white, size: 16),
          ],
        ),
      ),
    );
  }
}
