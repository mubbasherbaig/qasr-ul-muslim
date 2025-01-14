import 'dart:async';
import 'dart:math' show pi;
import 'package:flutter/material.dart';
import 'package:flutter_qiblah/flutter_qiblah.dart';
import 'package:geolocator/geolocator.dart';
import '../../constants.dart';
import 'err_loading.dart';
import 'location_indicator.dart';

class QiblahCompass extends StatefulWidget {
  const QiblahCompass({super.key});

  @override
  _QiblahCompassState createState() => _QiblahCompassState();
}

class _QiblahCompassState extends State<QiblahCompass> {
  final _locationStreamController =
      StreamController<LocationStatus>.broadcast();

  get stream => _locationStreamController.stream;

  @override
  void initState() {
    _checkLocationStatus();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(8.0),
      child: StreamBuilder(
        stream: stream,
        builder: (context, AsyncSnapshot<LocationStatus> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingIndicator();
          }
          if (snapshot.data!.enabled == true) {
            switch (snapshot.data!.status) {
              case LocationPermission.always:
              case LocationPermission.whileInUse:
                return const QiblahCompassWidget();

              case LocationPermission.denied:
                return LocationErrorWidget(
                  error: "Location service permission denied",
                  callback: _checkLocationStatus,
                );
              case LocationPermission.deniedForever:
                return LocationErrorWidget(
                  error: "Location service Denied Forever !",
                  callback: _checkLocationStatus,
                );
              // case GeolocationStatus.unknown:
              //   return LocationErrorWidget(
              //     error: "Unknown Location service error",
              //     callback: _checkLocationStatus,
              //   );
              default:
                return Container();
            }
          } else {
            return LocationErrorWidget(
              error: "Please enable Location service",
              callback: _checkLocationStatus,
            );
          }
        },
      ),
    );
  }

  Future<void> _checkLocationStatus() async {
    final locationStatus = await FlutterQiblah.checkLocationStatus();
    if (locationStatus.enabled &&
        locationStatus.status == LocationPermission.denied) {
      await FlutterQiblah.requestPermissions();
      final s = await FlutterQiblah.checkLocationStatus();
      _locationStreamController.sink.add(s);
    } else {
      _locationStreamController.sink.add(locationStatus);
    }
  }

  @override
  void dispose() {
    super.dispose();
    _locationStreamController.close();
    FlutterQiblah().dispose();
  }
}

class QiblahCompassWidget extends StatelessWidget {
  const QiblahCompassWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return StreamBuilder(
      stream: FlutterQiblah.qiblahStream,
      builder: (_, AsyncSnapshot<QiblahDirection> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingIndicator();
        }

        final qiblahDirection = snapshot.data!;

        return Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: size.height * 0.1,
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Transform.rotate(
                          angle: (qiblahDirection.direction * (pi / 180) * -1),
                          child: Image.asset(
                            'assets/img/compass.png',
                            width: size.width * 0.85,
                          ),
                        ),
                        Transform.rotate(
                          angle: (qiblahDirection.qiblah * (pi / 180) * -1),
                          alignment: Alignment.center,
                          child: Image.asset(
                            'assets/img/needle.png',
                            width: size.width * 0.8,
                          ),
                        ),
                        Positioned(
                          child: Align(
                            alignment: Alignment.center,
                            child: Container(
                              width: size.width * 0.2,
                              height: size.width * 0.2,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: torquise,
                                border: Border.all(
                                  color: white,
                                  width: 4,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Image.asset(
                                  'assets/img/logo1.png',
                                  width: size.width * 0.8,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        SizedBox(
                          height: size.height * 0.1,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: size.width * 0.01),
                            child: Text(
                              'showtoKaba',
                              style: TextStyle(color: Colors.grey),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              border: Border.all(color: torquise, width: 1),
                              borderRadius: BorderRadius.circular(7.0),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    placeUser!,
                                    style: TextStyle(
                                      color: black,
                                    ),
                                  ),
                                ),
                                Container(
                                  color: torquise,
                                  child: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Image.asset(
                                      geoIcon,
                                      width: 35,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                )));

        // return Stack(
        //   alignment: Alignment.center,
        //   children: [
        //     Transform.rotate(
        //       angle: (qiblahDirection.direction * (pi / 180) * -1),
        //       child: Image.asset(
        //         'assets/img/compass.png',
        //         width: size.width * 0.8,
        //       ),
        //     ),
        // Transform.rotate(
        //   angle: (qiblahDirection.qiblah * (pi / 180) * -1),
        //   alignment: Alignment.center,
        //   child: Image.asset(
        //     'assets/img/needle.png',
        //     width: size.width * 0.8,
        //   ),
        // ),
        //     Positioned(
        //       child: Align(
        //         alignment: Alignment.center,
        //         child: Container(
        //           width: size.width * 0.2,
        //           height: size.width * 0.2,
        //           decoration: BoxDecoration(
        //             shape: BoxShape.circle,
        //             color: accentgreen,
        //             border: Border.all(
        //               color: white,
        //               width: 4,
        //             ),
        //           ),
        // child: Padding(
        //   padding: const EdgeInsets.all(16.0),
        //   child: Image.asset(
        //     'assets/img/logo1.png',
        //     width: size.width * 0.8,
        //   ),
        // ),
        //         ),
        //       ),
        //     ),
        //   ],
        // );

        // return Stack(
        //   alignment: Alignment.center,
        //   children: <Widget>[
        //     Transform.rotate(
        //       angle: (qiblahDirection.direction * (pi / 180) * -1),
        //       child: _compassSvg,
        //     ),
        //     Transform.rotate(
        //       angle: (qiblahDirection.qiblah * (pi / 180) * -1),
        //       alignment: Alignment.center,
        //       child: _needleSvg,
        //     ),
        //     // Positioned(
        //     //   bottom: 8,
        //     //   child: Text("${qiblahDirection.offset.toStringAsFixed(3)}°"),
        //     // )
        //   ],
        // );
      },
    );
  }
}
