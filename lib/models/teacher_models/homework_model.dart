class HomeworkModel {
  final int id;
  final String title;
  final String description;
  final String dueDate;
  final String priority;
  final String subject;
  final String section;

  HomeworkModel({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    required this.subject,
    required this.section,
  });

  factory HomeworkModel.fromJson(Map<String, dynamic> json) {
    return HomeworkModel(
      id: json['homework_id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      dueDate: json['due_date'] ?? '',
      priority: json['priority'] ?? 'normal',
      subject: json['subject'] ?? '',
      section: json['section'] ?? '',
    );
  }

  // ترجمة الأولوية لواجهة المستخدم
  String get uiPriority {
    switch (priority.toLowerCase()) {
      case 'urgent': return 'عاجلة';
      case 'normal': return 'عادية';
      case 'low': return 'متوسطة';
      default: return 'عادية';
    }
  }

  // تحديد ما إذا كان الواجب مكتملاً (انتهى وقته) بناءً على تاريخ التسليم
  bool get isCompleted {
    if (dueDate.isEmpty) return false;
    try {
      final date = DateTime.parse(dueDate);
      final today = DateTime.now();
      // إذا كان تاريخ التسليم قبل اليوم، نعتبره مكتملاً/منتهياً
      return date.isBefore(DateTime(today.year, today.month, today.day));
    } catch (e) {
      return false;
    }
  }

  // تنسيق التاريخ للعرض (مثال: 2026-08-25 إلى 25/8/2026)
  String get formattedDate {
    if (dueDate.isEmpty) return '';
    try {
      final date = DateTime.parse(dueDate);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dueDate;
    }
  }
}