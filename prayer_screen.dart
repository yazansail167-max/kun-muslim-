import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class PrayerScreen extends StatelessWidget {
  const PrayerScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('مواقيت الصلاة')),
    body: ListView(
      padding: const EdgeInsets.all(18),
      children: const [
        Card(child: Padding(padding: EdgeInsets.all(18), child: Column(children: [
          Text('مواقيت الصلاة حسب موقعك', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.forest)),
          SizedBox(height: 8),
          Text('هذه شاشة تأسيسية. يجب ربطها بمحرك حساب مواقيت موثوق وإعداد طريقة الحساب قبل عرض أوقات فعلية.'),
        ]))),
        ListTile(leading: Icon(Icons.wb_twilight), title: Text('الفجر'), subtitle: Text('بانتظار إعداد الموقع')),
        ListTile(leading: Icon(Icons.wb_sunny_outlined), title: Text('الظهر'), subtitle: Text('بانتظار إعداد الموقع')),
        ListTile(leading: Icon(Icons.sunny), title: Text('العصر'), subtitle: Text('بانتظار إعداد الموقع')),
        ListTile(leading: Icon(Icons.wb_sunny), title: Text('المغرب'), subtitle: Text('بانتظار إعداد الموقع')),
        ListTile(leading: Icon(Icons.nights_stay), title: Text('العشاء'), subtitle: Text('بانتظار إعداد الموقع')),
      ],
    ),
  );
}
