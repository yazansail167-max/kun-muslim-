import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_theme.dart';
import 'recitation_player_screen.dart';

class RecitationsScreen extends StatelessWidget {
  const RecitationsScreen({super.key});

  // These are source catalogue pages, not audio files bundled in the app.
  // Verify the source's current usage/attribution terms before enabling
  // in-app streaming or direct downloads in a production release.
  static final reciters = <({String name, String style, Uri source})>[
    (name: 'محمد اللحيدان', style: 'تلاوات القرآن الكريم', source: Uri.parse('https://www.mp3quran.net/ar/lhdan')),
    (name: 'ياسر الدوسري', style: 'تلاوات القرآن الكريم', source: Uri.parse('https://www.mp3quran.net/ar/yasser')),
    (name: 'عبد الرحمن السديس', style: 'ابحث عن التلاوات المتاحة', source: Uri.parse('https://www.mp3quran.net/ar')),
    (name: 'سعود الشريم', style: 'ابحث عن التلاوات المتاحة', source: Uri.parse('https://www.mp3quran.net/ar')),
    (name: 'ماهر المعيقلي', style: 'ابحث عن التلاوات المتاحة', source: Uri.parse('https://www.mp3quran.net/ar')),
    (name: 'مشاري العفاسي', style: 'ابحث عن التلاوات المتاحة', source: Uri.parse('https://www.mp3quran.net/ar')),
    (name: 'عبد الباسط عبد الصمد', style: 'ابحث عن التلاوات المتاحة', source: Uri.parse('https://www.mp3quran.net/ar')),
    (name: 'محمود خليل الحصري', style: 'ابحث عن التلاوات المتاحة', source: Uri.parse('https://www.mp3quran.net/ar')),
    (name: 'هاني الرفاعي', style: 'ابحث عن التلاوات المتاحة', source: Uri.parse('https://www.mp3quran.net/ar')),
    (name: 'فارس عباد', style: 'ابحث عن التلاوات المتاحة', source: Uri.parse('https://www.mp3quran.net/ar')),
  ];

  Future<void> _openSource(BuildContext context, Uri uri) async {
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذر فتح مصدر التلاوات. تحقق من اتصال الإنترنت.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('القراء والتلاوات')),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppTheme.forest,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.headphones, color: AppTheme.gold, size: 36),
              SizedBox(height: 8),
              Text('استمع إلى القرآن الكريم', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text('التلاوات تُفتح من مصدرها عبر الإنترنت، ولا تُخزّن ملفات الصوت داخل حزمة التطبيق.',
                style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...reciters.map((reciter) => Card(
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: AppTheme.forest,
              child: Icon(Icons.person, color: AppTheme.gold),
            ),
            title: Text(reciter.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(reciter.style),
            trailing: const Icon(Icons.chevron_left, color: AppTheme.forest),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => RecitationPlayerScreen(reciter: reciter.name),
            )),
          ),
        )),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => _openSource(context, Uri.parse('https://www.mp3quran.net/ar')),
          icon: const Icon(Icons.open_in_new),
          label: const Text('فتح مكتبة التلاوات الأصلية'),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => _openSource(
            context,
            Uri.parse('https://audio.qurancomplex.gov.sa/'),
          ),
          icon: const Icon(Icons.verified_outlined),
          label: const Text('المكتبة الصوتية لمجمع الملك فهد'),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => _openSource(
            context,
            Uri.parse('https://play.google.com/store/apps/details?id=sa.QuranComplex.QuranHafs'),
          ),
          icon: const Icon(Icons.menu_book),
          label: const Text('تطبيق مصحف المدينة الرسمي'),
        ),
        const SizedBox(height: 10),
        const Text(
          'ملاحظة: روابط القراء الإضافيين تفتح فهرس المكتبة الصوتية للبحث عن القارئ. '
          'قبل توفير تشغيل مدمج أو تنزيل مباشر من داخل التطبيق، يجب التأكد من شروط المصدر وحقوق التسجيل، '
          'وإظهار اسم القارئ والمصدر، وعدم إعادة استضافة الملفات.',
          style: TextStyle(fontSize: 12, color: Colors.black54),
        ),
      ],
    ),
  );
}

