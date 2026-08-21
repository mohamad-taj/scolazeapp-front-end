import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../controllers/teacher_controllers/announcement_controller.dart';
import '../../../models/teacher_models/announcement_model.dart';

class TeacherAnnouncementsScreen extends StatefulWidget {
  const TeacherAnnouncementsScreen({super.key});

  @override
  State<TeacherAnnouncementsScreen> createState() =>
      _TeacherAnnouncementsScreenState();
}

class _TeacherAnnouncementsScreenState extends State<TeacherAnnouncementsScreen> {
  final ImagePicker _picker = ImagePicker();
  final AnnouncementController _controller = Get.put(AnnouncementController());

  final String _imageBaseUrl = 'http://127.0.0.1:8000/storage/';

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

  String _translateTypeToBackend(String uiType) {
    switch (uiType) {
      case 'عاجل': return 'important';
      case 'فعاليات': return 'activity';
      case 'إداري': return 'rule_policy';
      case 'أكاديمي': return 'normal';
      default: return 'normal';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor, 
        appBar: _buildAppBar(context),
        body: Obx(() {
          if (_controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF5A28A8)));
          }

          if (_controller.errorMessage.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.redAccent, size: 50),
                  const SizedBox(height: 10),
                  Text(
                    _controller.errorMessage.value,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () => _controller.fetchAnnouncements(),
                    child: const Text('إعادة المحاولة', style: TextStyle(color: Color(0xFF5A28A8))),
                  )
                ],
              ),
            );
          }

          if (_controller.announcementsList.isEmpty) {
            return Center(
              child: Text(
                'لا توجد إعلانات حالياً',
                style: TextStyle(
                  color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81),
                  fontSize: 16,
                ),
              ),
            );
          }

          return RefreshIndicator(
            color: const Color(0xFF5A28A8),
            onRefresh: () => _controller.fetchAnnouncements(),
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 80),
              itemCount: _controller.announcementsList.length,
              itemBuilder: (context, index) {
                final item = _controller.announcementsList[index];
                return InkWell(
                  onTap: () => _showAnnouncementDetails(item),
                  borderRadius: BorderRadius.circular(20),
                  child: _buildAnnouncementCard(item),
                );
              },
            ),
          );
        }),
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
      title: const Text('إعلانات الأستاذ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildAnnouncementCard(AnnouncementModel item) {
    final style = _tagStyles[item.uiType] ?? {'bg': Colors.grey.shade200, 'text': Colors.black};

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.isDarkMode ? Colors.white12 : const Color(0xFFE8DFFF), width: 1.2),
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
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(color: style['bg'], borderRadius: BorderRadius.circular(12)),
                      child: Text(
                        item.uiType == 'عاجل' ? '🚨 ${item.uiType} جداً' : '💼 ${item.uiType}',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: style['text']),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      item.displayDate,
                      style: TextStyle(fontSize: 11, color: context.isDarkMode ? Colors.white54 : const Color(0xFF9B8FC0), fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                if (item.isMine)
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit_outlined, color: context.isDarkMode ? const Color(0xFFC084FC) : const Color(0xFF5A28A8), size: 18),
                        onPressed: () => _showAnnouncementDialog(item: item),
                        constraints: const BoxConstraints(),
                        padding: EdgeInsets.zero,
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        icon: Icon(Icons.delete_outline_rounded, color: context.isDarkMode ? const Color(0xFFFDA4AF) : const Color(0xFFE11D48), size: 18),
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
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: context.isDarkMode ? Colors.white : const Color(0xFF2D1660), height: 1.3),
            ),
            const SizedBox(height: 8),
            Text(
              item.content,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81), height: 1.5),
            ),
            const SizedBox(height: 8),
            Text(
              'بواسطة: ${item.postedBy}',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: context.isDarkMode ? Colors.white38 : Colors.black45),
            ),
            if (item.image != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  '$_imageBaseUrl${item.image}',
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 160,
                    width: double.infinity,
                    color: context.isDarkMode ? Colors.white10 : Colors.grey.shade200,
                    child: const Icon(Icons.image_not_supported_rounded, color: Colors.grey, size: 40),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showAnnouncementDetails(AnnouncementModel item) {
    final style = _tagStyles[item.uiType] ?? {'bg': Colors.grey.shade200, 'text': Colors.black};

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.theme.cardColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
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
                  Center(child: Container(width: 50, height: 5, decoration: BoxDecoration(color: context.isDarkMode ? Colors.white24 : Colors.grey.shade300, borderRadius: BorderRadius.circular(10)))),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: style['bg'], borderRadius: BorderRadius.circular(12)),
                        child: Text(item.uiType, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: style['text'])),
                      ),
                      Text(item.displayDate, style: TextStyle(fontSize: 12, color: context.isDarkMode ? Colors.white54 : const Color(0xFF9B8FC0))),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(item.title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: context.isDarkMode ? Colors.white : const Color(0xFF2D1660))),
                  const SizedBox(height: 16),
                  Text(item.content, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81), height: 1.6)),
                  
                  if (item.image != null) ...[
                    const SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        '$_imageBaseUrl${item.image}',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported_rounded, color: Colors.grey, size: 50),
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

  void _showAnnouncementDialog({AnnouncementModel? item}) {
    final bool isEdit = item != null;
    final TextEditingController titleController = TextEditingController(text: isEdit ? item.title : '');
    final TextEditingController contentController = TextEditingController(text: isEdit ? item.content : '');
    String selectedType = isEdit ? item.uiType : 'عاجل';
    String? pickedImagePath; // يحفظ مسار الصورة الجديدة فقط إذا تم اختيارها من الجهاز

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.theme.cardColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                top: 24, left: 20, right: 20,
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
                          Text(isEdit ? 'تعديل الإعلان' : 'إضافة إعلان جديد', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: context.isDarkMode ? Colors.white : const Color(0xFF2D1660))),
                          IconButton(icon: Icon(Icons.close_rounded, color: context.isDarkMode ? Colors.white70 : Colors.black), onPressed: () => Navigator.pop(context)),
                        ],
                      ),
                      Divider(color: context.isDarkMode ? Colors.white24 : const Color(0xFFE8DFFF)),
                      const SizedBox(height: 16),
                      Text('نوع الإعلان', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81))),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        initialValue: selectedType,
                        dropdownColor: context.theme.cardColor,
                        items: _tagStyles.keys.map((String type) {
                          return DropdownMenuItem<String>(value: type, child: Text(type, style: TextStyle(color: context.isDarkMode ? Colors.white : Colors.black)));
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) setModalState(() => selectedType = value);
                        },
                        decoration: InputDecoration(
                          filled: true, fillColor: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text('عنوان الإعلان', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81))),
                      const SizedBox(height: 8),
                      TextField(
                        controller: titleController,
                        style: TextStyle(color: context.isDarkMode ? Colors.white : Colors.black),
                        decoration: InputDecoration(
                          hintText: 'أدخل عنواناً واضحاً...',
                          hintStyle: TextStyle(color: context.isDarkMode ? Colors.white38 : Colors.grey),
                          filled: true, fillColor: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text('مضمون الإعلان', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81))),
                      const SizedBox(height: 8),
                      TextField(
                        controller: contentController,
                        maxLines: 4,
                        style: TextStyle(color: context.isDarkMode ? Colors.white : Colors.black),
                        decoration: InputDecoration(
                          hintText: 'اكتب تفاصيل الإعلان هنا...',
                          hintStyle: TextStyle(color: context.isDarkMode ? Colors.white38 : Colors.grey),
                          filled: true, fillColor: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // زر اختيار الصورة
                      InkWell(
                        onTap: () async {
                          final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
                          if (image != null) setModalState(() => pickedImagePath = image.path);
                        },
                        child: Container(
                          width: double.infinity, padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: pickedImagePath != null ? const Color(0xFFECFDF5) : (context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF)),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: pickedImagePath != null ? const Color(0xFF059669) : Colors.transparent, width: 1),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(pickedImagePath != null ? Icons.check_circle_rounded : Icons.image_rounded, color: pickedImagePath != null ? const Color(0xFF059669) : (context.isDarkMode ? const Color(0xFFC084FC) : const Color(0xFF5A28A8))),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  pickedImagePath != null ? 'تم اختيار الصورة بنجاح' : (isEdit && item.image != null ? 'تغيير الصورة الحالية' : 'رفع صورة من الجهاز'), 
                                  style: TextStyle(fontWeight: FontWeight.w700, color: pickedImagePath != null ? const Color(0xFF059669) : (context.isDarkMode ? const Color(0xFFC084FC) : const Color(0xFF5A28A8))), 
                                  overflow: TextOverflow.ellipsis
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      // عرض معاينة للصورة الجديدة إذا تم اختيارها
                      if (pickedImagePath != null) ...[
                        const SizedBox(height: 8),
                        Center(
                          child: Stack(
                            children: [
                              Container(height: 100, width: 100, decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), image: DecorationImage(image: FileImage(File(pickedImagePath!)), fit: BoxFit.cover))),
                              Positioned(top: 4, right: 4, child: InkWell(onTap: () => setModalState(() => pickedImagePath = null), child: Container(padding: const EdgeInsets.all(2), decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle), child: const Icon(Icons.close, color: Colors.white, size: 16)))),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),

                      Obx(() => SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _controller.isUploading.value ? null : () async {
                            if (titleController.text.trim().isEmpty || contentController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('يرجى ملء جميع الحقول')));
                              return;
                            }

                            String backendType = _translateTypeToBackend(selectedType);

                            if (isEdit) {
                              // إرسال طلب التعديل
                              await _controller.updateAnnouncement(
                                id: item.id,
                                title: titleController.text,
                                content: contentController.text,
                                type: backendType,
                                imagePath: pickedImagePath, // نمرر الصورة فقط إذا اختار واحدة جديدة
                              );
                            } else {
                              // إرسال طلب الإضافة
                              await _controller.addAnnouncement(
                                title: titleController.text,
                                content: contentController.text,
                                type: backendType,
                                imagePath: pickedImagePath,
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5A28A8),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: _controller.isUploading.value
                              ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                              : Text(isEdit ? 'حفظ التعديلات' : 'رفع الإعلان الآن', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                        ),
                      )),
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

  // دالة الحذف مع نافذة تأكيد احترافية
  void _deleteAnnouncement(int id) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: context.theme.cardColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
          actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: context.isDarkMode ? const Color(0xFF4C0519) : const Color(0xFFFFF1F2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.delete_outline_rounded, 
                  color: context.isDarkMode ? const Color(0xFFFDA4AF) : const Color(0xFFE11D48), 
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'تأكيد الحذف',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: context.isDarkMode ? Colors.white : const Color(0xFF2D1660),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'هل أنت متأكد أنك تريد حذف هذا الإعلان؟ لا يمكن التراجع عن هذا الإجراء.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81),
                  height: 1.5,
                ),
              ),
            ],
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('إلغاء', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      Navigator.pop(ctx); // نغلق نافذة التأكيد أولاً
                      await _controller.deleteAnnouncement(id); // ننفذ أمر الحذف
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE11D48),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('حذف الإعلان', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//