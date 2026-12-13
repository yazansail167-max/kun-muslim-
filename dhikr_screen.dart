import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/theme/app_theme.dart';

class DhikrScreen extends StatefulWidget {
  const DhikrScreen({super.key});

  @override
  State<DhikrScreen> createState() => _DhikrScreenState();
}

class _DhikrScreenState extends State<DhikrScreen> {
  int count = 0;
  static const target = 100;

  Future<void> increment() async {
    setState(() => count = (count + 1).clamp(0, target));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('dhikr_subhanallah_count', count);
  }

  Future<void> reset() async {
    setState(() => count = 0);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('dhikr_subhanallah_count', 0);
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) setState(() => count = prefs.getInt('dhikr_subhanallah_count') ?? 0);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('الأذكار')),
    body: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          const Text('سُبْحَانَ اللَّهِ وَبِحَمْدِهِ', textAlign: TextAlign.center,
            style: TextStyle(fontSize: 25, height: 1.8, color: AppTheme.forest, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const Text('المصدر: صحيح البخاري، حديث 6405. وصحيح مسلم، حديث 2691.',
            textAlign: TextAlign.center),
          const SizedBox(height: 8),
          const Text('فضل الذكر: ورد في الحديث الصحيح فضل قولها مائة مرة في اليوم.'),
          const Spacer(),
          Text('$count / $target', style: const TextStyle(fontSize: 34, color: AppTheme.forest, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          SizedBox(
            width: 170, height: 170,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: AppTheme.forest, shape: const CircleBorder()),
              onPressed: count < target ? increment : null,
              child: const Text('سبّح', style: TextStyle(fontSize: 28, color: AppTheme.gold)),
            ),
          ),
          const SizedBox(height: 12),
          TextButton(onPressed: reset, child: const Text('إعادة العداد')),
          const Spacer(),
        ],
      ),
    ),
  );
}
