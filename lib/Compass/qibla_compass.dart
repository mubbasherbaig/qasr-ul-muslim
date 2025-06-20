import 'dart:async';
import 'dart:math' show pi;
import 'package:flutter/material.dart';
import 'package:flutter_qiblah/flutter_qiblah.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class QiblahCompass extends StatefulWidget {
  const QiblahCompass({Key? key}) : super(key: key);

  @override
  State<QiblahCompass> createState() => _QiblahCompassState();
}

class _QiblahCompassState extends State<QiblahCompass> {
  late final StreamSubscription<QiblahDirection> _sub;
  double? _heading;
  double? _qiblah;
  bool   _aligned = false;
  String _addr    = 'Fetching location…';

  @override
  void initState() {
    super.initState();
    _initLocation();
    _sub = FlutterQiblah.qiblahStream.listen(_onQiblah);
  }

  @override
  void dispose() {
    _sub.cancel();
    FlutterQiblah().dispose();
    super.dispose();
  }

  void _onQiblah(QiblahDirection d) {
    final h = d.direction;
    final q = d.qiblah;

    // shortest angular distance
    double diff = (h - q).abs();
    if (diff > 180) diff = 360 - diff;
    final aligned = diff <= 5.0; // tolerance

    setState(() {
      _heading = h;
      _qiblah  = q;
      _aligned = aligned;
    });
  }

  Future<void> _initLocation() async {
    final st = await FlutterQiblah.checkLocationStatus();
    if (!st.enabled || st.status == LocationPermission.denied) {
      await FlutterQiblah.requestPermissions();
    }

    try {
      final p  = await Geolocator.getCurrentPosition();
      final pm = await placemarkFromCoordinates(p.latitude, p.longitude);
      setState(() => _addr = '${pm.first.locality}, ${pm.first.country}');
    } catch (_) {
      setState(() => _addr = 'Location not found');
    }
  }

  @override
  Widget build(BuildContext context) {
    // until we have readings, show loader
    if (_heading == null || _qiblah == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ─── KAABA ICON ───────────────────────────────────────
          Image.asset(
            'assets/img/kaaba.png',
            width: 64,
            height: 64,
          ),
          const SizedBox(height: 12),


          // ─── COMPASS DIAL + NEEDLE + CENTER DOT ──────────────
          Stack(alignment: Alignment.center, children: [
            Transform.rotate(
              angle: -_heading! * pi / 180,
              child: Image.asset(
                'assets/img/compass.png',
                width: MediaQuery.of(context).size.width * 0.8,
              ),
            ),
            Transform.rotate(
              angle: -_qiblah! * pi / 180,
              child: Image.asset(
                'assets/img/needle.png',
                width: MediaQuery.of(context).size.width * 0.75,
                color: _aligned ? Colors.green : Colors.red,
                colorBlendMode: BlendMode.srcIn,
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _aligned ? Colors.green : Colors.white,
                border: Border.all(color: Colors.black54, width: 1.5),
              ),
            ),
          ]),

          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Rotate your phone until the needle aligns with the Kaaba',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ),

          const SizedBox(height: 32),
          // ─── LOCATION DISPLAY ───────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.teal, width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _addr,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                  const Icon(Icons.my_location, color: Colors.teal),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
