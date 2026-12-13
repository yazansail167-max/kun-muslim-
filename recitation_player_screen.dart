import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import '../../core/theme/app_theme.dart';

/// Audio URLs must come from a provider that explicitly permits in-app
/// streaming. Downloads remain on the user's device and are opt-in.
class RecitationPlayerScreen extends StatefulWidget {
  final String reciter;
  const RecitationPlayerScreen({super.key, required this.reciter});

  @override
  State<RecitationPlayerScreen> createState() => _RecitationPlayerScreenState();
}

class _RecitationPlayerScreenState extends State<RecitationPlayerScreen> {
  final AudioPlayer _player = AudioPlayer();
  // Intentionally empty: never guess or scrape audio URLs from catalogue pages.
  // Populate only with direct URLs supplied under the provider's approved API.
  static const String approvedAudioUrl = '';
  static const bool downloadPermittedByProvider = false;
  bool _loading = false;
  bool _downloading = false;
  String? _localFile;

  Future<void> _play() async {
    if (approvedAudioUrl.isEmpty) return;
    setState(() => _loading = true);
    try {
      await _player.setUrl(approvedAudioUrl);
      await _player.play();
    } catch (_) {
      if (mounted) _message('تعذر تشغيل التلاوة. تحقق من رابط المصدر واتصال الإنترنت.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _download() async {
    if (!downloadPermittedByProvider || approvedAudioUrl.isEmpty) return;
    setState(() => _downloading = true);
    try {
      final dir = await getApplicationDocumentsDirectory();
      final safeName = 'recitation_${DateTime.now().millisecondsSinceEpoch}.mp3';
      final path = '${dir.path}/$safeName';
      await Dio().download(approvedAudioUrl, path);
      if (mounted) {
        setState(() => _localFile = path);
        _message('تم حفظ التلاوة على هذا الجهاز.');
      }
    } catch (_) {
      if (mounted) _message('تعذر تنزيل الملف. حاول لاحقاً.');
    } finally {
      if (mounted) setState(() => _downloading = false);
    }
  }

  void _message(String value) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('تلاوات ${widget.reciter}')),
    body: ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.forest,
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            children: [
              Icon(Icons.menu_book_rounded, color: AppTheme.gold, size: 52),
              SizedBox(height: 12),
              Text('مشغل القرآن الكريم',
                style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text('ستظهر هنا السور المتاحة من مزود صوتي معتمد.',
                textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Card(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Text('سورة الفاتحة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 12),
              StreamBuilder<PlayerState>(
                stream: _player.playerStateStream,
                builder: (context, snapshot) {
                  final playing = snapshot.data?.playing ?? false;
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        tooltip: playing ? 'إيقاف مؤقت' : 'تشغيل',
                        iconSize: 38,
                        onPressed: approvedAudioUrl.isEmpty || _loading
                            ? null : () => playing ? _player.pause() : _play(),
                        icon: Icon(playing ? Icons.pause_circle : Icons.play_circle),
                      ),
                      IconButton(
                        tooltip: 'إيقاف',
                        onPressed: approvedAudioUrl.isEmpty ? null : _player.stop,
                        icon: const Icon(Icons.stop_circle_outlined),
                      ),
                    ],
                  );
                },
              ),
              if (_loading) const LinearProgressIndicator(),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: !downloadPermittedByProvider || approvedAudioUrl.isEmpty || _downloading
                    ? null : _download,
                icon: _downloading
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.download),
                label: const Text('تنزيل على الجهاز'),
              ),
              if (_localFile != null)
                const Text('حُفظ الملف داخل مساحة التطبيق الخاصة بهذا الجهاز.',
                  style: TextStyle(fontSize: 12, color: Colors.green)),
            ],
          ),
        )),
        const SizedBox(height: 12),
        const Text(
          'هذه الشاشة مجهزة للمشغل والتنزيل الاختياري، لكنهما غير مفعّلين حتى يضاف رابط صوت مباشر من مزود يسمح صراحةً بالبث والتنزيل. لا تستخدم روابط صفحات الفهرس كروابط صوت.',
          style: TextStyle(fontSize: 13, color: Colors.black54),
        ),
      ],
    ),
  );
}
