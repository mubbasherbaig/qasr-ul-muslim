import 'package:flutter/material.dart';
import 'package:flutter_qiblah/flutter_qiblah.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../Compass/qibla_compass.dart';
import '../../constants.dart';

class CompassScreen extends StatefulWidget {
  const CompassScreen({super.key});

  @override
  _CompassScreenState createState() => _CompassScreenState();
}

class _CompassScreenState extends State<CompassScreen> {
  late Future<bool> _deviceSupport;

  @override
  void initState() {
    super.initState();
    _deviceSupport = _initializeSensorSupport();
  }

  Future<bool> _initializeSensorSupport() async {
    try {
      var status = await Permission.location.request();
      if (status.isDenied || status.isPermanentlyDenied) {
        debugPrint("Location permission denied!");
        return false;
      }

      final bool? support = await FlutterQiblah.androidDeviceSensorSupport();
      debugPrint("Sensor support: $support");

      return support ?? false; // Default to false if null
    } catch (e) {
      debugPrint("Error initializing sensor: $e");
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: torquise,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Qibla Finder',
          style: TextStyle(color: black, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: FutureBuilder<bool>(
        future: _deviceSupport,
        builder: (_, AsyncSnapshot<bool> snapshot) {
          debugPrint("FutureBuilder snapshot: ${snapshot.connectionState}, data: ${snapshot.data}");

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            debugPrint("Error: ${snapshot.error}");
            return const Center(child: Text("Error: Sensor not available"));
          }
          if (snapshot.data == true) {
            return const QiblahCompass();
          } else {
            return const Center(child: Text('Device does not support Qiblah Compass.'));
          }
        },
      ),
    );
  }
}
