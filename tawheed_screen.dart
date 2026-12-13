import 'package:flutter/material.dart';

class TawheedScreen extends StatelessWidget {
  const TawheedScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('كتاب التوحيد')),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        ListTile(title: Text('ما هو التوحيد؟'), subtitle: Text('درس تمهيدي مع أدلة من القرآن والسنة.')),
        ListTile(title: Text('أنواع التوحيد'), subtitle: Text('الربوبية والألوهية والأسماء والصفات.')),
        ListTile(title: Text('معنى لا إله إلا الله'), subtitle: Text('شرح المعنى وشروط الكلمة.')),
        ListTile(title: Text('الشرك وأنواعه'), subtitle: Text('تعريفات وأمثلة تعليمية من مصادر موثوقة.')),
        Padding(padding: EdgeInsets.all(12), child: Text('يجب مراجعة الدروس علمياً وإضافة إحالات دقيقة قبل نشر المحتوى.')),
      ],
    ),
  );
}
