import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../dhikr/dhikr_screen.dart';
import '../qibla/qibla_screen.dart';
import '../prayer/prayer_screen.dart';
import '../hijri/hijri_screen.dart';
import '../quran/quran_screen.dart';
import '../tawheed/tawheed_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;

  final pages = const [
    _HomeDashboard(),
    DhikrScreen(),
    QuranScreen(),
    PrayerScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (value) => setState(() => tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.favorite_outline), label: 'الأذكار'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'القرآن'),
          NavigationDestination(icon: Icon(Icons.mosque_outlined), label: 'الصلاة'),
        ],
      ),
    );
  }
}

class _HomeDashboard extends StatelessWidget {
  const _HomeDashboard();

  @override
  Widget build(BuildContext context) {
    final items = [
      ('الأذكار والأدعية', Icons.auto_awesome, const DhikrScreen()),
      ('القرآن الكريم', Icons.menu_book, const QuranScreen()),
      ('مواقيت الصلاة', Icons.access_time, const PrayerScreen()),
      ('اتجاه القبلة', Icons.explore, const QiblaScreen()),
      ('التقويم الهجري', Icons.calendar_month, const HijriScreen()),
      ('كتاب التوحيد', Icons.book, const TawheedScreen()),
    ];

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AppTheme.forest,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('كُن مسلم', style: TextStyle(color: AppTheme.gold, fontSize: 25, fontWeight: FontWeight.bold)),
                SizedBox(height: 12),
                Text('رفيقك إلى الطاعة', style: TextStyle(color: Colors.white, fontSize: 22)),
                SizedBox(height: 8),
                Text('﴿أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ﴾', style: TextStyle(color: AppTheme.gold, fontSize: 16)),
                SizedBox(height: 4),
                Text('الرعد: 28', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final item = items[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => item.$3)),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(item.$2, color: AppTheme.forest, size: 34),
                          const SizedBox(height: 10),
                          Text(item.$1, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  ),
                );
              },
              childCount: items.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.25,
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 20)),
      ],
    );
  }
}
