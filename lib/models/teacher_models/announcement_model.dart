class AnnouncementModel {
  final int id;
  final String title;
  final String content;
  final String targetRole;
  final String type;
  final String? createdAt;
  final bool isMine;
  final String postedBy;
  final String? image; // <-- أضفنا متغير الصورة هنا

  AnnouncementModel({
    required this.id,
    required this.title,
    required this.content,
    required this.targetRole,
    required this.type,
    this.createdAt,
    required this.isMine,
    required this.postedBy,
    this.image, // <-- أضفناه هنا
  });

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) {
    return AnnouncementModel(
      id: json['ad_id'] ?? 0,
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      targetRole: json['target_role'] ?? 'all',
      type: json['type'] ?? 'normal',
      createdAt: json['created_at'],
      isMine: json['is_mine'] ?? false,
      postedBy: json['posted_by'] ?? 'الإدارة',
      image: json['image'], // <-- جلبنا الصورة من السيرفر
    );
  }

  String get uiType {
    switch (type.toLowerCase()) {
      case 'activity':
        return 'فعاليات';
      case 'rule_policy':
        return 'إداري';
      case 'important':
        return 'عاجل';
      case 'normal':
        return 'أكاديمي';
      default:
        return 'أكاديمي';
    }
  }

  String get displayDate {
    return createdAt ?? '';
  }
}


/*
flutter clean
git add .
git commit -m "Update teacher section and dark mode"
git push origin main
 */