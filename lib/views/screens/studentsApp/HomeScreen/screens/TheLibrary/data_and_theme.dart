import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ═══════════════════════════════════════════════════════════════════════════
// data_and_theme.dart
// يحتوي: نظام التصميم (ألوان/خطوط/ظلال) + كل الموديلات + بيانات المواد
// استورده في أي ملف واجهة: import 'data_and_theme.dart';
// ═══════════════════════════════════════════════════════════════════════════

// ─────────────────────────────────────────────────────────────────────────
// القسم 1: نظام التصميم (Theme)
// ─────────────────────────────────────────────────────────────────────────

class AppColors {
  AppColors._();

  // خلفيات
  static const Color bg = Color(0xFFF8F7FC);
  static const Color surface = Colors.white;
  static const Color surfaceAlt = Color(0xFFFBFAFF);

  // نصوص
  static const Color ink = Color(0xFF1D1233);
  static const Color inkSoft = Color(0xFF4A4260);
  static const Color subtext = Color(0xFF9691A8);
  static const Color placeholder = Color(0xFFB5B0C4);

  // العلامة التجارية (اللون البنفسجي الأساسي)
  static const Color brand = Color(0xFF7C3AED);
  static const Color brandLight = Color(0xFFF4EFFD);
  static const Gradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF8B5CF6),
      Color(0xFF6D28D9),
    ],
  );

  // حدود وظلال
  static const Color border = Color(0xFFEBE9F5);

  // حالات
  static const Color danger = Color(0xFFEF4444);
  static const Color dangerBg = Color(0xFFFEF2F2);
}

class AppRadius {
  AppRadius._();
  static const double xs = 8.0;
  static const double sm = 12.0;
  static const double md = 16.0;
  static const double lg = 22.0;
  static const double xl = 28.0;
  static const double pill = 999.0;
}

class AppSpace {
  AppSpace._();
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;
}

class AppShadow {
  AppShadow._();

  static List<BoxShadow> get soft => [
        BoxShadow(
          color: const Color(0xFF5A3EA5).withValues(alpha: 0.04),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ];

  static List<BoxShadow> colored(Color color, {double alpha = 0.12}) => [
        BoxShadow(
          color: color.withValues(alpha: alpha),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ];
}

class AppText {
  AppText._();

  static TextStyle get h1 => GoogleFonts.tajawal(
        fontSize: 17,
        fontWeight: FontWeight.w800,
        color: AppColors.ink,
      );

  static TextStyle get h2 => GoogleFonts.tajawal(
        fontSize: 14.5,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      );

  static TextStyle get body => GoogleFonts.tajawal(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.inkSoft,
        height: 1.4,
      );

  static TextStyle get caption => GoogleFonts.tajawal(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: AppColors.subtext,
      );
}

ThemeData buildAppTheme() {
  final base = ThemeData.light();
  return base.copyWith(
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: const ColorScheme.light(
      primary: AppColors.brand,
      surface: AppColors.surface,
    ),
    textTheme: GoogleFonts.tajawalTextTheme(base.textTheme),
  );
}

// ─────────────────────────────────────────────────────────────────────────
// القسم 2: هياكل البيانات (Models)
// ─────────────────────────────────────────────────────────────────────────

class Subject {
  final String id;
  final String name;
  final String shortDesc;
  final IconData icon;
  final Color color;
  final Color bgColor;

  // إحصائيات سريعة للبطاقة
  final int filesCount;
  final int videosCount;
  final int booksCount;

  const Subject({
    required this.id,
    required this.name,
    required this.shortDesc,
    required this.icon,
    required this.color,
    required this.bgColor,
    this.filesCount = 0,
    this.videosCount = 0,
    this.booksCount = 0,
  });

  int get totalItems => filesCount + videosCount + booksCount;
}

enum FileKind { pdf, word, drive }

class SubjectFile {
  final String id;
  final String title;
  final String url;
  final String sizeLabel;
  final String date;
  final FileKind kind;

  const SubjectFile({
    required this.id,
    required this.title,
    required this.url,
    required this.sizeLabel,
    required this.date,
    required this.kind,
  });

  IconData get icon {
    switch (kind) {
      case FileKind.pdf:
        return Icons.picture_as_pdf_rounded;
      case FileKind.word:
        return Icons.description_rounded;
      case FileKind.drive:
        return Icons.cloud_queue_rounded;
    }
  }

  String get kindLabel {
    switch (kind) {
      case FileKind.pdf:
        return 'ملف PDF';
      case FileKind.word:
        return 'مستند Word';
      case FileKind.drive:
        return 'رابط Drive';
    }
  }

  Color get kindColor {
    switch (kind) {
      case FileKind.pdf:
        return const Color(0xFFDC2626);
      case FileKind.word:
        return const Color(0xFF2563EB);
      case FileKind.drive:
        return const Color(0xFF16A34A);
    }
  }
}

class SubjectVideo {
  final String id;
  final String title;
  final String instructor;
  final String duration;
  final String thumbnailUrl;
  final String videoUrl;

  const SubjectVideo({
    required this.id,
    required this.title,
    required this.instructor,
    required this.duration,
    required this.thumbnailUrl,
    required this.videoUrl,
  });
}

class SubjectBook {
  final String id;
  final String title;
  final String author;
  final String pagesLabel;
  final String pdfUrl;

  const SubjectBook({
    required this.id,
    required this.title,
    required this.author,
    required this.pagesLabel,
    required this.pdfUrl,
  });
}

// ─────────────────────────────────────────────────────────────────────────
// القسم 3: البيانات التجريبية (Static Mock Data)
// ─────────────────────────────────────────────────────────────────────────

const List<Subject> kAllSubjects = [
  Subject(
    id: 'math',
    name: 'الرياضيات',
    shortDesc: 'الجبر والهندسة والتحليل الرقمي',
    icon: Icons.calculate_rounded,
    color: Color(0xFF6366F1), // Indigo
    bgColor: Color(0xFFEEF2FF),
    filesCount: 12,
    videosCount: 8,
    booksCount: 2,
  ),
  Subject(
    id: 'physics',
    name: 'الفيزياء والكيمياء',
    shortDesc: 'الميكانيك، الكهرباء، والتفاعلات الكيميائية',
    icon: Icons.science_rounded,
    color: Color(0xFF0EA5E9), // Sky Blue
    bgColor: Color(0xFFF0F9FF),
    filesCount: 9,
    videosCount: 14,
    booksCount: 3,
  ),
  Subject(
    id: 'life-sciences',
    name: 'علوم الحياة والأرض',
    shortDesc: 'علم الأحياء، الجيولوجيا، والبيئة',
    icon: Icons.forest_rounded,
    color: Color(0xFF10B981), // Emerald Green
    bgColor: Color(0xFFECFDF5),
    filesCount: 6,
    videosCount: 5,
    booksCount: 1,
  ),
  Subject(
    id: 'arabic',
    name: 'اللغة العربية',
    shortDesc: 'النصوص، التعبير، وقواعد اللغة',
    icon: Icons.translate_rounded,
    color: Color(0xFFF59E0B), // Amber
    bgColor: Color(0xFFFFFBEB),
    filesCount: 4,
    videosCount: 3,
    booksCount: 1,
  ),
  Subject(
    id: 'french',
    name: 'اللغة الفرنسية',
    shortDesc: 'La langue française et littérature',
    icon: Icons.language_rounded,
    color: Color(0xFFEC4899), // Pink
    bgColor: Color(0xFFFDF2F8),
    filesCount: 8,
    videosCount: 6,
    booksCount: 2,
  ),
];

List<SubjectFile> sampleFiles(String subjectId) => [
      SubjectFile(
        id: '$subjectId-f1',
        title: 'ملخص الدرس الأول الشامل للوحدة الأولى',
        url: 'https://pdfobject.com/pdf/sample.pdf', 
        sizeLabel: '1.4 MB', // 🟢 تعديل هنا
        date: 'أمس',
        kind: FileKind.pdf,
      ),
      SubjectFile(
        id: '$subjectId-f2',
        title: 'سلسلة تمارين وتطبيقات عملية غير محلولة',
        url: 'https://pdfobject.com/pdf/sample.pdf',
        sizeLabel: '840 KB', // 🟢 تعديل هنا
        date: 'منذ يومين',
        kind: FileKind.pdf,
      ),
      SubjectFile(
        id: '$subjectId-f3',
        title: 'حلول السلسلة الأولى الرسمية بالتفصيل الممِّل',
        url: 'https://pdfobject.com/pdf/sample.pdf',
        sizeLabel: '2.1 MB', // 🟢 تعديل هنا
        date: '30 يوليو',
        kind: FileKind.pdf,
      ),
      SubjectFile(
        id: '$subjectId-f4',
        title: 'نماذج فروض محروسة للفترة الأولى',
        url: 'https://docs.google.com/document/d/1t_zY6_mY9S6p6lB9n_Iq-Qp6xS6S-u7F/edit',
        sizeLabel: 'متوفر للتحميل', // 🟢 تعديل هنا
        date: '15 يوليو',
        kind: FileKind.word,
      ),
    ];

List<SubjectVideo> sampleVideos(String subjectId) => [
      SubjectVideo(
        id: '$subjectId-v1',
        title: 'شرح مفصل ومبسط للمفهوم الأساسي الأول',
        instructor: 'الأستاذ أحمد فؤاد',
        duration: '14:35',
        thumbnailUrl: 'https://picsum.photos/seed/$subjectId-v1/400/225',
        videoUrl: 'https://www.youtube.com/watch?v=dQw4w9WgXcQ',
      ),
      SubjectVideo(
        id: '$subjectId-v2',
        title: 'حل تمارين تطبيقية نموذجية على السبورة',
        instructor: 'الأستاذة سارة بنعلي',
        duration: '9:47',
        thumbnailUrl: 'https://picsum.photos/seed/$subjectId-v2/400/225',
        videoUrl: 'https://www.youtube.com/watch?v=dQw4w9WgXcQ',
      ),
      SubjectVideo(
        id: '$subjectId-v3',
        title: 'مراجعة سريعة وموجزة ليلة الامتحان',
        instructor: 'الأستاذ يوسف العلوي',
        duration: '21:05',
        thumbnailUrl: 'https://picsum.photos/seed/$subjectId-v3/400/225',
        videoUrl: 'https://www.youtube.com/watch?v=dQw4w9WgXcQ',
      ),
    ];

List<SubjectBook> sampleBooks(String subjectId, String subjectName) => [
      SubjectBook(
        id: '$subjectId-b1',
        title: 'كتاب $subjectName - المنهاج الرسمي المعتمد',
        author: 'وزارة التربية الوطنية والتكوين المهني',
        pagesLabel: '214 صفحة',
        pdfUrl: 'https://pdfobject.com/pdf/sample.pdf',
      ),
      SubjectBook(
        id: '$subjectId-b2',
        title: 'دليل الأستاذ والحلول النموذجية للأنشطة',
        author: 'مجموعة من الأساتذة المفتشين بالوزارة',
        pagesLabel: '148 صفحة',
        pdfUrl: 'https://pdfobject.com/pdf/sample.pdf',
      ),
    ];