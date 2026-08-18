import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class TeacherAnnouncementsScreen extends StatefulWidget {
  const TeacherAnnouncementsScreen({super.key});

  @override
  State<TeacherAnnouncementsScreen> createState() =>
      _TeacherAnnouncementsScreenState();
}

class _TeacherAnnouncementsScreenState
    extends State<TeacherAnnouncementsScreen> {
  final ImagePicker _picker = ImagePicker();

  // قائمة الإعلانات الديناميكية الخاصة بالأستاذ
  final List<_AnnouncementItem> _announcements = [
    _AnnouncementItem(
      id: '1',
      title: 'تأجيل موعد الاختبار القصير',
      content:
          'أعزائي طلاب الصف الأول (أ)، تم تأجيل الاختبار القصير لمادة الرياضيات ليصبح يوم الثلاثاء القادم بدلاً من الأحد لإتاحة فرصة أكبر للمراجعة.',
      date: 'اليوم · 10:30 ص',
      type: 'عاجل',
    ),
    _AnnouncementItem(
      id: '2',
      title: 'رفع ملخص وحدة الهندسة وحل التمارين',
      content:
          'تم رفع ملف PDF يحتوي على ملخص شامل لكافة قوانين وحدة الهندسة مع حلول الأنشطة والمسائل الإثرائية على المنصة، يرجى الاطلاع عليه.',
      date: 'أمس · 04:15 م',
      type: 'أكاديمي',
    ),
  ];

  // الأنواع المتاحة للإعلانات مع إعدادات الألوان الخاصة بكل نوع (تدعم الوضع الداكن)
  Map<String, Map<String, Color>> get _tagStyles => {
    'عاجل': {
      'bg': context.isDarkMode ? const Color(0xFF4C0519) : const Color(0xFFFFF1F2),
      'text': context.isDarkMode ? const Color(0xFFFDA4AF) : const Color(0xFFE11D48),
    },
    'فعاليات': {
      'bg': context.isDarkMode ? const Color(0xFF1E3A8A) : const Color(0xFFEFF6FF),
      'text': context.isDarkMode ? const Color(0xFF93C5FD) : const Color(0xFF2563EB),
    },
    'إداري': {
      'bg': context.isDarkMode ? const Color(0xFF78350F) : const Color(0xFFFEF3C7),
      'text': context.isDarkMode ? const Color(0xFFFCD34D) : const Color(0xFFD97706),
    },
    'أكاديمي': {
      'bg': context.isDarkMode ? const Color(0xFF064E3B) : const Color(0xFFECFDF5),
      'text': context.isDarkMode ? const Color(0xFF6EE7B7) : const Color(0xFF059669),
    },
  };

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor, // ديناميكي حسب الثيم
        appBar: _buildAppBar(context),
        body: _announcements.isEmpty
            ? Center(
                child: Text(
                  'لا توجد إعلانات حالياً',
                  style: TextStyle(
                    color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81),
                    fontSize: 16,
                  ),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 80),
                itemCount: _announcements.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () =>
                        _showAnnouncementDetails(_announcements[index]),
                    borderRadius: BorderRadius.circular(20),
                    child: _buildAnnouncementCard(_announcements[index]),
                  );
                },
              ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showAnnouncementDialog(),
          backgroundColor: const Color(0xFF5A28A8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
        ),
      ),
    );
  }

  // بناء الـ AppBar
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
          ),
        ),
      ),
      title: const Text(
        'إعلانات الأستاذ',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
          color: Colors.white,
          size: 20,
        ),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  // بناء كرت الإعلان
  Widget _buildAnnouncementCard(_AnnouncementItem item) {
    final style = _tagStyles[item.type] ??
        {'bg': Colors.grey.shade200, 'text': Colors.black};

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: context.theme.cardColor, // ديناميكي حسب الثيم
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.isDarkMode ? Colors.white12 : const Color(0xFFE8DFFF),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7040BE).withValues(alpha: context.isDarkMode ? 0.15 : 0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: style['bg'],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        item.type == 'عاجل'
                            ? '🚨 ${item.type} جداً'
                            : item.type == 'أكاديمي'
                            ? '📚 ${item.type}'
                            : item.type == 'فعاليات'
                            ? '🏆 ${item.type}'
                            : '💼 ${item.type}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: style['text'],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      item.date,
                      style: TextStyle(
                        fontSize: 11,
                        color: context.isDarkMode ? Colors.white54 : const Color(0xFF9B8FC0),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.edit_outlined,
                        color: context.isDarkMode ? const Color(0xFFC084FC) : const Color(0xFF5A28A8),
                        size: 18,
                      ),
                      onPressed: () => _showAnnouncementDialog(item: item),
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        color: context.isDarkMode ? const Color(0xFFFDA4AF) : const Color(0xFFE11D48),
                        size: 18,
                      ),
                      onPressed: () => _deleteAnnouncement(item.id),
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              item.title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: context.isDarkMode ? Colors.white : const Color(0xFF2D1660),
                height: 1.3,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.content,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81),
                height: 1.5,
              ),
            ),
            if (item.imagePath != null) ...[
              const SizedBox(height: 12),
              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: FileImage(File(item.imagePath!)),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // نافذة تفاصيل الإعلان المنشور عند الضغط عليه
  void _showAnnouncementDetails(_AnnouncementItem item) {
    final style = _tagStyles[item.type] ??
        {'bg': Colors.grey.shade200, 'text': Colors.black};

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.theme.cardColor, // ديناميكي
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.all(24),
                children: [
                  Center(
                    child: Container(
                      width: 50,
                      height: 5,
                      decoration: BoxDecoration(
                        color: context.isDarkMode ? Colors.white24 : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: style['bg'],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          item.type,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: style['text'],
                          ),
                        ),
                      ),
                      Text(
                        item.date,
                        style: TextStyle(
                          fontSize: 12,
                          color: context.isDarkMode ? Colors.white54 : const Color(0xFF9B8FC0),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: context.isDarkMode ? Colors.white : const Color(0xFF2D1660),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    item.content,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81),
                      height: 1.6,
                    ),
                  ),
                  if (item.imagePath != null) ...[
                    const SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.file(
                        File(item.imagePath!),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  // عرض نافذة إضافة أو تعديل الإعلان
  void _showAnnouncementDialog({_AnnouncementItem? item}) {
    final bool isEdit = item != null;
    final TextEditingController titleController = TextEditingController(
      text: isEdit ? item.title : '',
    );
    final TextEditingController contentController = TextEditingController(
      text: isEdit ? item.content : '',
    );
    String selectedType = isEdit ? item.type : 'عاجل';
    String? pickedImagePath = isEdit ? item.imagePath : null;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.theme.cardColor, // ديناميكي
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                top: 24,
                left: 20,
                right: 20,
              ),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isEdit ? 'تعديل الإعلان' : 'إضافة إعلان جديد',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: context.isDarkMode ? Colors.white : const Color(0xFF2D1660),
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.close_rounded,
                              color: context.isDarkMode ? Colors.white70 : Colors.black,
                            ),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                      Divider(
                        color: context.isDarkMode ? Colors.white24 : const Color(0xFFE8DFFF),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'نوع الإعلان',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81),
                        ),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        initialValue: selectedType,
                        dropdownColor: context.theme.cardColor,
                        items: _tagStyles.keys.map((String type) {
                          return DropdownMenuItem<String>(
                            value: type,
                            child: Text(
                              type,
                              style: TextStyle(
                                color: context.isDarkMode ? Colors.white : Colors.black,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setModalState(() => selectedType = value);
                          }
                        },
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'عنوان الإعلان',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: titleController,
                        style: TextStyle(
                          color: context.isDarkMode ? Colors.white : Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: 'أدخل عنواناً واضحاً...',
                          hintStyle: TextStyle(
                            color: context.isDarkMode ? Colors.white38 : Colors.grey,
                          ),
                          filled: true,
                          fillColor: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'مضمون الإعلان',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: contentController,
                        maxLines: 4,
                        style: TextStyle(
                          color: context.isDarkMode ? Colors.white : Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: 'اكتب تفاصيل الإعلان هنا...',
                          hintStyle: TextStyle(
                            color: context.isDarkMode ? Colors.white38 : Colors.grey,
                          ),
                          filled: true,
                          fillColor: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // نظام رفع الصور الفعلي من خلال الـ Device Storage
                      InkWell(
                        onTap: () async {
                          final XFile? image = await _picker.pickImage(
                            source: ImageSource.gallery,
                          );
                          if (image != null) {
                            setModalState(() => pickedImagePath = image.path);
                          }
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: pickedImagePath != null
                                ? const Color(0xFFECFDF5)
                                : (context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF)),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: pickedImagePath != null
                                  ? const Color(0xFF059669)
                                  : Colors.transparent,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                pickedImagePath != null
                                    ? Icons.check_circle_rounded
                                    : Icons.image_rounded,
                                color: pickedImagePath != null
                                    ? const Color(0xFF059669)
                                    : (context.isDarkMode ? const Color(0xFFC084FC) : const Color(0xFF5A28A8)),
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  pickedImagePath != null
                                      ? 'تم اختيار الصورة بنجاح'
                                      : 'رفع صورة من الجهاز',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: pickedImagePath != null
                                        ? const Color(0xFF059669)
                                        : (context.isDarkMode ? const Color(0xFFC084FC) : const Color(0xFF5A28A8)),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (pickedImagePath != null) ...[
                        const SizedBox(height: 8),
                        Center(
                          child: Stack(
                            children: [
                              Container(
                                height: 100,
                                width: 100,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  image: DecorationImage(
                                    image: FileImage(File(pickedImagePath!)),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 4,
                                right: 4,
                                child: InkWell(
                                  onTap: () => setModalState(
                                    () => pickedImagePath = null,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: const BoxDecoration(
                                      color: Colors.black54,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.close,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            if (titleController.text.trim().isEmpty ||
                                contentController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('يرجى ملء جميع الحقول'),
                                ),
                              );
                              return;
                            }

                            if (isEdit) {
                              _updateAnnouncement(
                                item.id,
                                titleController.text,
                                contentController.text,
                                selectedType,
                                pickedImagePath,
                              );
                            } else {
                              _addAnnouncement(
                                titleController.text,
                                contentController.text,
                                selectedType,
                                pickedImagePath,
                              );
                            }

                            Navigator.pop(context);
                            _showSuccessSnackBar(
                              isEdit ? 'تم التعديل بنجاح' : 'تم الرفع',
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5A28A8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            isEdit ? 'حفظ التعديلات' : 'رفع الإعلان الآن',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  // إضافة إعلان جديد
  void _addAnnouncement(
    String title,
    String content,
    String type,
    String? imagePath,
  ) {
    setState(() {
      _announcements.insert(
        0,
        _AnnouncementItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: title,
          content: content,
          date: 'الآن',
          type: type,
          imagePath: imagePath,
        ),
      );
    });
  }

  // تعديل إعلان موجود
  void _updateAnnouncement(
    String id,
    String title,
    String content,
    String type,
    String? imagePath,
  ) {
    setState(() {
      final index = _announcements.indexWhere((element) => element.id == id);
      if (index != -1) {
        _announcements[index] = _AnnouncementItem(
          id: id,
          title: title,
          content: content,
          date: _announcements[index].date,
          type: type,
          imagePath: imagePath,
        );
      }
    });
  }

  // حذف إعلان
  void _deleteAnnouncement(String id) {
    setState(() {
      _announcements.removeWhere((element) => element.id == id);
    });
    _showSuccessSnackBar('تم الحذف بنجاح');
  }

  // رسالة نجاح مخصصة
  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: const Color(0xFF3A1870),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

// موديل البيانات المحدث لكرت الإعلانات
class _AnnouncementItem {
  final String id;
  final String title;
  final String content;
  final String date;
  final String type;
  final String? imagePath;

  const _AnnouncementItem({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
    required this.type,
    this.imagePath,
  });
}