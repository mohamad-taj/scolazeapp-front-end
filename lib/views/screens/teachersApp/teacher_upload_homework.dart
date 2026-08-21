import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/teacher_controllers/homework_controller.dart';
import '../../../models/teacher_models/homework_model.dart';

class SC {
  static const purple = Color(0xFF7C3AED);
  static const purpleDark = Color(0xFF5B21B6);
  static const purpleMid = Color(0xFF6D28D9);
  static const purpleLight = Color(0xFFA855F7);
  static const purplePale = Color(0xFFEDE9FE);
  static const teal = Color(0xFF0891B2);
  static const orange = Color(0xFFD97706);
  static const green = Color(0xFF10B981);
  static const red = Color(0xFFEF4444);
  static const amber = Color(0xFFF59E0B);
}

class UploadHomeworkScreen extends StatefulWidget {
  const UploadHomeworkScreen({super.key});

  @override
  State<UploadHomeworkScreen> createState() => _UploadHomeworkScreenState();
}

class _UploadHomeworkScreenState extends State<UploadHomeworkScreen>
    with SingleTickerProviderStateMixin {
      
  final HomeworkController _controller = Get.put(HomeworkController());

  TeacherSectionModel? _selectedSectionModel;
  
  String? _selectedPriority;
  DateTime? _dueDate;
  String? _lessonError;
  String? _dateError;
  String? _sectionError; 

  final _lessonCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  late final AnimationController _animCtrl;
  late final Animation<double> _fadeAnim;

  final _priorities = [
    ('عادية', 'normal', '🟢', SC.green),
    ('متوسطة', 'medium', '🟡', SC.amber),
    ('عاجلة', 'urgent', '🔴', SC.red),
  ];

  @override
  void initState() {
    super.initState();
    _selectedPriority = 'normal';
    _animCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _lessonCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        body: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnim,
                child: Column(
                  children: [
                    Expanded(
                      child: Obx(() {
                        if (_controller.isLoading.value) {
                          return const Center(child: CircularProgressIndicator(color: SC.purple));
                        }

                        if (_controller.errorMessage.isNotEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.error_outline, color: SC.red, size: 50),
                                const SizedBox(height: 10),
                                Text(_controller.errorMessage.value, style: const TextStyle(fontWeight: FontWeight.bold)),
                                TextButton(
                                  onPressed: () => _controller.fetchHomeworks(),
                                  child: const Text('إعادة المحاولة', style: TextStyle(color: SC.purple)),
                                )
                              ],
                            ),
                          );
                        }

                        return RefreshIndicator(
                          color: SC.purple,
                          onRefresh: () => _controller.fetchHomeworks(),
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.fromLTRB(16, 24, 16, 100),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildSection('الوظائف الأخيرة', _buildRecentList()),
                                const SizedBox(height: 20),
                                _buildAddHomeworkButton(),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddHomeworkButton() {
    return GestureDetector(
      onTap: _openAddHomeworkSheet,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)], begin: Alignment.centerRight, end: Alignment.centerLeft),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: const Color(0xFF6E0CAA).withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 6))],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline, color: Colors.white, size: 22),
            SizedBox(width: 8),
            Text('إضافة وظيفة', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }

  void _openAddHomeworkSheet() {
    _lessonCtrl.clear();
    _descCtrl.clear();
    _dueDate = null;
    _selectedSectionModel = null;
    _selectedPriority = 'normal';
    _lessonError = null;
    _dateError = null;
    _sectionError = null;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: DraggableScrollableSheet(
            initialChildSize: 0.92,
            minChildSize: 0.5,
            maxChildSize: 0.96,
            expand: false,
            builder: (context, scrollController) {
              return StatefulBuilder(
                builder: (context, setSheetState) {
                  return Container(
                    decoration: BoxDecoration(
                      color: context.theme.cardColor,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        Container(width: 44, height: 5, decoration: BoxDecoration(color: SC.purple.withValues(alpha: .2), borderRadius: BorderRadius.circular(3))),
                        Expanded(
                          child: SingleChildScrollView(
                            controller: scrollController,
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildSection('اختر الصف والشعبة', _buildDynamicClassSelector(setSheetState)),
                                const SizedBox(height: 20),
                                _buildSection('إضافة وظيفة', _buildHomeworkForm(setSheetState, sheetContext)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildDynamicClassSelector(StateSetter setSheetState) {
    return Obx(() {
      if (_controller.isSectionsLoading.value) {
        return const _SCard(child: Center(child: CircularProgressIndicator(color: SC.purple)));
      }

      if (_controller.teacherSections.isEmpty) {
        return const _SCard(child: Center(child: Text('لا يوجد شعب مخصصة لك حالياً')));
      }

      return _SCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _FieldLabel('الصفوف المخصصة لك'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: _controller.teacherSections.map((section) {
                return _ChoiceChip(
                  label: section.sectionName, 
                  active: _selectedSectionModel?.assignmentId == section.assignmentId, 
                  onTap: () => setSheetState(() {
                    _selectedSectionModel = section;
                    _sectionError = null; 
                  })
                );
              }).toList(),
            ),
            if (_sectionError != null) ...[
              const SizedBox(height: 8),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Text(_sectionError!, style: const TextStyle(color: SC.red, fontSize: 12, fontWeight: FontWeight.w600))),
            ],
            if (_selectedSectionModel != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(gradient: const LinearGradient(colors: [SC.purple, SC.purpleLight]), borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: SC.purple.withValues(alpha: .3), blurRadius: 12, offset: const Offset(0, 4))]),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🏫 ', style: TextStyle(fontSize: 14)),
                    Text('تم اختيار: ${_selectedSectionModel!.sectionName}', style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ],
        ),
      );
    });
  }

  Widget _buildHomeworkForm(StateSetter setSheetState, BuildContext sheetContext) {
    return _SCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)]), borderRadius: BorderRadius.circular(14)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('وظيفة جديدة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white)),
                    SizedBox(height: 2),
                    Text('يرجى تعبئة جميع الحقول تالياً', style: TextStyle(fontSize: 12, color: Colors.white70)),
                  ],
                ),
                Container(width: 44, height: 44, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(14)), child: const Center(child: Text('📋', style: TextStyle(fontSize: 22)))),
              ],
            ),
          ),
          const _FieldLabel('اسم الدرس'),
          const SizedBox(height: 8),
          _TextFieldWidget(controller: _lessonCtrl, hint: 'مثال: المعادلات التربيعية', icon: Icons.book_outlined, errorText: _lessonError),
          const SizedBox(height: 18),
          const _FieldLabel('المادة'),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(color: SC.teal.withValues(alpha: context.isDarkMode ? .2 : .08), borderRadius: BorderRadius.circular(14), border: Border.all(color: SC.teal.withValues(alpha: .25), width: 1.5)),
            child: Row(
              children: [
                const Icon(Icons.menu_book_rounded, color: SC.teal, size: 18),
                const SizedBox(width: 10),
                Text(_selectedSectionModel?.subject ?? 'يرجى اختيار شعبة أولاً', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: SC.teal)),
                const Spacer(),
                Icon(Icons.lock_outline_rounded, color: SC.teal.withValues(alpha: .6), size: 16),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const _FieldLabel('وصف الوظيفة'),
          const SizedBox(height: 8),
          _TextFieldWidget(controller: _descCtrl, hint: 'اكتب تعليمات الوظيفة بوضوح...', icon: Icons.description_outlined, maxLines: 4),
          const SizedBox(height: 18),
          const _FieldLabel('تاريخ التسليم'),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _pickDate(setSheetState),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _dateError != null ? SC.red : SC.purple.withValues(alpha: .15), width: 1.5),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_today_outlined, color: SC.purple, size: 18),
                  const SizedBox(width: 10),
                  Text(
                    _dueDate == null ? 'اختر تاريخ التسليم' : '${_dueDate!.day}/${_dueDate!.month}/${_dueDate!.year}',
                    style: TextStyle(
                      fontSize: 14,
                      color: _dueDate == null ? (context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF)) : (context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D)),
                      fontWeight: _dueDate == null ? FontWeight.w400 : FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.arrow_drop_down, color: context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF)),
                ],
              ),
            ),
          ),
          if (_dateError != null) ...[
            const SizedBox(height: 6),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 4), child: Text('تاريخ تسليم الوظيفة مطلوب', style: TextStyle(color: SC.red, fontSize: 12, fontWeight: FontWeight.w600))),
          ],
          const SizedBox(height: 18),
          const _FieldLabel('الأولوية'),
          const SizedBox(height: 10),
          Row(
            children: _priorities.map((p) => _buildPriorityBtn(setSheetState, p.$1, p.$2, p.$3, p.$4)).toList(),
          ),
          const SizedBox(height: 24),
          Obx(() => SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: _controller.isUploading.value ? null : () => _submit(setSheetState, sheetContext),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _controller.isUploading.value ? [Colors.grey.shade400, Colors.grey.shade500] : [SC.purple, SC.purpleLight],
                    begin: Alignment.centerRight, end: Alignment.centerLeft
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: _controller.isUploading.value ? [] : [BoxShadow(color: SC.purple.withValues(alpha: .4), blurRadius: 20, offset: const Offset(0, 6))],
                ),
                child: Center(
                  child: _controller.isUploading.value
                      ? const SizedBox(height: 22, width: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.upload_rounded, color: Colors.white, size: 20),
                            SizedBox(width: 8),
                            Text('رفع الوظيفة للطالب', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                          ],
                        ),
                ),
              ),
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildPriorityBtn(StateSetter setSheetState, String title, String backendValue, String icon, Color color) {
    final active = _selectedPriority == backendValue;
    return Expanded(
      child: GestureDetector(
        onTap: () => setSheetState(() => _selectedPriority = backendValue),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(left: 8),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? color.withValues(alpha: .12) : (context.isDarkMode ? Colors.white10 : Colors.white),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: active ? color : SC.purple.withValues(alpha: .1), width: active ? 2 : 1.5),
            boxShadow: active ? [BoxShadow(color: color.withValues(alpha: .2), blurRadius: 10, offset: const Offset(0, 3))] : [],
          ),
          child: Column(
            children: [
              Text(icon, style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 4),
              Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: active ? color : (context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF)))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentList() {
    if (_controller.homeworksList.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Text('لا توجد وظائف مرفوعة حالياً', style: TextStyle(color: context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF), fontSize: 13)),
        ),
      );
    }
    return Column(
      children: _controller.homeworksList.map((hw) {
        return _RecentCard(
          hw: hw,
          onDelete: () => _deleteHomework(hw.id), // ربط دالة الحذف الجديدة
          onTap: () => Get.to(() => HomeworkDetailScreen(homework: hw)),
        );
      }).toList(),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)]),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20)),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Text('📋 ', style: TextStyle(fontSize: 18)),
                      Text('رفع وظيفة', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                    ],
                  ),
                  SizedBox(height: 2),
                  Text('أضف وظيفة جديدة لطلابك', style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
              const SizedBox(width: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 4, height: 20, decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [SC.purple, SC.purpleLight]), borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 8),
            Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D))),
          ],
        ),
        const SizedBox(height: 12),
        content,
      ],
    );
  }

  Future<void> _pickDate(StateSetter setSheetState) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      locale: const Locale('ar'),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(colorScheme: ColorScheme.light(primary: SC.purple, onPrimary: Colors.white, surface: context.theme.cardColor)),
        child: child!,
      ),
    );
    if (picked != null) {
      setSheetState(() {
        _dueDate = picked;
        _dateError = null;
      });
    }
  }

  Future<void> _submit(StateSetter setSheetState, BuildContext sheetContext) async {
    if (_lessonCtrl.text.trim().isEmpty || _dueDate == null || _selectedSectionModel == null) {
      setSheetState(() {
        if (_lessonCtrl.text.trim().isEmpty) _lessonError = 'اسم الدرس مطلوب';
        if (_dueDate == null) _dateError = 'تاريخ التسليم مطلوب';
        if (_selectedSectionModel == null) _sectionError = 'يجب اختيار الشعبة الموجه لها الوظيفة';
      });
      return;
    }
    
    String formattedDate = "${_dueDate!.year}-${_dueDate!.month.toString().padLeft(2, '0')}-${_dueDate!.day.toString().padLeft(2, '0')}";

    await _controller.addHomework(
      title: _lessonCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      dueDate: formattedDate,
      priority: _selectedPriority ?? 'normal',
      sectionId: _selectedSectionModel!.sectionId,
      subjectId: _selectedSectionModel!.subjectId,
    );
  }

  // دالة الحذف مع نافذة التأكيد
  void _deleteHomework(int id) {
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
                decoration: BoxDecoration(color: context.isDarkMode ? const Color(0xFF4C0519) : const Color(0xFFFFF1F2), shape: BoxShape.circle),
                child: Icon(Icons.delete_outline_rounded, color: context.isDarkMode ? const Color(0xFFFDA4AF) : const Color(0xFFE11D48), size: 32),
              ),
              const SizedBox(height: 16),
              Text('تأكيد الحذف', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: context.isDarkMode ? Colors.white : const Color(0xFF2D1660))),
              const SizedBox(height: 8),
              Text('هل أنت متأكد أنك تريد حذف هذه الوظيفة؟ لا يمكن التراجع عن هذا الإجراء.', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: context.isDarkMode ? Colors.white70 : const Color(0xFF5A4B81), height: 1.5)),
            ],
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    child: const Text('إلغاء', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      Navigator.pop(ctx); 
                      await _controller.deleteHomework(id); // استدعاء الكنترولر الفعلي
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE11D48), elevation: 0, padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    child: const Text('حذف الوظيفة', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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

// ---------------------------------------------------------
// المكونات المساعدة
// ---------------------------------------------------------
class _SCard extends StatelessWidget {
  final Widget child;
  const _SCard({required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.theme.cardColor, borderRadius: BorderRadius.circular(22),
        border: Border.all(color: context.isDarkMode ? Colors.white12 : SC.purple.withValues(alpha: .07), width: 1.5),
        boxShadow: [BoxShadow(color: SC.purple.withValues(alpha: context.isDarkMode ? .15 : .08), blurRadius: 24, offset: const Offset(0, 6))],
      ),
      child: child,
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 5, height: 5, margin: const EdgeInsets.only(left: 7), decoration: const BoxDecoration(color: SC.purple, shape: BoxShape.circle)),
        Text(text, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D))),
      ],
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _ChoiceChip({required this.label, required this.active, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final color = SC.purple;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: active ? color : (context.isDarkMode ? Colors.white10 : Colors.white),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: active ? color : SC.purple.withValues(alpha: .15), width: active ? 2 : 1.5),
          boxShadow: active ? [BoxShadow(color: color.withValues(alpha: .25), blurRadius: 10, offset: const Offset(0, 3))] : [],
        ),
        child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: active ? Colors.white : (context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF)))),
      ),
    );
  }
}

class _TextFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final int maxLines;
  final String? errorText;

  const _TextFieldWidget({required this.controller, required this.hint, required this.icon, this.maxLines = 1, this.errorText});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: errorText != null ? SC.red : SC.purple.withValues(alpha: .12), width: 1.5),
          ),
          child: TextField(
            controller: controller, maxLines: maxLines, textDirection: TextDirection.rtl,
            style: TextStyle(fontSize: 14, color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D)),
            decoration: InputDecoration(
              hintText: hint, hintStyle: TextStyle(color: context.isDarkMode ? Colors.white38 : const Color(0xFF9CA3AF), fontSize: 14),
              prefixIcon: Icon(icon, color: SC.purple, size: 20),
              border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 6),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Text(errorText!, style: const TextStyle(color: SC.red, fontSize: 12, fontWeight: FontWeight.w600))),
        ],
      ],
    );
  }
}

// الكرت بعد تعديل مشكلة الـ Overflow (دمج النصوص في عمود يسمح بالتمدد)
class _RecentCard extends StatelessWidget {
  final HomeworkModel hw;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const _RecentCard({required this.hw, required this.onDelete, required this.onTap});

  Color get _statusColor => hw.isCompleted ? SC.green : SC.orange;
  String get _statusText => hw.isCompleted ? 'مكتمل' : 'قيد التسليم';
  String get _statusIcon => hw.isCompleted ? '✅' : '🕐';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.theme.cardColor, borderRadius: BorderRadius.circular(18),
          border: Border.all(color: context.isDarkMode ? Colors.white12 : SC.purple.withValues(alpha: .07), width: 1.5),
          boxShadow: [BoxShadow(color: SC.purple.withValues(alpha: context.isDarkMode ? .15 : .08), blurRadius: 20, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(color: context.isDarkMode ? Colors.white10 : const Color(0xFFEDE9FE), borderRadius: BorderRadius.circular(14)),
              child: const Center(child: Text('📝', style: TextStyle(fontSize: 22))), 
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hw.title, 
                    maxLines: 1, 
                    overflow: TextOverflow.ellipsis, // هذا يمنع تجاوز العنوان لو كان طويلاً
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D)),
                  ),
                  const SizedBox(height: 4),
                  // هنا الحل الجذري لمشكلة الـ Overflow بدمج النصوص والسماح لها بالنزول لسطرين إذا لزم الأمر
                  Text(
                    '${hw.subject} - ${hw.section} • التسليم: ${hw.formattedDate}',
                    maxLines: 2, 
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF), height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(color: _statusColor.withValues(alpha: .1), borderRadius: BorderRadius.circular(10), border: Border.all(color: _statusColor.withValues(alpha: .2))),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_statusIcon, style: const TextStyle(fontSize: 11)),
                      const SizedBox(width: 4),
                      Text(_statusText, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _statusColor)),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: onDelete, behavior: HitTestBehavior.opaque,
                  child: const Padding(padding: EdgeInsets.all(2), child: Icon(Icons.delete_outline_rounded, color: SC.red, size: 20)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class HomeworkDetailScreen extends StatelessWidget {
  final HomeworkModel homework;
  const HomeworkDetailScreen({super.key, required this.homework});

  Color get _statusColor => homework.isCompleted ? SC.green : SC.orange;
  String get _statusText => homework.isCompleted ? 'مكتمل' : 'قيد التسليم';
  String get _statusIcon => homework.isCompleted ? '✅' : '🕐';

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        body: Column(
          children: [
            Container(
              decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)])),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20)),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Row(children: [Text('📋 ', style: TextStyle(fontSize: 18)), Text('تفاصيل الوظيفة', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800))]),
                          const SizedBox(height: 2), Text('استعرض بيانات الوظيفة المرفوعة', style: TextStyle(color: Colors.white.withValues(alpha: .7), fontSize: 12)),
                        ],
                      ),
                      const SizedBox(width: 20),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(color: _statusColor.withValues(alpha: .08), borderRadius: BorderRadius.circular(16), border: Border.all(color: _statusColor.withValues(alpha: .25))),
                      child: Row(
                        children: [
                          Text(_statusIcon, style: const TextStyle(fontSize: 20)), const SizedBox(width: 10),
                          Expanded(child: Text(homework.isCompleted ? 'هذه الوظيفة انتهى وقت تسليمها' : 'هذه الوظيفة قيد التسليم للطلاب', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: _statusColor, height: 1.4))),
                          Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: _statusColor, borderRadius: BorderRadius.circular(10)), child: Text(_statusText, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.white))),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    _buildSectionShell(context, 'معلومات أساسية', _SCard(
                      child: Column(
                        children: [
                          _buildInfoRow(context, Icons.book_outlined, 'عنوان الدرس', homework.title),
                          Divider(color: context.isDarkMode ? Colors.white12 : Colors.grey.shade200, height: 24),
                          _buildInfoRow(context, Icons.class_outlined, 'الصف والشعبة', '${homework.subject} - ${homework.section}'),
                          Divider(color: context.isDarkMode ? Colors.white12 : Colors.grey.shade200, height: 24),
                          _buildInfoRow(context, Icons.calendar_today_outlined, 'تاريخ التسليم', homework.formattedDate),
                          Divider(color: context.isDarkMode ? Colors.white12 : Colors.grey.shade200, height: 24),
                          _buildInfoRow(context, Icons.flag_outlined, 'الأولوية', homework.uiPriority),
                        ],
                      ),
                    )),
                    const SizedBox(height: 18),
                    _buildSectionShell(context, 'وصف الواجب', _SCard(
                      child: Container(
                        width: double.infinity, padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(color: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF), borderRadius: BorderRadius.circular(14), border: Border.all(color: SC.purple.withValues(alpha: .1), width: 1.5)),
                        child: Text(homework.description.isEmpty ? 'لا يوجد وصف مضاف لهذه الوظيفة.' : homework.description, style: TextStyle(fontSize: 14, color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D), height: 1.6)),
                      ),
                    )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionShell(BuildContext context, String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 4, height: 20, decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [SC.purple, SC.purpleLight]), borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 8), Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D))),
          ],
        ),
        const SizedBox(height: 12), content,
      ],
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: SC.purple, size: 20), const SizedBox(width: 12),
        Text(label, style: TextStyle(fontSize: 14, color: context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF))),
        const Spacer(),
        Expanded(
          child: Text(value, textAlign: TextAlign.left, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D)), maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}