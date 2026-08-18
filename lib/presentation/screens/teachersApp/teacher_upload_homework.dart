import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum HomeworkStatus { pending, completed }

class RecentHomework {
  final String id;
  final String title, classInfo, dueDate, icon;
  final HomeworkStatus status;
  final String grade;
  final String section;
  final String description;
  final String priority;
  final DateTime? dueDateRaw;

  const RecentHomework({
    required this.id,
    required this.title,
    required this.classInfo,
    required this.dueDate,
    required this.icon,
    required this.status,
    this.grade = '',
    this.section = '',
    this.description = '',
    this.priority = 'عادية',
    this.dueDateRaw,
  });

  RecentHomework copyWith({
    String? title,
    String? classInfo,
    String? dueDate,
    HomeworkStatus? status,
    String? grade,
    String? section,
    String? description,
    String? priority,
    DateTime? dueDateRaw,
  }) {
    return RecentHomework(
      id: id,
      title: title ?? this.title,
      classInfo: classInfo ?? this.classInfo,
      dueDate: dueDate ?? this.dueDate,
      icon: icon,
      status: status ?? this.status,
      grade: grade ?? this.grade,
      section: section ?? this.section,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      dueDateRaw: dueDateRaw ?? this.dueDateRaw,
    );
  }
}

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
  final List<RecentHomework> _homeworkList = [
    RecentHomework(
      id: '1',
      title: 'حل المسائل – الفصل ٤',
      classInfo: 'الأول الثانوي – شعبة أ',
      dueDate: 'التسليم: ٢ يونيو',
      icon: '📐',
      status: HomeworkStatus.pending,
      grade: 'الأول الثانوي',
      section: 'أ',
      description: 'حل تمارين الفصل الرابع كاملة مع توضيح خطوات الحل.',
      priority: 'متوسطة',
      dueDateRaw: DateTime(DateTime.now().year, 6, 2),
    ),
    RecentHomework(
      id: '2',
      title: 'التمثيل البياني',
      classInfo: 'الأول الثانوي – شعبة ب',
      dueDate: 'التسليم: ٢٨ مايو',
      icon: '📊',
      status: HomeworkStatus.completed,
      grade: 'الأول الثانوي',
      section: 'ب',
      description: 'رسم التمثيل البياني للدوال المعطاة في الكتاب.',
      priority: 'عادية',
      dueDateRaw: DateTime(DateTime.now().year, 5, 28),
    ),
    RecentHomework(
      id: '3',
      title: 'المعادلات التفاضلية',
      classInfo: 'الثالث الثانوي – شعبة أ',
      dueDate: 'التسليم: ٢٥ مايو',
      icon: '📝',
      status: HomeworkStatus.pending,
      grade: 'الثالث الثانوي',
      section: 'أ',
      description: 'حل المعادلات التفاضلية من الدرس العاشر.',
      priority: 'عاجلة',
      dueDateRaw: DateTime(DateTime.now().year, 5, 25),
    ),
  ];

  String? _selectedGrade;
  String? _selectedSection;
  String? _selectedPriority;
  DateTime? _dueDate;

  String? _lessonError;
  String? _dateError;

  static const String _teacherSubject = 'رياضيات';

  final _lessonCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  late final AnimationController _animCtrl;
  late final Animation<double> _fadeAnim;

  static const _grades = ['الأول الثانوي', 'الثاني الثانوي', 'الثالث الثانوي'];
  static const _sections = ['أ', 'ب', 'ج', 'د', 'الكل'];

  final _priorities = [
    ('عادية', '🟢', SC.green),
    ('متوسطة', '🟡', SC.amber),
    ('عاجلة', '🔴', SC.red),
  ];

  @override
  void initState() {
    super.initState();
    _selectedGrade = 'الأول الثانوي';
    _selectedSection = 'أ';
    _selectedPriority = 'عادية';
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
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

  String get _classLabel {
    if (_selectedGrade == null) return '';
    final s = _selectedSection == 'الكل' ? 'الكل' : 'شعبة $_selectedSection';
    return '$_selectedGrade – $s';
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor, // ديناميكي
        body: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnim,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      _buildSection('الوظائف الأخيرة', _buildRecentList()),
                      const SizedBox(height: 20),
                      _buildAddHomeworkButton(),
                      const SizedBox(height: 20),
                    ],
                  ),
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
          gradient: const LinearGradient(
            colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6E0CAA).withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline, color: Colors.white, size: 22),
            SizedBox(width: 8),
            Text(
              'إضافة وظيفة',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openAddHomeworkSheet() {
    _lessonCtrl.clear();
    _descCtrl.clear();
    _dueDate = null;
    _selectedGrade = _grades.first;
    _selectedSection = 'أ';
    _selectedPriority = 'عادية';
    _lessonError = null;
    _dateError = null;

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
                      color: context.theme.cardColor, // ديناميكي
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        Container(
                          width: 44,
                          height: 5,
                          decoration: BoxDecoration(
                            color: SC.purple.withValues(alpha: .2),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            controller: scrollController,
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildSection(
                                  'اختر الصف والشعبة',
                                  _buildClassSelector(setSheetState),
                                ),
                                const SizedBox(height: 20),
                                _buildSection(
                                  'إضافة وظيفة',
                                  _buildHomeworkForm(
                                    setSheetState,
                                    sheetContext,
                                    isEditing: false,
                                  ),
                                ),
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

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Text('📋 ', style: TextStyle(fontSize: 18)),
                      Text(
                        'رفع وظيفة',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                  Text(
                    'أضف وظيفة جديدة لطلابك',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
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
            Container(
              width: 4,
              height: 20,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [SC.purple, SC.purpleLight],
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        content,
      ],
    );
  }

  Widget _buildClassSelector(StateSetter setSheetState) {
    return _SCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _FieldLabel('الصف الدراسي'),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _grades.map((g) {
              return _ChoiceChip(
                label: g,
                active: _selectedGrade == g,
                onTap: () => setSheetState(() => _selectedGrade = g),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          const _FieldLabel('الشعبة'),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _sections.map((s) {
              return _ChoiceChip(
                label: s,
                active: _selectedSection == s,
                onTap: () => setSheetState(() => _selectedSection = s),
              );
            }).toList(),
          ),
          if (_selectedGrade != null && _selectedSection != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [SC.purple, SC.purpleLight],
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: SC.purple.withValues(alpha: .3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🏫 ', style: TextStyle(fontSize: 14)),
                  Text(
                    _classLabel,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildHomeworkForm(
    StateSetter setSheetState,
    BuildContext sheetContext, {
    bool isEditing = false,
  }) {
    return _SCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isEditing ? 'تعديل الوظيفة' : 'وظيفة جديدة',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'يرجى تعبئة جميع الحقول تالياً',
                      style: TextStyle(fontSize: 12, color: Colors.white70),
                    ),
                  ],
                ),
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      isEditing ? '✏️' : '📋',
                      style: const TextStyle(fontSize: 22),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const _FieldLabel('اسم الدرس'),
          const SizedBox(height: 8),
          _TextFieldWidget(
            controller: _lessonCtrl,
            hint: 'مثال: المعادلات التربيعية',
            icon: Icons.book_outlined,
            errorText: _lessonError,
          ),
          const SizedBox(height: 18),
          const _FieldLabel('المادة'),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: SC.teal.withValues(alpha: context.isDarkMode ? .2 : .08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: SC.teal.withValues(alpha: .25),
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.menu_book_rounded, color: SC.teal, size: 18),
                const SizedBox(width: 10),
                const Text(
                  _teacherSubject,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: SC.teal,
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.lock_outline_rounded,
                  color: SC.teal.withValues(alpha: .6),
                  size: 16,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const _FieldLabel('وصف الوظيفة'),
          const SizedBox(height: 8),
          _TextFieldWidget(
            controller: _descCtrl,
            hint: 'اكتب تعليمات الوظيفة بوضوح...',
            icon: Icons.description_outlined,
            maxLines: 4,
          ),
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
                border: Border.all(
                  color: _dateError != null
                      ? SC.red
                      : SC.purple.withValues(alpha: .15),
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    color: SC.purple,
                    size: 18,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    _dueDate == null
                        ? 'اختر تاريخ التسليم'
                        : '${_dueDate!.day}/${_dueDate!.month}/${_dueDate!.year}',
                    style: TextStyle(
                      fontSize: 14,
                      color: _dueDate == null
                          ? (context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF))
                          : (context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D)),
                      fontWeight: _dueDate == null
                          ? FontWeight.w400
                          : FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_drop_down,
                    color: context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF),
                  ),
                ],
              ),
            ),
          ),
          if (_dateError != null) ...[
            const SizedBox(height: 6),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                'تاريخ تسليم الوظيفة مطلوب',
                style: TextStyle(
                  color: SC.red,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
          const SizedBox(height: 18),
          const _FieldLabel('الأولوية'),
          const SizedBox(height: 10),
          Row(
            children: _priorities.map((p) {
              final active = _selectedPriority == p.$1;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setSheetState(() => _selectedPriority = p.$1),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(left: 8),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: active
                          ? p.$3.withValues(alpha: .12)
                          : (context.isDarkMode ? Colors.white10 : Colors.white),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: active ? p.$3 : SC.purple.withValues(alpha: .1),
                        width: active ? 2 : 1.5,
                      ),
                      boxShadow: active
                          ? [
                              BoxShadow(
                                color: p.$3.withValues(alpha: .2),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ]
                          : [],
                    ),
                    child: Column(
                      children: [
                        Text(p.$2, style: const TextStyle(fontSize: 18)),
                        const SizedBox(height: 4),
                        Text(
                          p.$1,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: active
                                ? p.$3
                                : (context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          _SubmitButton(
            onTap: () => _submit(setSheetState, sheetContext),
            label: isEditing ? 'حفظ التعديلات' : 'رفع الوظيفة للطالب',
            icon: isEditing ? Icons.save_outlined : Icons.upload_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildRecentList() {
    if (_homeworkList.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Text(
            'لا توجد وظائف مرفوعة حالياً',
            style: TextStyle(
              color: context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF),
              fontSize: 13,
            ),
          ),
        ),
      );
    }
    return Column(
      children: _homeworkList
          .asMap()
          .entries
          .map(
            (e) => _RecentCard(
              hw: e.value,
              delay: e.key * 80,
              onDelete: () => _deleteHomework(e.value.id),
              onTap: () => _openHomeworkDetail(e.value),
            ),
          )
          .toList(),
    );
  }

  Future<void> _openHomeworkDetail(RecentHomework hw) async {
    final updated = await Navigator.of(context).push<RecentHomework>(
      MaterialPageRoute(
        builder: (_) => _HomeworkDetailScreen(
          homework: hw,
          grades: _grades,
          sections: _sections,
          priorities: _priorities,
          teacherSubject: _teacherSubject,
        ),
      ),
    );
    if (updated != null) {
      setState(() {
        final index = _homeworkList.indexWhere((h) => h.id == updated.id);
        if (index != -1) _homeworkList[index] = updated;
      });
    }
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
        data: Theme.of(ctx).copyWith(
          colorScheme: ColorScheme.light(
            primary: SC.purple,
            onPrimary: Colors.white,
            surface: context.theme.cardColor,
          ),
        ),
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

  void _submit(StateSetter setSheetState, BuildContext sheetContext) {
    bool hasError = false;

    if (_lessonCtrl.text.trim().isEmpty) {
      setSheetState(() => _lessonError = 'اسم الدرس مطلوب ومجبور إدخاله');
      hasError = true;
    } else {
      setSheetState(() => _lessonError = null);
    }

    if (_dueDate == null) {
      setSheetState(() => _dateError = 'تاريخ تسليم الوظيفة مطلوب');
      hasError = true;
    } else {
      setSheetState(() => _dateError = null);
    }

    if (hasError) return;

    setState(() {
      _homeworkList.insert(
        0,
        RecentHomework(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: _lessonCtrl.text.trim(),
          classInfo: _classLabel,
          dueDate: 'التسليم: ${_dueDate!.day}/${_dueDate!.month}',
          icon: '📝',
          status: HomeworkStatus.pending,
          grade: _selectedGrade ?? '',
          section: _selectedSection ?? '',
          description: _descCtrl.text.trim(),
          priority: _selectedPriority ?? 'عادية',
          dueDateRaw: _dueDate,
        ),
      );
    });

    Navigator.pop(sheetContext);
    _showSnack('🚨 تم رفع الوظيفة لجميع الطلاب بنجاح!', success: true);
  }

  void _deleteHomework(String id) {
    setState(() {
      _homeworkList.removeWhere((hw) => hw.id == id);
    });
    _showSnack('تم حذف الوظيفة بنجاح', success: true);
  }

  void _showSnack(String msg, {bool success = false}) {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          msg,
          textDirection: TextDirection.rtl,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: success ? SC.purpleMid : SC.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }
}

class _SCard extends StatelessWidget {
  final Widget child;
  const _SCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.theme.cardColor, // ديناميكي
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: context.isDarkMode ? Colors.white12 : SC.purple.withValues(alpha: .07),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: SC.purple.withValues(alpha: context.isDarkMode ? .15 : .08),
            blurRadius: 24,
            offset: const Offset(0, 6),
          ),
        ],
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
        Container(
          width: 5,
          height: 5,
          margin: const EdgeInsets.only(left: 7),
          decoration: const BoxDecoration(
            color: SC.purple,
            shape: BoxShape.circle,
          ),
        ),
        Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D),
          ),
        ),
      ],
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _ChoiceChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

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
          border: Border.all(
            color: active ? color : SC.purple.withValues(alpha: .15),
            width: active ? 2 : 1.5,
          ),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: color.withValues(alpha: .25),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: active ? Colors.white : (context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF)),
          ),
        ),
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

  const _TextFieldWidget({
    required this.controller,
    required this.hint,
    required this.icon,
    this.maxLines = 1,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: errorText != null
                  ? SC.red
                  : SC.purple.withValues(alpha: .12),
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              fontSize: 14,
              color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D),
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: context.isDarkMode ? Colors.white38 : const Color(0xFF9CA3AF),
                fontSize: 14,
              ),
              prefixIcon: Icon(icon, color: SC.purple, size: 20),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              errorText!,
              style: const TextStyle(
                color: SC.red,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _SubmitButton extends StatelessWidget {
  final VoidCallback onTap;
  final String label;
  final IconData icon;
  const _SubmitButton({
    required this.onTap,
    this.label = 'رفع الوظيفة للطالب',
    this.icon = Icons.upload_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [SC.purple, SC.purpleLight],
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: SC.purple.withValues(alpha: .4),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentCard extends StatelessWidget {
  final RecentHomework hw;
  final int delay;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const _RecentCard({
    required this.hw,
    required this.delay,
    required this.onDelete,
    required this.onTap,
  });

  Color get _statusColor => switch (hw.status) {
    HomeworkStatus.pending => SC.orange,
    HomeworkStatus.completed => SC.green,
  };

  String get _statusText => switch (hw.status) {
    HomeworkStatus.pending => 'قيد التسليم',
    HomeworkStatus.completed => 'مكتمل',
  };

  String get _statusIcon => switch (hw.status) {
    HomeworkStatus.pending => '🕐',
    HomeworkStatus.completed => '✅',
  };

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.theme.cardColor, // ديناميكي
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: context.isDarkMode ? Colors.white12 : SC.purple.withValues(alpha: .07),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: SC.purple.withValues(alpha: context.isDarkMode ? .15 : .08),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: context.isDarkMode ? Colors.white10 : const Color(0xFFEDE9FE),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(hw.icon, style: const TextStyle(fontSize: 22)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hw.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        hw.classInfo,
                        style: TextStyle(
                          fontSize: 12,
                          color: context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        width: 3,
                        height: 3,
                        decoration: BoxDecoration(
                          color: context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF),
                          shape: BoxShape.circle,
                        ),
                      ),
                      Text(
                        hw.dueDate,
                        style: TextStyle(
                          fontSize: 12,
                          color: context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: _statusColor.withValues(alpha: .1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: _statusColor.withValues(alpha: .2),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_statusIcon, style: const TextStyle(fontSize: 11)),
                      const SizedBox(width: 4),
                      Text(
                        _statusText,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: _statusColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: onDelete,
                  behavior: HitTestBehavior.opaque,
                  child: const Padding(
                    padding: EdgeInsets.all(2),
                    child: Icon(
                      Icons.delete_outline_rounded,
                      color: SC.red,
                      size: 20,
                    ),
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

class _HomeworkDetailScreen extends StatefulWidget {
  final RecentHomework homework;
  final List<String> grades;
  final List<String> sections;
  final List<(String, String, Color)> priorities;
  final String teacherSubject;

  const _HomeworkDetailScreen({
    required this.homework,
    required this.grades,
    required this.sections,
    required this.priorities,
    required this.teacherSubject,
  });

  @override
  State<_HomeworkDetailScreen> createState() => _HomeworkDetailScreenState();
}

class _HomeworkDetailScreenState extends State<_HomeworkDetailScreen> {
  late bool _isEditing;
  late final bool _isLocked;

  late final TextEditingController _lessonCtrl;
  late final TextEditingController _descCtrl;
  late String _grade;
  late String _section;
  late String _priority;
  late DateTime? _dueDate;

  String? _lessonError;
  String? _dateError;

  @override
  void initState() {
    super.initState();
    _isLocked = widget.homework.status == HomeworkStatus.completed;
    _isEditing = false;
    _lessonCtrl = TextEditingController(text: widget.homework.title);
    _descCtrl = TextEditingController(text: widget.homework.description);
    _grade = widget.homework.grade.isNotEmpty
        ? widget.homework.grade
        : widget.grades.first;
    _section = widget.homework.section.isNotEmpty
        ? widget.homework.section
        : widget.sections.first;
    _priority = widget.homework.priority;
    _dueDate = widget.homework.dueDateRaw;
  }

  @override
  void dispose() {
    _lessonCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  String get _classLabel {
    final s = _section == 'الكل' ? 'الكل' : 'شعبة $_section';
    return '$_grade – $s';
  }

  bool get _hasChanges {
    final hw = widget.homework;
    return _lessonCtrl.text.trim() != hw.title ||
        _descCtrl.text.trim() != hw.description ||
        _grade != hw.grade ||
        _section != hw.section ||
        _priority != hw.priority ||
        _dueDate != hw.dueDateRaw;
  }

  void _enterEditMode() {
    setState(() => _isEditing = true);
  }

  void _cancelEditMode() {
    setState(() {
      _lessonCtrl.text = widget.homework.title;
      _descCtrl.text = widget.homework.description;
      _grade = widget.homework.grade.isNotEmpty
          ? widget.homework.grade
          : widget.grades.first;
      _section = widget.homework.section.isNotEmpty
          ? widget.homework.section
          : widget.sections.first;
      _priority = widget.homework.priority;
      _dueDate = widget.homework.dueDateRaw;
      _lessonError = null;
      _dateError = null;
      _isEditing = false;
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final firstSelectable = now.add(const Duration(days: 1));
    final safeInitial =
        (_dueDate != null && !_dueDate!.isBefore(firstSelectable))
        ? _dueDate!
        : firstSelectable;
    final picked = await showDatePicker(
      context: context,
      initialDate: safeInitial,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      locale: const Locale('ar'),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: ColorScheme.light(
            primary: SC.purple,
            onPrimary: Colors.white,
            surface: context.theme.cardColor,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        _dueDate = picked;
        _dateError = null;
      });
    }
  }

  Future<void> _onSaveTap() async {
    bool hasError = false;
    setState(() {
      if (_lessonCtrl.text.trim().isEmpty) {
        _lessonError = 'اسم الدرس مطلوب ومجبور إدخاله';
        hasError = true;
      } else {
        _lessonError = null;
      }
      if (_dueDate == null) {
        _dateError = 'تاريخ تسليم الوظيفة مطلوب';
        hasError = true;
      } else {
        _dateError = null;
      }
    });
    if (hasError) return;

    if (!_hasChanges) {
      setState(() => _isEditing = false);
      _showInfoDialog(
        icon: Icons.info_outline_rounded,
        iconColor: SC.amber,
        title: 'لا يوجد تعديل',
        message: 'أنت لم تقم بأي تعديل على بيانات الوظيفة.',
      );
      return;
    }

    final confirmed = await _showConfirmDialog();
    if (confirmed != true) return;

    final updated = widget.homework.copyWith(
      title: _lessonCtrl.text.trim(),
      classInfo: _classLabel,
      dueDate: 'التسليم: ${_dueDate!.day}/${_dueDate!.month}',
      grade: _grade,
      section: _section,
      description: _descCtrl.text.trim(),
      priority: _priority,
      dueDateRaw: _dueDate,
    );

    if (!mounted) return;
    setState(() => _isEditing = false);
    await _showInfoDialog(
      icon: Icons.check_circle_outline_rounded,
      iconColor: SC.green,
      title: 'تم التعديل',
      message: 'تم حفظ تعديلات الوظيفة بنجاح.',
    );
    if (!mounted) return;
    Navigator.of(context).pop(updated);
  }

  Future<bool?> _showConfirmDialog() {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: context.theme.cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          icon: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: context.isDarkMode ? Colors.white10 : const Color(0xFFEDE9FE),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.help_outline_rounded,
              color: SC.purple,
              size: 28,
            ),
          ),
          title: Text(
            'تأكيد الحفظ',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 17,
              color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D),
            ),
          ),
          content: Text(
            'هل تريد تأكيد حفظ التعديلات على هذه الوظيفة؟',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              color: context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF),
              height: 1.5,
            ),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actionsPadding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          actions: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(ctx).pop(false),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: context.isDarkMode ? Colors.white70 : const Color(0xFF9CA3AF),
                      side: BorderSide(
                        color: SC.purple.withValues(alpha: .2),
                        width: 1.5,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'إلغاء',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(ctx).pop(true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SC.purple,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'نعم، احفظ',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showInfoDialog({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String message,
  }) {
    return showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: context.theme.cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          icon: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          title: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 17,
              color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D),
            ),
          ),
          content: Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              color: context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF),
              height: 1.5,
            ),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actionsPadding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          actions: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(ctx).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: SC.purple,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'حسناً',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color get _statusColor =>
      widget.homework.status == HomeworkStatus.completed ? SC.green : SC.orange;

  String get _statusText => widget.homework.status == HomeworkStatus.completed
      ? 'مكتمل'
      : 'قيد التسليم';

  String get _statusIcon =>
      widget.homework.status == HomeworkStatus.completed ? '✅' : '🕐';

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor, // ديناميكي
        body: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStatusBanner(),
                    const SizedBox(height: 18),
                    _buildClassSection(),
                    const SizedBox(height: 18),
                    _buildDetailsSection(),
                    const SizedBox(height: 24),
                    _buildActionArea(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  if (_isEditing) {
                    _cancelEditMode();
                  } else {
                    Navigator.pop(context);
                  }
                },
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Text(
                        _isEditing ? '✏️ ' : '📋 ',
                        style: const TextStyle(fontSize: 18),
                      ),
                      Text(
                        _isEditing ? 'تعديل الوظيفة' : 'تفاصيل الوظيفة',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _isEditing
                        ? 'عدّل الحقول ثم احفظ التعديلات'
                        : 'استعرض بيانات الوظيفة المرفوعة',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: .7),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: _statusColor.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _statusColor.withValues(alpha: .25)),
      ),
      child: Row(
        children: [
          Text(_statusIcon, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _isLocked
                  ? 'هذه الوظيفة مكتملة'
                  : 'هذه الوظيفة قيد التسليم ويمكن تعديل بياناتها',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: _statusColor,
                height: 1.4,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: _statusColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              _statusText,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionShell(String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 20,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [SC.purple, SC.purpleLight],
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        content,
      ],
    );
  }

  Widget _buildClassSection() {
    return _buildSectionShell(
      'الصف والشعبة',
      _SCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _FieldLabel('الصف الدراسي'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.grades.map((g) {
                return _ChoiceChip(
                  label: g,
                  active: _grade == g,
                  onTap: _isEditing ? () => setState(() => _grade = g) : () {},
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            const _FieldLabel('الشعبة'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.sections.map((s) {
                return _ChoiceChip(
                  label: s,
                  active: _section == s,
                  onTap: _isEditing
                      ? () => setState(() => _section = s)
                      : () {},
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [SC.purple, SC.purpleLight],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🏫 ', style: TextStyle(fontSize: 14)),
                  Text(
                    _classLabel,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsSection() {
    return _buildSectionShell(
      'بيانات الوظيفة',
      _SCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _FieldLabel('اسم الدرس'),
            const SizedBox(height: 8),
            _isEditing
                ? _TextFieldWidget(
                    controller: _lessonCtrl,
                    hint: 'مثال: المعادلات التربيعية',
                    icon: Icons.book_outlined,
                    errorText: _lessonError,
                  )
                : _ReadOnlyField(
                    icon: Icons.book_outlined,
                    text: _lessonCtrl.text,
                  ),
            const SizedBox(height: 18),
            const _FieldLabel('المادة'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: SC.teal.withValues(alpha: context.isDarkMode ? .2 : .08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: SC.teal.withValues(alpha: .25),
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.menu_book_rounded, color: SC.teal, size: 18),
                  const SizedBox(width: 10),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Text(
                    '',
                    style:TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SC.teal,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.lock_outline_rounded,
                    color: SC.teal.withValues(alpha: .6),
                    size: 16,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const _FieldLabel('وصف الوظيفة'),
            const SizedBox(height: 8),
            _isEditing
                ? _TextFieldWidget(
                    controller: _descCtrl,
                    hint: 'اكتب تعليمات الوظيفة بوضوح...',
                    icon: Icons.description_outlined,
                    maxLines: 4,
                  )
                : _ReadOnlyField(
                    icon: Icons.description_outlined,
                    text: _descCtrl.text.isEmpty
                        ? 'لا يوجد وصف لهذه الوظيفة'
                        : _descCtrl.text,
                    maxLines: 4,
                  ),
            const SizedBox(height: 18),
            const _FieldLabel('تاريخ التسليم'),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _isEditing ? _pickDate : null,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _dateError != null
                        ? SC.red
                        : const Color.fromARGB(255, 112, 39, 142)
                            .withValues(alpha: .15),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      color: Color.fromARGB(255, 112, 39, 142),
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      _dueDate == null
                          ? 'اختر تاريخ التسليم'
                          : '${_dueDate!.day}/${_dueDate!.month}/${_dueDate!.year}',
                      style: TextStyle(
                        fontSize: 14,
                        color: _dueDate == null
                            ? (context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF))
                            : (context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D)),
                        fontWeight: _dueDate == null
                            ? FontWeight.w400
                            : FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    if (_isEditing)
                      Icon(
                        Icons.arrow_drop_down,
                        color: context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF),
                      ),
                  ],
                ),
              ),
            ),
            if (_dateError != null) ...[
              const SizedBox(height: 6),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  'تاريخ تسليم الوظيفة مطلوب',
                  style: TextStyle(
                    color: SC.red,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 18),
            const _FieldLabel('الأولوية'),
            const SizedBox(height: 10),
            Row(
              children: widget.priorities.map((p) {
                final active = _priority == p.$1;
                return Expanded(
                  child: GestureDetector(
                    onTap: _isEditing
                        ? () => setState(() => _priority = p.$1)
                        : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(left: 8),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: active
                            ? p.$3.withValues(alpha: .12)
                            : (context.isDarkMode ? Colors.white10 : Colors.white),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: active
                              ? p.$3
                              : SC.purple.withValues(alpha: .1),
                          width: active ? 2 : 1.5,
                        ),
                        boxShadow: active
                            ? [
                                BoxShadow(
                                  color: p.$3.withValues(alpha: .2),
                                  blurRadius: 10,
                                  offset: const Offset(0, 3),
                                ),
                              ]
                            : [],
                      ),
                      child: Column(
                        children: [
                          Text(p.$2, style: const TextStyle(fontSize: 18)),
                          const SizedBox(height: 4),
                          Text(
                            p.$1,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: active
                                  ? p.$3
                                  : (context.isDarkMode ? Colors.white60 : const Color(0xFF9CA3AF)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionArea() {
    if (_isLocked) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: SC.green.withValues(alpha: .08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: SC.green.withValues(alpha: .2)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_outline_rounded, color: SC.green, size: 18),
            SizedBox(width: 8),
            Text(
              'وظيفة مكتملة — للعرض فقط',
              style: TextStyle(
                color: SC.green,
                fontWeight: FontWeight.w800,
                fontSize: 13.5,
              ),
            ),
          ],
        ),
      );
    }

    if (!_isEditing) {
      return GestureDetector(
        onTap: _enterEditMode,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [SC.purple, SC.purpleLight],
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: SC.purple.withValues(alpha: .4),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.edit_outlined, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text(
                'تعديل الوظيفة',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Row(
      children: [
        Expanded(
          flex: 2,
          child: _SubmitButton(
            onTap: _onSaveTap,
            label: 'حفظ التعديلات',
            icon: Icons.save_outlined,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: OutlinedButton(
            onPressed: _cancelEditMode,
            style: OutlinedButton.styleFrom(
              foregroundColor: context.isDarkMode ? Colors.white70 : const Color(0xFF9CA3AF),
              side: BorderSide(
                color: SC.purple.withValues(alpha: .2),
                width: 1.5,
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: const Text(
              'إلغاء',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    );
  }
}

class _ReadOnlyField extends StatelessWidget {
  final IconData icon;
  final String text;
  final int maxLines;
  const _ReadOnlyField({
    required this.icon,
    required this.text,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: context.isDarkMode ? Colors.white10 : const Color(0xFFF5F0FF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: SC.purple.withValues(alpha: context.isDarkMode ? .2 : .1),
          width: 1.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: SC.purple.withValues(alpha: .7), size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              maxLines: maxLines,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D),
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}