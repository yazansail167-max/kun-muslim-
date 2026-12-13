import 'dart:io';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'recitations_screen.dart';
import 'mushaf_reader_screen.dart';

class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  static final Uri androidOfficialApp = Uri.parse(
    'https://play.google.com/store/apps/details?id=sa.QuranComplex.QuranHafs',
  );
  static final Uri iosOfficialApp = Uri.parse(
    'https://apps.apple.com/app/id1616321992',
  );
  static final Uri officialFonts = Uri.parse(
    'https://qurancomplex.gov.sa/fonts',
  );
  static final Uri officialDigitalMushaf = Uri.parse(
    'https://qurancomplex.gov.sa/mushaf-printing',
  );

  Future<void> _open(BuildContext context, Uri uri) async {
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذر فتح الرابط. تحقق من اتصال الإنترنت.')),
      );
    }
  }

  Future<void> _openOfficialApp(BuildContext context) async {
    // Open the official store listing for the user's platform.
    final uri = Platform.isIOS ? iosOfficialApp : androidOfficialApp;
    await _open(context, uri);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('القرآن الكريم')),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF123D32),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.menu_book_rounded, color: Color(0xFFD8B45A), size: 38),
              SizedBox(height: 10),
              Text('مصحف المدينة النبوية',
                style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text(
                'نعتمد مصحف المدينة برواية حفص عن عاصم مرجعاً للمصحف. '
                'سيُعرض المصحف صفحةً صفحة داخل التطبيق بعد تحويل النسخة الرقمية الرسمية إلى صيغة مناسبة للهواتف واختبار مطابقتها.',
                style: TextStyle(color: Colors.white70, height: 1.5),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: ListTile(
            leading: const Icon(Icons.menu_book_rounded),
            title: const Text('افتح قارئ المصحف'),
            subtitle: const Text('604 صفحات — حفظ موضع القراءة والتنقل'),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MushafReaderScreen()),
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.verified_outlined),
            title: const Text('تطبيق مصحف المدينة الرسمي'),
            subtitle: const Text('النص بالرسم العثماني، صفحات المصحف، والتلاوات والتنزيل داخل التطبيق الرسمي'),
            trailing: const Icon(Icons.open_in_new),
            onTap: () => _openOfficialApp(context),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.picture_as_pdf_outlined),
            title: const Text('النسخة الرقمية الكاملة لمصحف المدينة'),
            subtitle: const Text('نسخة حفص الرسمية بصيغة متجهات — صفحة التحميل من المجمع'),
            trailing: const Icon(Icons.open_in_new),
            onTap: () => _open(context, officialDigitalMushaf),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.text_fields),
            title: const Text('خطوط مجمع الملك فهد'),
            subtitle: const Text('صفحة الخطوط الحاسوبية الرسمية، ومنها خطوط المصحف'),
            trailing: const Icon(Icons.open_in_new),
            onTap: () => _open(context, officialFonts),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: const Icon(Icons.headphones),
            title: const Text('القراء والتلاوات'),
            subtitle: const Text('قائمة القراء ومشغل التلاوات في كُن مسلم'),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RecitationsScreen()),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'تنبيه توثيقي: بوابة المجمع تعرض منصة المطورين وقسم التلاوات على أنهما قادمان. '
          'لذلك لا ننسخ نص المصحف أو ملفات الصوت من التطبيق الرسمي ولا ندّعي وجود API غير متاح. '
          'سيُفعّل العرض المدمج بعد الحصول على حزمة بيانات/إذن رسمي والتحقق من الرسم والضبط.',
          style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.5),
        ),
      ],
    ),
  );
}
