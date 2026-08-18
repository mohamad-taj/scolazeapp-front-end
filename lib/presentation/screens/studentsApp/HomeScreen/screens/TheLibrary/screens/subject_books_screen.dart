// subject_books_screen.dart
import 'package:flutter/material.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/TheLibrary/data_and_theme.dart';
import 'shared_library_widgets.dart'; // استيراد العناصر المشتركة

class SubjectBooksScreen extends StatelessWidget {
  final String subjectId;
  final String subjectName;
  final Color subjectColor;
  final Color subjectBg;

  const SubjectBooksScreen({
    super.key,
    required this.subjectId,
    required this.subjectName,
    required this.subjectColor,
    required this.subjectBg,
  });

  @override
  Widget build(BuildContext context) {
    final books = sampleBooks(subjectId, subjectName);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: SectionTopBar(
          title: 'الكتب',
          subtitle: subjectName,
          color: subjectColor,
          icon: Icons.menu_book_rounded,
        ),
        body: books.isEmpty
            ? EmptyState(
                icon: Icons.menu_book_rounded,
                title: 'لا توجد كتب بعد',
                color: subjectColor,
              )
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
                physics: const BouncingScrollPhysics(),
                itemCount: books.length,
                itemBuilder: (context, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 13),
                  child: _BookCard(
                    book: books[i],
                    subjectColor: subjectColor,
                    subjectBg: subjectBg,
                  ),
                ),
              ),
      ),
    );
  }
}

class _BookCard extends StatelessWidget {
  final SubjectBook book;
  final Color subjectColor;
  final Color subjectBg;

  const _BookCard({
    required this.book,
    required this.subjectColor,
    required this.subjectBg,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: () => openExternalUrl(context, book.pdfUrl),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadow.soft,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 58,
                height: 78,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      subjectColor,
                      Color.lerp(subjectColor, Colors.black, 0.25)!,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: AppShadow.colored(subjectColor, alpha: 0.25),
                ),
                child: const Center(
                  child: Icon(
                    Icons.menu_book_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.h2,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      book.author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.caption,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        CountChip(
                          label: book.pagesLabel,
                          color: subjectColor,
                          icon: Icons.description_outlined,
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: subjectColor,
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.visibility_rounded,
                                size: 13,
                                color: Colors.white,
                              ),
                              SizedBox(width: 5),
                              Text(
                                'قراءة',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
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
      ),
    );
  }
}
