import 'package:flutter/material.dart';

import 'parents_home_screen.dart';

// ─── خانة الملاحظات والرسائل ────────────────────────────────

class _NoteMessage {
  final String teacher;
  final String subject;
  final String time;
  final String body;
  final String avatar;
  final Color accent1;
  final Color accent2;
  final Color avatarBg;
  final bool unread;

  const _NoteMessage({
    required this.teacher,
    required this.subject,
    required this.time,
    required this.body,
    required this.avatar,
    required this.accent1,
    required this.accent2,
    required this.avatarBg,
    required this.unread,
  });
}

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  static const _messages = [
    _NoteMessage(
      teacher: 'أ. عمر الحسن',
      subject: 'الرياضيات · منذ ساعة',
      time: '',
      body:
          'أحمد طالب متميز وأداؤه في الفصل ممتاز. أنصح بمتابعة تمارين المشتقات بشكل أكبر لأن الامتحان القادم سيركز عليها.',
      avatar: '👨‍🏫',
      accent1: Color(0xFF7C4FE0),
      accent2: Color(0xFFA090C4),
      avatarBg: Color(0xFFF3F0FF),
      unread: true,
    ),
    _NoteMessage(
      teacher: 'أ. ليلى المصري',
      subject: 'اللغة العربية · أمس',
      time: '',
      body:
          'تحسّن أداء أحمد في التعبير الكتابي بشكل ملحوظ. لكن يحتاج إلى مزيد من القراءة لتعزيز ثروته اللغوية.',
      avatar: '👩‍🏫',
      accent1: Color(0xFFE8A020),
      accent2: Color(0xFFFFD56B),
      avatarBg: Color(0xFFFFF9EB),
      unread: true,
    ),
    _NoteMessage(
      teacher: 'أ. سارة النجار',
      subject: 'الكيمياء · منذ يومين',
      time: '',
      body:
          'يحتاج أحمد إلى تسليم وظيفة "تقرير التفاعلات" التي انتهى موعدها. يُرجى التواصل مع الطالب لتسليمها في أقرب وقت.',
      avatar: '👩‍🔬',
      accent1: Color(0xFF00B86B),
      accent2: Color(0xFF56E39F),
      avatarBg: Color(0xFFE6FFF4),
      unread: true,
    ),
    _NoteMessage(
      teacher: 'أ. خالد الزيد',
      subject: 'الفيزياء · منذ 3 أيام',
      time: '',
      body:
          'أداء أحمد في الفيزياء جيد جداً. أنصح بمراجعة قوانين الحركة قبل اختبار الفصل القادم الأسبوع المقبل.',
      avatar: '👨‍🔬',
      accent1: Color(0xFFE84545),
      accent2: Color(0xFFFF7676),
      avatarBg: Color(0xFFFFF0F0),
      unread: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4EEFF), //
      body: Column(
        children: [
          AppHeader(
            title: 'الملاحظات',
            subtitle: 'رسائل المعلمين للأهل', //
            icon: '💬',
            showBack: true, //
            onBack: () => Navigator.pop(context), //
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(), //[cite: 11]
              child: Column(
                children: [
                  const SectionHeader(
                    title: 'رسائل المعلمين',
                    badge: '4 رسائل',
                  ), //[cite: 11]
                  ..._messages.map((m) => _MessageCard(msg: m)), //[cite: 11]
                  const SizedBox(height: 24), //[cite: 11]
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageCard extends StatelessWidget {
  final _NoteMessage msg;
  const _MessageCard({required this.msg});

  // تابع لعرض نافذة الملاحظة بشكل كامل ومنسق عند الضغط
  void _showNoteDetail(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          backgroundColor: Colors.white,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // الشريط الملون العلوي المطابق للكرت
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [msg.accent1, msg.accent2],
                    ),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      // الهيدر الخاص بتفاصيل مرسل الرسالة
                      Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: msg.avatarBg,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Center(
                              child: Text(
                                msg.avatar,
                                style: const TextStyle(fontSize: 24),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  msg.teacher,
                                  style: const TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF6E0CAA),
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  msg.subject,
                                  style: const TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 11,
                                    color: Color(0xFFA090C4),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const Divider(color: Color(0xFFE4D9FF), height: 1),
                      const SizedBox(height: 16),

                      // نص الرسالة مع إتاحة قراءته بحجم خط مريح وممتاز
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          msg.body,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 14,
                            color: Color(0xFF1E1048),
                            height: 1.7,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // زر إغلاق النافذة
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: msg.accent1,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            'تم ',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 🟢 قمنا بتغليف الكارت الأصلي بـ GestureDetector لجعله قابلاً للضغط
    return GestureDetector(
      onTap: () => _showNoteDetail(context),
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 10), //[cite: 11]
        decoration: BoxDecoration(
          color: Colors.white, //[cite: 11]
          borderRadius: BorderRadius.circular(20), //[cite: 11]
          border: Border.all(
            color: msg.unread
                ? const Color(0xFF9B5DE5).withValues(alpha: 0.35)
                : const Color(0xFFE4D9FF), //[cite: 11]
            width: 1.5, //[cite: 11]
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A7C3AED),
              blurRadius: 14,
              offset: Offset(0, 3),
            ),
          ], //[cite: 11]
        ),
        child: Column(
          children: [
            Container(
              height: 3, //[cite: 11]
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [msg.accent1, msg.accent2],
                ), //[cite: 11]
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ), //[cite: 11]
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 10), //[cite: 11]
              child: Row(
                textDirection: TextDirection.rtl, //[cite: 11]
                children: [
                  Container(
                    width: 42,
                    height: 42, //[cite: 11]
                    decoration: BoxDecoration(
                      color: msg.avatarBg,
                      borderRadius: BorderRadius.circular(13),
                    ), //[cite: 11]
                    child: Center(
                      child: Text(
                        msg.avatar,
                        style: const TextStyle(fontSize: 20),
                      ),
                    ), //[cite: 11]
                  ),
                  const SizedBox(width: 12), //[cite: 11]
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end, //[cite: 11]
                      children: [
                        Text(
                          msg.teacher,
                          textDirection: TextDirection.rtl, //[cite: 11]
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF6E0CAA),
                          ),
                        ), //[cite: 11]
                        const SizedBox(height: 2), //[cite: 11]
                        Text(
                          msg.subject,
                          textDirection: TextDirection.rtl, //[cite: 11]
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFFA090C4),
                          ),
                        ), //[cite: 11]
                      ],
                    ),
                  ),
                  if (msg.unread) //[cite: 11]
                    Container(
                      width: 9,
                      height: 9, //[cite: 11]
                      decoration: BoxDecoration(
                        color: const Color(0xFF9B5DE5), //[cite: 11]
                        shape: BoxShape.circle, //[cite: 11]
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF9B5DE5).withValues(alpha: 0.3),
                            blurRadius: 6,
                            spreadRadius: 2,
                          ),
                        ], //[cite: 11]
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10), //[cite: 11]
              child: Text(
                msg.body,
                maxLines:
                    2, // 🟢 تم حصر العرض هنا بسطرين ليتحمس المستخدم للضغط وقراءة كامل الملاحظة
                overflow: TextOverflow
                    .ellipsis, // إكمال النص بـ نقاط (...) للتنظيم البصري
                textDirection: TextDirection.rtl, //[cite: 11]
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFFA090C4),
                  height: 1.65,
                ),
              ), //[cite: 11]
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14), //[cite: 11]
              child: Align(
                alignment: Alignment.centerLeft, //[cite: 11]
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ), //[cite: 11]
                  decoration: BoxDecoration(
                    color: msg.unread
                        ? const Color(0xFFF4EEFF)
                        : const Color(0xFFE6FFF4), //[cite: 11]
                    borderRadius: BorderRadius.circular(20), //[cite: 11]
                  ),
                  child: Text(
                    msg.unread
                        ? 'اضغط للقراءة'
                        : 'مقروءة ✓', // تغيير النص بشكل جذاب
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700, //[cite: 11]
                      color: msg.unread
                          ? const Color(0xFF7C4FE0)
                          : const Color(0xFF00B86B), //[cite: 11]
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
