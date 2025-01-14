// import 'dart:async';

// import 'package:flutter/material.dart';
// // ignore: depend_on_referenced_packages
// import 'package:geolocator/geolocator.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:quranic_words/constants.dart';

// getAdress() async {
//   final LocationSettings locationSettings = LocationSettings(
//     accuracy: LocationAccuracy.high,
//     distanceFilter: 100,
//   );

//   Position position =
//       await Geolocator.getCurrentPosition(locationSettings: locationSettings);

//   await Geolocator.getCurrentPosition().then((Position positiion) {
//     positiion = position;
//     getAddressFromLatLng(positiion);
//   }).catchError((e) {
//     debugPrint(e.toString());
//   });
// }

// Future<void> getAddressFromLatLng(Position position) async {
//   await placemarkFromCoordinates(position.latitude, position.longitude)
//       // await placemarkFromCoordinates(21.4241, 39.8173)
//       .then((List<Placemark> placemarks) {
//     Placemark place = placemarks[0];
//     final currentAddress = '${place.subLocality}, ${place.locality}';

//     placeUser = currentAddress;

//     print(currentAddress);
//   }).catchError((e) {
//     debugPrint(e.toString());
//   });
// }
