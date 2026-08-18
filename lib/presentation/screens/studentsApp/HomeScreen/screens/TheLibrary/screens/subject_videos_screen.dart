// subject_videos_screen.dart
import 'package:flutter/material.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/TheLibrary/data_and_theme.dart';
import 'shared_library_widgets.dart'; // استيراد العناصر المشتركة

class SubjectVideosScreen extends StatelessWidget {
  final String subjectId;
  final String subjectName;
  final Color subjectColor;
  final Color subjectBg;

  const SubjectVideosScreen({
    super.key,
    required this.subjectId,
    required this.subjectName,
    required this.subjectColor,
    required this.subjectBg,
  });

  @override
  Widget build(BuildContext context) {
    final videos = sampleVideos(subjectId);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: SectionTopBar(
          title: 'الفيديوهات',
          subtitle: subjectName,
          color: subjectColor,
          icon: Icons.play_circle_fill_rounded,
        ),
        body: videos.isEmpty
            ? EmptyState(
                icon: Icons.play_circle_fill_rounded,
                title: 'لا توجد فيديوهات بعد',
                color: subjectColor,
              )
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
                physics: const BouncingScrollPhysics(),
                itemCount: videos.length,
                itemBuilder: (context, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: _VideoCard(
                    video: videos[i],
                    subjectColor: subjectColor,
                  ),
                ),
              ),
      ),
    );
  }
}

class _VideoCard extends StatelessWidget {
  final SubjectVideo video;
  final Color subjectColor;

  const _VideoCard({required this.video, required this.subjectColor});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        onTap: () => openExternalUrl(context, video.videoUrl),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadow.soft,
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.network(
                      video.thumbnailUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Container(
                          color: subjectColor.withValues(alpha: 0.06),
                          child: Center(
                            child: SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                                color: subjectColor.withValues(alpha: 0.5),
                              ),
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) => Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              subjectColor.withValues(alpha: 0.18),
                              subjectColor.withValues(alpha: 0.06),
                            ],
                          ),
                        ),
                        child: Icon(
                          Icons.image_rounded,
                          color: subjectColor.withValues(alpha: 0.5),
                          size: 34,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black38],
                      ),
                    ),
                  ),
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.18),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: subjectColor,
                      size: 30,
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        video.duration,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(13),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(video.title, style: AppText.h2),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              const Icon(
                                Icons.person_rounded,
                                size: 12,
                                color: AppColors.subtext,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  video.instructor,
                                  style: AppText.caption,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.open_in_new_rounded,
                      size: 16,
                      color: subjectColor.withValues(alpha: 0.6),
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
