import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import '../../core/theme/app_theme.dart';

class HijriScreen extends StatefulWidget {
  const HijriScreen({super.key});

  @override
  State<HijriScreen> createState() => _HijriScreenState();
}

class _HijriScreenState extends State<HijriScreen> {
  String date = 'جارٍ تحميل التاريخ';

  @override
  void initState() {
    super.initState();
    _loadDate();
  }

  Future<void> _loadDate() async {
    await initializeDateFormatting('ar');
    // عرض التاريخ الميلادي هنا مؤقتاً؛ يجب وصل مكتبة تحويل هجري موثوقة
    // والتحقق من اختلاف رؤية الهلال وإتاحة تعديل اليوم +/- 1.
    final value = DateFormat('EEEE، d MMMM y', 'ar').format(DateTime.now());
    if (mounted) setState(() => date = value);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('التقويم الهجري')),
    body: Center(child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.calendar_month, size: 70, color: AppTheme.forest),
        const SizedBox(height: 16),
        const Text('التقويم الهجري', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Text(date, textAlign: TextAlign.center),
        const SizedBox(height: 12),
        const Text('سيتم إضافة التاريخ الهجري مع خيار تعديل اليوم حسب التقويم المحلي ورؤية الهلال.',
          textAlign: TextAlign.center),
      ]),
    )),
  );
}
