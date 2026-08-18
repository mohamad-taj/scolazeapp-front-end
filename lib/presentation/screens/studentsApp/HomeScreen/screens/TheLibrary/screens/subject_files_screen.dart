// subject_files_screen.dart
import 'package:flutter/material.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/TheLibrary/data_and_theme.dart';
import 'shared_library_widgets.dart'; // استيراد العناصر المشتركة (SectionTopBar, EmptyState, إلخ)

class SubjectFilesScreen extends StatelessWidget {
  final String subjectId;
  final String subjectName;
  final Color subjectColor;
  final Color subjectBg;

  const SubjectFilesScreen({
    super.key,
    required this.subjectId,
    required this.subjectName,
    required this.subjectColor,
    required this.subjectBg,
  });

  @override
  Widget build(BuildContext context) {
    final files = sampleFiles(subjectId);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: SectionTopBar(
          title: 'ملفات مهمة',
          subtitle: subjectName,
          color: subjectColor,
          icon: Icons.insert_drive_file_rounded,
        ),
        body: files.isEmpty
            ? EmptyState(
                icon: Icons.insert_drive_file_rounded,
                title: 'لا توجد ملفات بعد',
                color: subjectColor,
              )
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
                physics: const BouncingScrollPhysics(),
                itemCount: files.length,
                itemBuilder: (context, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _FileCard(
                    file: files[i],
                    subjectBg: subjectBg,
                    subjectColor: subjectColor,
                  ),
                ),
              ),
      ),
    );
  }
}

class _FileCard extends StatelessWidget {
  final SubjectFile file;
  final Color subjectBg;
  final Color subjectColor;

  const _FileCard({
    required this.file,
    required this.subjectBg,
    required this.subjectColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: () {
          if (file.kind == FileKind.pdf) {
            openPdfInApp(context, url: file.url, title: file.title);
          } else {
            openExternalUrl(context, file.url);
          }
        },
        child: Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadow.soft,
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      subjectBg,
                      Color.lerp(subjectBg, Colors.white, 0.3)!
                    ],
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Icon(file.icon, color: subjectColor, size: 23),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      file.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.h2,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        CountChip(label: file.kindLabel, color: file.kindColor),
                        const SizedBox(width: 6),
                        Text(file.sizeLabel, style: AppText.caption),
                        const SizedBox(width: 6),
                         Text('·', style: AppText.caption),
                        const SizedBox(width: 6),
                        Text(file.date, style: AppText.caption),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: subjectColor.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
                child:
                    Icon(Icons.download_rounded, color: subjectColor, size: 19),
              ),
            ],
          ),
        ),
      ),
    );
  }
}