  class TeacherProfileModel {
  final int teacherId;
  final String name;
  final String? phone;
  final String? email;
  final String? photo;
  final String salaryType;
  final String ratePerLesson;
  final String subject;
  final int sectionsCount;

  TeacherProfileModel({
    required this.teacherId,
    required this.name,
    this.phone,
    this.email,
    this.photo,
    required this.salaryType,
    required this.ratePerLesson,
    required this.subject,
    required this.sectionsCount,
  });

  factory TeacherProfileModel.fromJson(Map<String, dynamic> json) {
    // نحن نأخذ البيانات من داخل كائن "profile" القادم من السيرفر
    return TeacherProfileModel(
      teacherId: json['teacher_id'] ?? 0,
      name: json['name'] ?? 'بدون اسم',
      phone: json['phone'],
      email: json['email'],
      photo: json['photo'],
      salaryType: json['salary_type'] ?? '',
      ratePerLesson: json['rate_per_lesson'] ?? '0.00',
      subject: json['subject'] ?? 'غير محدد',
      sectionsCount: json['sections_count'] ?? 0,
    );
  }
}