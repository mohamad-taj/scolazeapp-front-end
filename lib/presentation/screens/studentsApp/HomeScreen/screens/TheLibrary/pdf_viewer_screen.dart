import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'data_and_theme.dart';

// ═══════════════════════════════════════════════════════════════════════════
// pdf_viewer_screen.dart
// شاشة عارض PDF داخل التطبيق (بدون فتح متصفح خارجي).
// تدعم روابط PDF عن بُعد عبر SfPdfViewer.network.
// ═══════════════════════════════════════════════════════════════════════════
class InAppPdfViewerScreen extends StatefulWidget {
  final String pdfUrl;
  final String title;

  const InAppPdfViewerScreen({
    super.key,
    required this.pdfUrl,
    required this.title,
  });

  @override
  State<InAppPdfViewerScreen> createState() => _InAppPdfViewerScreenState();
}

class _InAppPdfViewerScreenState extends State<InAppPdfViewerScreen> {
  final PdfViewerController _pdfController = PdfViewerController();
  bool _isLoading = true;
  bool _hasError = false;
  int _currentPage = 1;
  int _totalPages = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ink,
      appBar: AppBar(
        backgroundColor: AppColors.ink,
        foregroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: Text(
          widget.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.h2.copyWith(color: Colors.white),
        ),
        actions: [
          if (!_hasError && _totalPages > 0)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Center(
                child: Text(
                  '$_currentPage / $_totalPages',
                  style: AppText.caption.copyWith(
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: _hasError ? _buildErrorState() : _buildViewer(),
    );
  }

  Widget _buildViewer() {
    return Stack(
      children: [
        SfPdfViewer.network(
          widget.pdfUrl,
          controller: _pdfController,
          canShowScrollHead: true,
          canShowScrollStatus: true,
          enableDoubleTapZooming: true,
          onDocumentLoaded: (details) {
            setState(() {
              _isLoading = false;
              _totalPages = details.document.pages.count;
            });
          },
          onDocumentLoadFailed: (details) {
            setState(() {
              _isLoading = false;
              _hasError = true;
            });
          },
          onPageChanged: (details) {
            setState(() => _currentPage = details.newPageNumber);
          },
        ),
        if (_isLoading)
          Container(
            color: AppColors.ink,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                  const SizedBox(height: AppSpace.lg),
                  Text(
                    'جارِ تحميل الملف...',
                    style: AppText.body.copyWith(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.dangerBg.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                color: AppColors.danger,
                size: 34,
              ),
            ),
            const SizedBox(height: AppSpace.lg),
            Text(
              'تعذّر تحميل الملف',
              style: AppText.h2.copyWith(color: Colors.white),
            ),
            const SizedBox(height: AppSpace.sm),
            Text(
              'تحقق من اتصالك بالإنترنت وحاول مرة أخرى',
              textAlign: TextAlign.center,
              style: AppText.body.copyWith(color: Colors.white60),
            ),
            const SizedBox(height: AppSpace.xl),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _isLoading = true;
                  _hasError = false;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brand,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpace.xl,
                  vertical: AppSpace.md,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
              ),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }
}