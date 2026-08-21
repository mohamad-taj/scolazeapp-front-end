import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/teacher_controllers/my_students_controller.dart';
import '../../../models/teacher_models/my_students_model.dart';

class SColors {
  static const purple = Color(0xFF7C3AED);
  static const purpleDark = Color(0xFF5B21B6);
  static const purpleMid = Color(0xFF6D28D9);
  static const purpleLight = Color(0xFFA855F7);
  static const purplePale = Color(0xFFEDE9FE);
  static const teal = Color(0xFF0891B2);
  static const orange = Color(0xFFD97706);
  static const green = Color(0xFF10B981);
  static const red = Color(0xFFEF4444);
}

// -------------------------------------------------------------------
// الشاشة الأولى: قائمة الشعب
// -------------------------------------------------------------------
class MyStudentsScreen extends StatefulWidget {
  const MyStudentsScreen({super.key});
  @override
  State<MyStudentsScreen> createState() => _MyStudentsScreenState();
}

class _MyStudentsScreenState extends State<MyStudentsScreen> {
  final MyStudentsController _controller = Get.put(MyStudentsController());
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        body: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Obx(() {
                if (_controller.isSectionsLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(color: SColors.purple),
                  );
                }

                if (_controller.sectionsErrorMessage.isNotEmpty) {
                  return Center(
                    child: Text(
                      _controller.sectionsErrorMessage.value,
                      style: const TextStyle(color: SColors.orange),
                    ),
                  );
                }

                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 30),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 22),
                      _buildStatsRow(),
                      const SizedBox(height: 16),
                      _buildSearchBar(context),
                      const SizedBox(height: 16),
                      _buildSectionTitle(context, 'الصفوف والشعب'),
                      const SizedBox(height: 4),
                      _buildClassGrid(),
                    ],
                  ),
                );
              }),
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
          begin: Alignment.bottomCenter,
          colors: [Color(0xFF6E0CAA), Color(0xFF8E22DB)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
          child: Column(
            children: [
              const Center(
                child: Text(
                  'طلابي',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(
                          () => Text(
                            'أ. ${_controller.teacherName.value}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'الشعب المسندة إليك',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: .75),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .15),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: .2),
                        width: 1.5,
                      ),
                    ),
                    child: const Center(
                      child: Text('👨‍🏫', style: TextStyle(fontSize: 24)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: '🏫',
            value: _controller.allSections.length.toString(),
            label: 'الصفوف',
            gradient: const [SColors.purple, SColors.purpleLight],
          ),
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.isDarkMode
              ? Colors.white12
              : SColors.purple.withValues(alpha: .1),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: SColors.purple.withValues(
              alpha: context.isDarkMode ? .15 : .06,
            ),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        textDirection: TextDirection.rtl,
        onChanged: (v) => _controller.searchSections(v.trim()),
        style: TextStyle(
          fontSize: 14,
          color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D),
        ),
        decoration: InputDecoration(
          hintText: 'ابحث عن صف أو شعبة...',
          hintStyle: TextStyle(
            color: context.isDarkMode
                ? Colors.white54
                : const Color(0xFF9CA3AF),
            fontSize: 14,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: context.isDarkMode
                ? Colors.white54
                : const Color(0xFF9CA3AF),
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [SColors.purple, SColors.purpleLight],
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D),
          ),
        ),
      ],
    );
  }

  Widget _buildClassGrid() {
    final list = _controller.filteredSections;
    if (list.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Text('لا توجد نتائج'),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.88,
      ),
      itemCount: list.length,
      itemBuilder: (ctx, i) => _ClassCard(
        section: list[i],
        index: i,
        onTap: () => Navigator.push(
          ctx,
          MaterialPageRoute(
            builder: (_) => StudentsListScreen(sectionInfo: list[i]),
          ),
        ),
      ),
    );
  }
}

class _ClassCard extends StatelessWidget {
  final StudentSectionModel section;
  final int index;
  final VoidCallback onTap;
  const _ClassCard({
    required this.section,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = [
      SColors.purple,
      SColors.teal,
      SColors.green,
      SColors.orange,
      const Color(0xFFEC4899),
      SColors.red,
    ];
    final color = colors[index % colors.length];
    final icons = ['🔬', '⚗️', '📐', '📚', '🎓', '✏️'];
    final icon = icons[index % icons.length];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: context.theme.cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: context.isDarkMode
                ? Colors.white12
                : SColors.purple.withValues(alpha: .07),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: SColors.purple.withValues(
                alpha: context.isDarkMode ? .15 : .1,
              ),
              blurRadius: 24,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 4,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withValues(alpha: .6)],
                ),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(18),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: color.withValues(
                        alpha: context.isDarkMode ? .2 : .1,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(icon, style: const TextStyle(fontSize: 22)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    section.subject,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: context.isDarkMode
                          ? Colors.white
                          : const Color(0xFF1F0A3D),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    section.sectionName,
                    style: TextStyle(
                      fontSize: 12,
                      color: context.isDarkMode
                          ? Colors.white60
                          : const Color(0xFF9CA3AF),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [color, color.withValues(alpha: .7)],
                            begin: Alignment.topRight,
                            end: Alignment.bottomLeft,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String icon, value, label;
  final List<Color> gradient;
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 8),
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.isDarkMode
              ? Colors.white12
              : SColors.purple.withValues(alpha: .06),
        ),
        boxShadow: [
          BoxShadow(
            color: SColors.purple.withValues(
              alpha: context.isDarkMode ? .15 : .1,
            ),
            blurRadius: 24,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Center(
            child: Container(
              height: 3,
              width: 40,
              margin: const EdgeInsets.only(bottom: 9),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: gradient),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Text(icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: gradient[0],
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: context.isDarkMode
                  ? Colors.white60
                  : const Color(0xFF9CA3AF),
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------------
// الشاشة الثانية: أسماء الطلاب
// -------------------------------------------------------------------
class StudentsListScreen extends StatefulWidget {
  final StudentSectionModel sectionInfo;
  const StudentsListScreen({super.key, required this.sectionInfo});
  @override
  State<StudentsListScreen> createState() => _StudentsListScreenState();
}

class _StudentsListScreenState extends State<StudentsListScreen> {
  final MyStudentsController _controller = Get.find<MyStudentsController>();
  String _search = '';
  final Set<int> _selectedIndices = {};
  bool _selectionMode = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.fetchSectionStudents(widget.sectionInfo.sectionId);
    });
  }

  List<RealStudentModel> get _filtered {
    var list = _controller.sectionStudents.toList();
    list.sort((a, b) => a.name.compareTo(b.name));
    if (_search.isNotEmpty) {
      list = list.where((s) => s.name.contains(_search)).toList();
    }
    return list;
  }

  void _toggleSelection(int index) {
    setState(() {
      if (_selectedIndices.contains(index)) {
        _selectedIndices.remove(index);
        if (_selectedIndices.isEmpty) _selectionMode = false;
      } else {
        _selectedIndices.add(index);
        _selectionMode = true;
      }
    });
  }

  void _selectAll() {
    setState(() {
      _selectedIndices.clear();
      for (int i = 0; i < _filtered.length; i++) {
        _selectedIndices.add(i);
      }
      _selectionMode = true;
    });
  }

  void _clearSelection() {
    setState(() {
      _selectedIndices.clear();
      _selectionMode = false;
    });
  }

  void _openStudentSheet(BuildContext context, RealStudentModel student) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _StudentBottomSheet(
        student: student,
        className: widget.sectionInfo.sectionName,
      ),
    );
  }

  void _openBulkMessageSheet(BuildContext context) {
    final selected = _selectedIndices.map((i) => _filtered[i]).toList();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _BulkMessageSheet(students: selected),
    ).then((_) => _clearSelection());
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        body: Obx(() {
          final filtered = _filtered;
          final allSelected =
              _selectedIndices.length == filtered.length && filtered.isNotEmpty;

          return Column(
            children: [
              _buildHeader(context, allSelected),
              Expanded(
                child: _controller.isStudentsLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(color: SColors.purple),
                      )
                    : _controller.studentsErrorMessage.isNotEmpty
                    ? Center(
                        child: Text(
                          _controller.studentsErrorMessage.value,
                          style: const TextStyle(color: SColors.red),
                        ),
                      )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 22),
                            _buildStudentCount(context),
                            const SizedBox(height: 16),
                            _buildSearchBar(context),
                            const SizedBox(height: 16),
                            _buildSectionTitle(context, 'أسماء الطلاب'),
                            const SizedBox(height: 4),
                            _buildStudentsList(context, filtered),
                          ],
                        ),
                      ),
              ),
            ],
          );
        }),
        floatingActionButton: _selectionMode
            ? _buildBulkMessageFAB(context)
            : null,
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool allSelected) {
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
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: .15),
                        ),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.arrow_back_ios_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                  const Text(
                    'قائمة الطلاب',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (allSelected) {
                        _clearSelection();
                      } else {
                        _selectAll();
                      }
                    },
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: allSelected
                            ? Colors.white.withValues(alpha: .35)
                            : Colors.white.withValues(alpha: .15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: .25),
                        ),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.checklist_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .18),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: .25),
                        width: 1.5,
                      ),
                    ),
                    child: const Center(
                      child: Text('🏫', style: TextStyle(fontSize: 26)),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.sectionInfo.sectionName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${widget.sectionInfo.subject} — ${_controller.sectionStudents.length} طالب',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: .75),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStudentCount(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.isDarkMode
              ? Colors.white12
              : SColors.purple.withValues(alpha: .06),
        ),
        boxShadow: [
          BoxShadow(
            color: SColors.purple.withValues(
              alpha: context.isDarkMode ? .15 : .1,
            ),
            blurRadius: 24,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [SColors.purple, SColors.purpleLight],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text('👨‍🎓', style: TextStyle(fontSize: 20)),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_controller.sectionStudents.length} طالب',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: SColors.purple,
                ),
              ),
              Text(
                'إجمالي الطلاب في هذا الصف',
                style: TextStyle(
                  fontSize: 12,
                  color: context.isDarkMode
                      ? Colors.white60
                      : const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
          if (_selectionMode) ...[
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: context.isDarkMode
                    ? const Color(0xFF3B1F6E)
                    : SColors.purplePale,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'تم التحديد',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: SColors.purple,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.isDarkMode
              ? Colors.white12
              : SColors.purple.withValues(alpha: .1),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: SColors.purple.withValues(
              alpha: context.isDarkMode ? .15 : .06,
            ),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        textDirection: TextDirection.rtl,
        onChanged: (v) => setState(() {
          _search = v.trim();
          _selectedIndices.clear();
          _selectionMode = false;
        }),
        style: TextStyle(
          fontSize: 14,
          color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D),
        ),
        decoration: InputDecoration(
          hintText: 'ابحث عن طالب...',
          hintStyle: TextStyle(
            color: context.isDarkMode
                ? Colors.white54
                : const Color(0xFF9CA3AF),
            fontSize: 14,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: context.isDarkMode
                ? Colors.white54
                : const Color(0xFF9CA3AF),
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [SColors.purple, SColors.purpleLight],
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: context.isDarkMode ? Colors.white : const Color(0xFF1F0A3D),
          ),
        ),
      ],
    );
  }

  Widget _buildStudentsList(BuildContext context, List<RealStudentModel> list) {
    if (list.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: [
              const Text('🔍', style: TextStyle(fontSize: 48)),
              const SizedBox(height: 12),
              Text(
                'لا توجد نتائج',
                style: TextStyle(
                  color: context.isDarkMode
                      ? Colors.white60
                      : const Color(0xFF9CA3AF),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      );
    }
    return Column(
      children: list.asMap().entries.map((e) {
        final isSelected = _selectedIndices.contains(e.key);
        return _StudentItem(
          student: e.value,
          index: e.key,
          className: widget.sectionInfo.sectionName,
          isSelected: isSelected,
          selectionMode: _selectionMode,
          onTap: () {
            if (_selectionMode) {
              _toggleSelection(e.key);
            } else {
              _openStudentSheet(context, e.value);
            }
          },
          onLongPress: () => _toggleSelection(e.key),
        );
      }).toList(),
    );
  }

  Widget _buildBulkMessageFAB(BuildContext context) {
    return GestureDetector(
      onTap: () => _openBulkMessageSheet(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [SColors.purple, SColors.purpleLight],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: SColors.purple.withValues(alpha: .4),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.message_rounded, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text(
              'رسالة جماعية (${_selectedIndices.length})',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StudentItem extends StatelessWidget {
  final RealStudentModel student;
  final int index;
  final String className;
  final bool isSelected;
  final bool selectionMode;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const _StudentItem({
    required this.student,
    required this.index,
    required this.className,
    required this.isSelected,
    required this.selectionMode,
    required this.onTap,
    required this.onLongPress,
  });

  static const _avatarColors = [
    [Color(0xFFF3F0FF), SColors.purple],
    [Color(0xFFE0F2FE), SColors.teal],
    [Color(0xFFDCFCE7), SColors.green],
    [Color(0xFFFEF3C7), SColors.orange],
    [Color(0xFFFCE7F3), Color(0xFFEC4899)],
    [Color(0xFFFEE2E2), SColors.red],
  ];

  String _initials() {
    if (student.name.isEmpty) return 'ط';
    final parts = student.name.trim().split(' ');
    return '${parts[0][0]}${parts.length > 1 ? parts[1][0] : ''}';
  }

  @override
  Widget build(BuildContext context) {
    final ac = _avatarColors[index % _avatarColors.length];
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected
              ? SColors.purple.withValues(alpha: context.isDarkMode ? .2 : .07)
              : context.theme.cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? SColors.purple.withValues(alpha: .5)
                : (context.isDarkMode
                      ? Colors.white12
                      : SColors.purple.withValues(alpha: .06)),
            width: isSelected ? 1.8 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: SColors.purple.withValues(
                alpha: context.isDarkMode ? .15 : .08,
              ),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isSelected
                    ? SColors.purplePale
                    : (context.isDarkMode ? Colors.white10 : ac[0]),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: isSelected
                    ? const Icon(
                        Icons.check_rounded,
                        color: SColors.purple,
                        size: 22,
                      )
                    : Text(
                        _initials(),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: context.isDarkMode ? Colors.white : ac[1],
                        ),
                      ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    student.name,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: isSelected
                          ? SColors.purple
                          : (context.isDarkMode
                                ? Colors.white
                                : const Color(0xFF1F0A3D)),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    className,
                    style: TextStyle(
                      fontSize: 11,
                      color: context.isDarkMode
                          ? Colors.white60
                          : const Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
            ),
            if (!selectionMode)
              Icon(
                Icons.chevron_left_rounded,
                color: context.isDarkMode
                    ? Colors.white60
                    : const Color(0xFF9CA3AF),
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}

class _StudentBottomSheet extends StatelessWidget {
  final RealStudentModel student;
  final String className;
  const _StudentBottomSheet({required this.student, required this.className});

  String _initials() {
    if (student.name.isEmpty) return 'ط';
    final parts = student.name.trim().split(' ');
    return '${parts[0][0]}${parts.length > 1 ? parts[1][0] : ''}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(
        24,
        20,
        24,
        MediaQuery.of(context).viewInsets.bottom + 28,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: context.isDarkMode ? Colors.white24 : SColors.purplePale,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [SColors.purple, SColors.purpleLight],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                _initials(),
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            student.name,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: context.isDarkMode
                  ? Colors.white
                  : const Color(0xFF1F0A3D),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: context.isDarkMode
                  ? const Color(0xFF3B1F6E)
                  : SColors.purplePale,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              className,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: SColors.purple,
              ),
            ),
          ),
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) =>
                      _MessageSheet(recipients: [student], isBulk: false),
                );
              },
              icon: const Icon(Icons.message_rounded, size: 18),
              label: const Text(
                'التواصل مع الأهل',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: SColors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) => _SentMessagesSheet(student: student),
                );
              },
              icon: const Icon(Icons.inbox_rounded, size: 18),
              label: const Text(
                'الرسائل المرسلة',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: SColors.purple,
                side: const BorderSide(color: SColors.purple, width: 1.5),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BulkMessageSheet extends StatelessWidget {
  final List<RealStudentModel> students;
  const _BulkMessageSheet({required this.students});
  @override
  Widget build(BuildContext context) {
    return _MessageSheet(recipients: students, isBulk: true);
  }
}

class _MessageSheet extends StatefulWidget {
  final List<RealStudentModel> recipients;
  final bool isBulk;
  const _MessageSheet({required this.recipients, required this.isBulk});
  @override
  State<_MessageSheet> createState() => _MessageSheetState();
}

class _MessageSheetState extends State<_MessageSheet> {
  final _headController = TextEditingController();
  final _contentController = TextEditingController();
  final MyStudentsController _apiController = Get.find<MyStudentsController>();
  bool _sent = false;
  String? _errorText; // لإظهار رسالة تنبيه إذا نسي كتابة العنوان أو النص

  @override
  void dispose() {
    _headController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final head = _headController.text.trim();
    final content = _contentController.text.trim();

    if (head.isEmpty || content.isEmpty) {
      setState(() => _errorText = 'يرجى تعبئة عنوان ومحتوى الرسالة أولاً');
      return;
    }
    setState(() => _errorText = null);

    bool success;
    if (widget.isBulk) {
      final ids = widget.recipients.map((e) => e.studentId).toList();
      success = await _apiController.sendBulkMessages(ids, head, content);
    } else {
      success = await _apiController.sendMessage(
        widget.recipients.first.studentId,
        head,
        content,
      );
    }

    if (success) {
      setState(() => _sent = true);
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) Navigator.pop(context);
      });
    } else {
      Get.snackbar(
        'خطأ',
        'فشل في إرسال الرسالة',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final recipientLabel = widget.isBulk
        ? '${widget.recipients.length} طلاب'
        : widget.recipients.first.name;

    return Container(
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(
        24,
        20,
        24,
        MediaQuery.of(context).viewInsets.bottom + 28,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: context.isDarkMode ? Colors.white24 : SColors.purplePale,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [SColors.purple, SColors.purpleLight],
                  ),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Center(
                  child: Icon(
                    Icons.message_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'رسالة للأهل',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: context.isDarkMode
                            ? Colors.white
                            : const Color(0xFF1F0A3D),
                      ),
                    ),
                    Text(
                      widget.isBulk
                          ? 'إلى أهالي $recipientLabel'
                          : 'إلى أهل $recipientLabel',
                      style: TextStyle(
                        fontSize: 12,
                        color: context.isDarkMode
                            ? Colors.white60
                            : const Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (widget.isBulk) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: context.isDarkMode
                    ? Colors.white10
                    : const Color(0xFFF5F0FF),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: SColors.purple.withValues(alpha: .1)),
              ),
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                children: widget.recipients.map((s) {
                  final parts = s.name.trim().split(' ');
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: context.isDarkMode
                          ? const Color(0xFF3B1F6E)
                          : SColors.purplePale,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      parts.first,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: SColors.purple,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
          const SizedBox(height: 16),
          if (!_sent) ...[
            // حقل العنوان الجديد (Head)
            Container(
              decoration: BoxDecoration(
                color: context.isDarkMode
                    ? Colors.white10
                    : const Color(0xFFF5F0FF),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _errorText != null && _headController.text.isEmpty
                      ? SColors.red
                      : SColors.purple.withValues(alpha: .15),
                  width: 1.5,
                ),
              ),
              child: TextField(
                controller: _headController,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: context.isDarkMode
                      ? Colors.white
                      : const Color(0xFF1F0A3D),
                ),
                decoration: InputDecoration(
                  hintText: 'عنوان الرسالة...',
                  hintStyle: TextStyle(
                    color: context.isDarkMode
                        ? Colors.white54
                        : const Color(0xFF9CA3AF),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(14),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // حقل المحتوى المتعدد الأسطر (Content)
            Container(
              decoration: BoxDecoration(
                color: context.isDarkMode
                    ? Colors.white10
                    : const Color(0xFFF5F0FF),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _errorText != null && _contentController.text.isEmpty
                      ? SColors.red
                      : SColors.purple.withValues(alpha: .15),
                  width: 1.5,
                ),
              ),
              child: TextField(
                controller: _contentController,
                textDirection: TextDirection.rtl,
                maxLines: 4,
                minLines: 3,
                style: TextStyle(
                  fontSize: 14,
                  color: context.isDarkMode
                      ? Colors.white
                      : const Color(0xFF1F0A3D),
                ),
                decoration: InputDecoration(
                  hintText: 'اكتب نص رسالتك هنا...',
                  hintStyle: TextStyle(
                    color: context.isDarkMode
                        ? Colors.white54
                        : const Color(0xFF9CA3AF),
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(14),
                ),
              ),
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  _errorText!,
                  style: const TextStyle(
                    color: SColors.red,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16),
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _apiController.isSending.value ? null : _send,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SColors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: _apiController.isSending.value
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.send_rounded, size: 18),
                            SizedBox(width: 8),
                            Text(
                              'إرسال الرسالة',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ] else ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: BoxDecoration(
                color: const Color(0xFFDCFCE7),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Text('✅', style: TextStyle(fontSize: 36)),
                  SizedBox(height: 10),
                  Text(
                    'تم إرسال الرسالة بنجاح!',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: SColors.green,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'ستصل الرسالة إلى قسم الأهل',
                    style: TextStyle(fontSize: 12, color: Color(0xFF9CA3AF)),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SentMessagesSheet extends StatefulWidget {
  final RealStudentModel student;
  const _SentMessagesSheet({required this.student});

  @override
  State<_SentMessagesSheet> createState() => _SentMessagesSheetState();
}

class _SentMessagesSheetState extends State<_SentMessagesSheet> {
  final MyStudentsController _apiController = Get.find<MyStudentsController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _apiController.fetchStudentMessages(widget.student.studentId);
    });
  }

  String _initials() {
    if (widget.student.name.isEmpty) return 'ط';
    final parts = widget.student.name.trim().split(' ');
    return '${parts[0][0]}${parts.length > 1 ? parts[1][0] : ''}';
  }

  String _formatDate(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 1) return 'الآن';
    if (diff.inMinutes < 60) return 'منذ ${diff.inMinutes} دقيقة';
    if (diff.inHours < 24) return 'منذ ${diff.inHours} ساعة';
    return '${dt.year}/${dt.month}/${dt.day}';
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        decoration: BoxDecoration(
          color: context.theme.cardColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.75,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: context.isDarkMode
                      ? Colors.white24
                      : SColors.purplePale,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [SColors.purple, SColors.purpleLight],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        _initials(),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'الرسائل المرسلة',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: context.isDarkMode
                                ? Colors.white
                                : const Color(0xFF1F0A3D),
                          ),
                        ),
                        Text(
                          widget.student.name,
                          style: TextStyle(
                            fontSize: 12,
                            color: context.isDarkMode
                                ? Colors.white60
                                : const Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Divider(
              height: 1,
              color: context.isDarkMode ? Colors.white12 : SColors.purplePale,
            ),
            const SizedBox(height: 8),
            Obx(() {
              if (_apiController.isMessagesLoading.value) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 48),
                  child: Center(
                    child: CircularProgressIndicator(color: SColors.purple),
                  ),
                );
              }

              final messages = _apiController.sentMessages;

              if (messages.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  child: Column(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: context.isDarkMode
                              ? Colors.white10
                              : SColors.purplePale,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Center(
                          child: Text('📭', style: TextStyle(fontSize: 30)),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'لا توجد رسائل بعد',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: context.isDarkMode
                              ? Colors.white
                              : const Color(0xFF1F0A3D),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'لم يتم إرسال أي رسالة لأهل هذا الطالب',
                        style: TextStyle(
                          fontSize: 12,
                          color: context.isDarkMode
                              ? Colors.white60
                              : const Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return Flexible(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
                  shrinkWrap: true,
                  itemCount: messages.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    final isFirst = index == 0;
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isFirst
                            ? (context.isDarkMode
                                  ? const Color(0xFF3B1F6E)
                                  : SColors.purplePale)
                            : (context.isDarkMode
                                  ? Colors.white10
                                  : const Color(0xFFF5F0FF)),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isFirst
                              ? SColors.purple.withValues(alpha: .2)
                              : (context.isDarkMode
                                    ? Colors.white12
                                    : SColors.purple.withValues(alpha: .06)),
                          width: isFirst ? 1.5 : 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: isFirst
                                      ? SColors.purple
                                      : (context.isDarkMode
                                            ? Colors.white10
                                            : SColors.purplePale),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.message_rounded,
                                    size: 14,
                                    color: isFirst
                                        ? Colors.white
                                        : SColors.purple,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              if (isFirst)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: SColors.purple,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Text(
                                    'الأحدث',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              const Spacer(),
                              Row(
                                children: [
                                  Icon(
                                    Icons.access_time_rounded,
                                    size: 11,
                                    color:
                                        (context.isDarkMode
                                                ? Colors.white60
                                                : const Color(0xFF9CA3AF))
                                            .withValues(alpha: .7),
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    _formatDate(msg.sentAt),
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: context.isDarkMode
                                          ? Colors.white60
                                          : const Color(0xFF9CA3AF),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          // إضافة عرض العنوان بشكل بارز في الرسالة السابقة
                          Text(
                            msg.head,
                            style: TextStyle(
                              fontSize: 14,
                              color: isFirst
                                  ? (context.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF1F0A3D))
                                  : (context.isDarkMode
                                        ? Colors.white70
                                        : const Color(
                                            0xFF1F0A3D,
                                          ).withValues(alpha: .85)),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            msg.content,
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.5,
                              color: isFirst
                                  ? (context.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF1F0A3D))
                                  : (context.isDarkMode
                                        ? Colors.white70
                                        : const Color(
                                            0xFF1F0A3D,
                                          ).withValues(alpha: .85)),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: const [
                              Icon(
                                Icons.check_circle_rounded,
                                size: 13,
                                color: SColors.green,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'تم الإرسال',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: SColors.green,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
