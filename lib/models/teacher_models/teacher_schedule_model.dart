class TeacherScheduleModel {
  final int periodId;
  final String day;
  final int periodNumber;
  final String startTime;
  final String endTime;
  final String subject;
  final String section;

  TeacherScheduleModel({
    required this.periodId,
    required this.day,
    required this.periodNumber,
    required this.startTime,
    required this.endTime,
    required this.subject,
    required this.section,
  });

  factory TeacherScheduleModel.fromJson(Map<String, dynamic> json) {
    return TeacherScheduleModel(
      periodId: json['period_id'] ?? 0,
      day: json['day'] ?? '',
      periodNumber: json['period_number'] ?? 0,
      startTime: json['start_time'] ?? '',
      endTime: json['end_time'] ?? '',
      subject: json['subject'] ?? '',
      section: json['section'] ?? '',
    );
  }

  // دالة مساعدة لترجمة اليوم إلى العربية لواجهة المستخدم
  String get arabicDay {
    switch (day.toLowerCase()) {
      case 'saturday': return 'السبت';
      case 'sunday': return 'الأحد';
      case 'monday': return 'الاثنين';
      case 'tuesday': return 'الثلاثاء';
      case 'wednesday': return 'الأربعاء';
      case 'thursday': return 'الخميس';
      case 'friday': return 'الجمعة';
      default: return day;
    }
  }

  // دالة مساعدة لتنسيق الوقت (مثلاً تحويل 08:00:00 إلى 08:00)
  String get formattedStartTime {
    if (startTime.length >= 5) {
      return startTime.substring(0, 5); // يأخذ أول 5 محارف (الساعات والدقائق)
    }
    return startTime;
  }
  
  // تحديد ما إذا كانت الحصة صباحية أم مسائية (بشكل تقريبي لواجهة المستخدم)
  String get periodLabel {
    int hour = int.tryParse(startTime.split(':').first) ?? 8;
    return hour < 12 ? 'ص' : 'م';
  }
}