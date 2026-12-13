import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class MushafReaderScreen extends StatefulWidget {
  const MushafReaderScreen({super.key});

  @override
  State<MushafReaderScreen> createState() => _MushafReaderScreenState();
}

class _MushafReaderScreenState extends State<MushafReaderScreen> {
  static const int totalPages = 604;
  static const String pageKey = 'mushaf_last_page_hafs';
  static final Uri officialSource =
      Uri.parse('https://qurancomplex.gov.sa/mushaf-printing');
  int page = 1;
  bool loading = true;
  String? pageImagePath;

  @override
  void initState() {
    super.initState();
    _restorePage();
  }

  String _pageFileName(int number) =>
      'page_${number.toString().padLeft(3, '0')}.png';

  Future<void> _restorePage() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = (prefs.getInt(pageKey) ?? 1).clamp(1, totalPages);
    await _loadPage(saved, persist: false);
  }

  Future<void> _loadPage(int value, {bool persist = true}) async {
    final next = value.clamp(1, totalPages);
    setState(() {
      loading = true;
      page = next;
      pageImagePath = null;
    });
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/mushaf_pages/${_pageFileName(next)}');
    final exists = await file.exists();
    final prefs = await SharedPreferences.getInstance();
    if (persist) await prefs.setInt(pageKey, next);
    if (!mounted) return;
    setState(() {
      pageImagePath = exists ? file.path : null;
      loading = false;
    });
  }

  Future<void> _openOfficialSource() async {
    await launchUrl(officialSource, mode: LaunchMode.externalApplication);
  }

  Future<void> _goToPage() async {
    final controller = TextEditingController(text: '$page');
    final selected = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('الانتقال إلى صفحة'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'من 1 إلى 604',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              final value = int.tryParse(controller.text);
              if (value != null && value >= 1 && value <= totalPages) {
                Navigator.pop(context, value);
              }
            },
            child: const Text('انتقال'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (selected != null) await _loadPage(selected);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('مصحف المدينة — حفص'),
      actions: [
        IconButton(
          tooltip: 'انتقال إلى صفحة',
          onPressed: loading ? null : _goToPage,
          icon: const Icon(Icons.find_in_page_outlined),
        ),
      ],
    ),
    body: loading
        ? const Center(child: CircularProgressIndicator())
        : Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('الصفحة $page من $totalPages',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                    TextButton.icon(
                      onPressed: _goToPage,
                      icon: const Icon(Icons.input),
                      label: const Text('رقم الصفحة'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onHorizontalDragEnd: (details) {
                    final velocity = details.primaryVelocity ?? 0;
                    // In RTL, swipe left advances to the next numbered page.
                    if (velocity < -250 && page < totalPages) {
                      _loadPage(page + 1);
                    } else if (velocity > 250 && page > 1) {
                      _loadPage(page - 1);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFDF5),
                      border: Border.all(color: const Color(0xFFD8B45A), width: 1.4),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: pageImagePath != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: InteractiveViewer(
                              minScale: 1,
                              maxScale: 4,
                              child: Image.file(
                                File(pageImagePath!),
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => _missingPage(),
                              ),
                            ),
                          )
                        : _missingPage(),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: page > 1 ? () => _loadPage(page - 1) : null,
                        icon: const Icon(Icons.chevron_right),
                        label: const Text('السابقة'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: page < totalPages ? () => _loadPage(page + 1) : null,
                        icon: const Icon(Icons.chevron_left),
                        label: const Text('التالية'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
  );

  Widget _missingPage() => Padding(
    padding: const EdgeInsets.all(22),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.menu_book_rounded,
          size: 58, color: Color(0xFF174638)),
        const SizedBox(height: 18),
        const Text('مصحف المدينة النبوية',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,
            color: Color(0xFF174638))),
        const SizedBox(height: 8),
        const Text('رواية حفص عن عاصم',
          style: TextStyle(fontSize: 16, color: Colors.black87)),
        const SizedBox(height: 20),
        Text('الصفحة $page',
          style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        const Text(
          'لم تُثبت صورة هذه الصفحة على الجهاز بعد. يدعم القارئ عرض صور الصفحات الرسمية عند تجهيزها ووضعها في مجلد المصحف المحلي. لا نعرض نصاً قرآنياً بديلاً غير موثّق.',
          textAlign: TextAlign.center,
          style: TextStyle(height: 1.55, color: Colors.black54),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: _openOfficialSource,
          icon: const Icon(Icons.open_in_new),
          label: const Text('فتح النسخة الرقمية الرسمية'),
        ),
      ],
    ),
  );
}
