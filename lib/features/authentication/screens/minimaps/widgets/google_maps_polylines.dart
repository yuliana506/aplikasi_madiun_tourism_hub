// import 'dart:async';
// import 'dart:collection';
// import 'package:aplikasi_magang/util/constants/colors.dart';
// import 'package:custom_info_window/custom_info_window.dart';
// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// class GoogleMapsPolylines extends StatefulWidget {
//   const GoogleMapsPolylines({super.key});

//   @override
//   State<GoogleMapsPolylines> createState() => _GoogleMapsPolylinesState();
// }

// class _GoogleMapsPolylinesState extends State<GoogleMapsPolylines> {
//   LatLng myCurrentLocation = const LatLng(-7.566255, 111.416022);
//   BitmapDescriptor? customIcon;
//   late GoogleMapController googleMapController;
//   final CustomInfoWindowController _customInfoWindowController =
//       CustomInfoWindowController();
//   final Completer<GoogleMapController> completer = Completer();
//   Set<Marker> markers = {};
//   Set<Polygon> polygon = HashSet<Polygon>();

//   final Set<Polyline> _polyline = {};

//   bool isLoading = true;
//   final List<LatLng> pointOnMap = [
//     const LatLng(-7.566255, 111.416022),
//     const LatLng(-7.566721, 111.417431),
//     const LatLng(-7.566927, 111.417040),
//     const LatLng(-7.566885, 111.416718),
//   ];

//   // name
//   final List<String> locationNames = [
//     "Rumah 1",
//     "Rumah 2",
//     "Rumah 3",
//     "Rumah 4",
//   ];

//   final List<String> locationImages = [
//     "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3yTPYnP18dd01BjwbyB6cyeSJ1QqJzFLCZw&s",
//     "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3yTPYnP18dd01BjwbyB6cyeSJ1QqJzFLCZw&s",
//     "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3yTPYnP18dd01BjwbyB6cyeSJ1QqJzFLCZw&s",
//     "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3yTPYnP18dd01BjwbyB6cyeSJ1QqJzFLCZw&s",
//   ];

//   @override
//   void initState() {
//     super.initState();
//     customMarker();
//     addPolygon();
    
//   }
//   @override
//   void dispose() {
//     _customInfoWindowController.dispose();
//     super.dispose();
//   }


//   void addPolygon() {
//     polygon.add(
//       Polygon(
//         polygonId: PolygonId("id"),
//         points: pointOnMap,
//         strokeColor: Ccolors.primary,
//         strokeWidth: 4,
//         fillColor: Ccolors.secondary.withOpacity(0.1),
//         geodesic: true,
//       ),
//     );
//   }

 

//   void customMarker() {
//     BitmapDescriptor.asset(
//           const ImageConfiguration(),
//           "assets/customs/custom_marker.png",
//         )
//         .then((icon) {
//           customIcon = icon;

//           _polyline.add(
//             Polyline(
//               polylineId: const PolylineId("id"),
//               points: pointOnMap,
//               color: Ccolors.primary,
//               width: 5,
//             ),
//           );

//     for (int i = 0; i < pointOnMap.length; i++) {
//       markers.add(
//         Marker(
//           markerId: MarkerId(i.toString()),
//           icon: customIcon ?? BitmapDescriptor.defaultMarker,
//           position: pointOnMap[i],
//           onTap: () {
//             _customInfoWindowController.addInfoWindow!(
//               Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(10),
//                   boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(10),
//                   child: Column(
//                     children: [
//                       Image.network(
//                         locationImages[i],
//                         height: 100,
//                         width: 200,
//                         fit: BoxFit.cover,
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(vertical: 4.0),
                        
//                         child: Text(
//                           locationNames[i],
//                           style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//               pointOnMap[i],
//             );
//           },
//         ),
//       );
//     }

//           //  marker rumah Anna
//           markers.add(
//             Marker(
//               markerId: const MarkerId('Marker ID'),
//               position: myCurrentLocation,
//               draggable: true,
//               onDragEnd: (value) {},
//               infoWindow: const InfoWindow(
//                 title: "Anna Home",
//                 snippet: "more info about marker",
//               ),
//               icon: customIcon ?? BitmapDescriptor.defaultMarker,
//             ),
//           );

//           setState(() {
//             isLoading = false;
//           });
//         })
//         .catchError((error) {
//           print("Gagal memuat gambar asset marker: $error");

//           for (int i = 0; i < pointOnMap.length; i++) {
//             markers.add(
//               Marker(
//                 markerId: MarkerId(i.toString()),
//                 position: pointOnMap[i],
//                 icon: BitmapDescriptor.defaultMarker,
//               ),
//             );
//           }

//           setState(() {
//             isLoading = false;
//           });
//         });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Stack(
//             children: [ GoogleMap(
//                 myLocationButtonEnabled: false,
//                 polylines: _polyline,
//                 polygons: polygon,
//                 markers: markers,
//                 onMapCreated: (GoogleMapController controller) {
//                   googleMapController = controller;
//                   _customInfoWindowController.googleMapController = controller;
//                 },
//                 onCameraMove: (position) {
//                   _customInfoWindowController.onCameraMove!();
//                 },
//                 onTap: (position) {
//                   _customInfoWindowController.hideInfoWindow!();
//                 },
//                 initialCameraPosition: CameraPosition(
//                   target: myCurrentLocation,
//                   zoom: 15,
//                 ),
//               ),
//                 CustomInfoWindow(
//                   controller: _customInfoWindowController,
//                   height: 140,
//                   width: 200,  
//                   offset: 50, 
//                 ),
//             ]
//           ),

//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.white,
//         onPressed: () async {
//           Position position = await currentPosition();
//           googleMapController.animateCamera(
//             CameraUpdate.newCameraPosition(
//               CameraPosition(
//                 zoom: 15,
//                 target: LatLng(position.latitude, position.longitude),
//               ),
//             ),
//           );

//           setState(() {
//             _customInfoWindowController.hideInfoWindow!();
//             markers.clear();
//             markers.add(
//               Marker(
//                 markerId: const MarkerId('This is my location'),
//                 position: LatLng(position.latitude, position.longitude),
//                 icon: customIcon ?? BitmapDescriptor.defaultMarker,
//               ),
//             );
//             isLoading = false;
//           });
//         },
//         child: const Icon(Icons.my_location, size: 30),
//       ),
//     );
//   }

//   Future<Position> currentPosition() async {
//     LocationPermission permission;

//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         return Future.error("Location permission denied");
//       }
//     }
//     if (permission == LocationPermission.deniedForever) {
//       return Future.error("Location Denied permanently");
//     }

//     Position position = await Geolocator.getCurrentPosition();
//     return position;
//   }
// }
