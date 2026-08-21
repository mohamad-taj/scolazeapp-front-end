// 1. مودل الشعب الدراسية
class StudentSectionModel {
  final int assignmentId;
  final int sectionId;
  final String sectionName;
  final String subject;
  final int studentsCount;

  StudentSectionModel({
    required this.assignmentId,
    required this.sectionId,
    required this.sectionName,
    required this.subject,
    this.studentsCount = 0,
  });

  factory StudentSectionModel.fromJson(Map<String, dynamic> json) {
    return StudentSectionModel(
      assignmentId: json['assignment_id'] ?? 0,
      sectionId: json['section_id'] ?? 0,
      sectionName: json['section_name'] ?? '',
      subject: json['subject'] ?? '',
      studentsCount: json['students_count'] ?? 0,
    );
  }
}

// 2. مودل الطالب
class RealStudentModel {
  final int studentId;
  final String name;
  final String? photo;
  final double average;

  RealStudentModel({
    required this.studentId,
    required this.name,
    this.photo,
    required this.average,
  });

  factory RealStudentModel.fromJson(Map<String, dynamic> json) {
    return RealStudentModel(
      studentId: json['student_id'] ?? 0,
      name: json['name'] ?? '',
      photo: json['photo'],
      // تحويل الرقم إلى double لتفادي أخطاء الـ JSON إذا كان الرقم صحيحاً
      average: (json['average'] ?? 0).toDouble(),
    );
  }
}

// 3. مودل الرسائل المرسلة للأهل
class SentMessageModel {
  final int messageId;
  final String head;
  final String content;
  final DateTime sentAt;

  SentMessageModel({
    required this.messageId,
    required this.head,
    required this.content,
    required this.sentAt,
  });

  factory SentMessageModel.fromJson(Map<String, dynamic> json) {
    return SentMessageModel(
      messageId: json['message_id'] ?? 0,
      head: json['head'] ?? 'رسالة',
      content: json['content'] ?? '',
      // تحويل النص القادم من السيرفر إلى توقيت حقيقي
      sentAt: json['sent_at'] != null
          ? DateTime.parse(json['sent_at'])
          : DateTime.now(),
    );
  }
}
