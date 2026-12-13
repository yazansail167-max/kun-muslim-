import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_compass/flutter_compass.dart';
import '../../core/theme/app_theme.dart';

class QiblaScreen extends StatefulWidget {
  const QiblaScreen({super.key});

  @override
  State<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends State<QiblaScreen> {
  Position? position;
  String? error;

  double _bearingToKaaba(double lat, double lon) {
    const kaabaLat = 21.4225;
    const kaabaLon = 39.8262;
    final phi1 = lat * math.pi / 180;
    final phi2 = kaabaLat * math.pi / 180;
    final delta = (kaabaLon - lon) * math.pi / 180;
    final y = math.sin(delta);
    final x = math.cos(phi1) * math.tan(phi2) - math.sin(phi1) * math.cos(delta);
    return (math.atan2(y, x) * 180 / math.pi + 360) % 360;
  }

  Future<void> locate() async {
    setState(() => error = null);
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) throw Exception('فعّل خدمة الموقع في الهاتف.');
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
        throw Exception('يلزم السماح بإذن الموقع لحساب اتجاه القبلة.');
      }
      final p = await Geolocator.getCurrentPosition();
      if (mounted) setState(() => position = p);
    } catch (e) {
      if (mounted) setState(() => error = e.toString().replaceFirst('Exception: ', ''));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('اتجاه القبلة')),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: position == null
          ? Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.explore, size: 76, color: AppTheme.forest),
              const SizedBox(height: 14),
              const Text('احسب اتجاه القبلة من موقعك الحالي.', textAlign: TextAlign.center),
              if (error != null) Text(error!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 12),
              FilledButton(onPressed: locate, child: const Text('تحديد موقعي')),
            ])
          : StreamBuilder<CompassEvent>(
              stream: FlutterCompass.events,
              builder: (context, snapshot) {
                final heading = snapshot.data?.heading;
                final bearing = _bearingToKaaba(position!.latitude, position!.longitude);
                if (heading == null) return const Text('مستشعر البوصلة غير متاح على هذا الجهاز.');
                final rotation = (bearing - heading) * math.pi / 180;
                return Column(mainAxisSize: MainAxisSize.min, children: [
                  Transform.rotate(angle: rotation, child: const Icon(Icons.navigation, size: 130, color: AppTheme.forest)),
                  const SizedBox(height: 20),
                  Text('اتجاه القبلة: ${bearing.toStringAsFixed(1)}°', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const Text('حرّك الهاتف بشكل أفقي وابتعد عن المعادن والمغناطيس لتحسين الدقة.', textAlign: TextAlign.center),
                ]);
              },
            ),
      ),
    ),
  );
}
