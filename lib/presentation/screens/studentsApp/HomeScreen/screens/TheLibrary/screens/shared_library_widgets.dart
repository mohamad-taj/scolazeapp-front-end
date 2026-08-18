// screens.dart
import 'package:flutter/material.dart';
import 'package:scolaze/core/constants.dart';
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/TheLibrary/data_and_theme.dart'
    hide AppColors;
import 'package:scolaze/presentation/screens/studentsApp/HomeScreen/screens/TheLibrary/pdf_viewer_screen.dart';
import 'package:url_launcher/url_launcher.dart';

// ─────────────────────────────────────────────────────────────────────────
// العناصر المشتركة (Shared Widgets & Helpers)
// ─────────────────────────────────────────────────────────────────────────

class SectionTopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;

  const SectionTopBar({
    super.key,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
  });

  @override
  Size get preferredSize => const Size.fromHeight(78);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.bg,
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: 78,
      leadingWidth: 64,
      leading: Padding(
        padding: const EdgeInsets.only(right: 14, top: 8, bottom: 8),
        child: Material(
          color: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            side: const BorderSide(color: Color(0xFFE9E4FA)),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            onTap: () => Navigator.of(context).pop(),
            child: SizedBox(
              width: 42,
              height: 42,
              child: Icon(
                Icons.arrow_back_ios_rounded,
                size: 16,
                color: AppColors.ink,
              ),
            ),
          ),
        ),
      ),
      title: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Icon(icon, color: color, size: 19),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.h1,
                ),
                const SizedBox(height: 1),
                Text(subtitle, style: AppText.caption),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle = 'سيتم إضافة المحتوى قريباً، تابعنا!',
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    color.withValues(alpha: 0.14),
                    color.withValues(alpha: 0.05),
                  ],
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 42, color: color.withValues(alpha: 0.65)),
            ),
            const SizedBox(height: 20),
            Text(title, style: AppText.h2, textAlign: TextAlign.center),
            const SizedBox(height: 6),
            Text(subtitle, style: AppText.caption, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class CountChip extends StatelessWidget {
  final String label;
  final Color color;
  final IconData? icon;

  const CountChip({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> openExternalUrl(BuildContext context, String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) {
    _showErrorSnack(context, 'الرابط غير صالح');
    return;
  }

  try {
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && context.mounted) {
      _showErrorSnack(context, 'تعذّر فتح الرابط');
    }
  } catch (_) {
    if (context.mounted) {
      _showErrorSnack(context, 'تعذّر فتح الرابط');
    }
  }
}

void openPdfInApp(
  BuildContext context, {
  required String url,
  required String title,
}) {
  if (url.isEmpty) {
    _showErrorSnack(context, 'رابط الملف غير متوفر');
    return;
  }
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => InAppPdfViewerScreen(pdfUrl: url, title: title),
    ),
  );
}

void _showErrorSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.danger,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      margin: const EdgeInsets.all(16),
      content: Text(
        message,
        style: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    ),
  );
}
