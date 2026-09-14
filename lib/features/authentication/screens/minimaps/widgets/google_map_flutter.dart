// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// class GoogleMapFlutter extends StatefulWidget {
//   const GoogleMapFlutter({super.key});

//   @override
//   State<GoogleMapFlutter> createState() => _GoogleMapFlutterState();
// }

// class _GoogleMapFlutterState extends State<GoogleMapFlutter> {
//   LatLng myCurrentLocation = const LatLng(-7.566255,111.416022);
//   BitmapDescriptor? customIcon;
//   late GoogleMapController googleMapController;
//   Set<Marker> marker = {};
//   bool isLoading = false;
//   @override
//   void initState() {
//     customMarker();
//     super.initState();
//   }

//   void customMarker() {
//     BitmapDescriptor.asset(
//       const ImageConfiguration(),
//       "assets/customs/custom_marker.png",
//     ).then((icon) {
//       setState(() {
//         customIcon = icon;
//         isLoading = false;
//       });
//     }).catchError((error) {
//       print("Gagal memuat gambar asset marker: $error");
//       setState(() {
//         isLoading = false; // Tetap matikan loading agar peta muncul walau marker gagal
//       });
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body:isLoading
//       ? const Center(child: CircularProgressIndicator(),)
//       :GoogleMap(
//         myLocationButtonEnabled: false,
//         markers:  {
//           Marker(
//             markerId: const MarkerId('Marker ID'),
//             position: myCurrentLocation,
//             draggable: true,
//             onDragEnd: (value) {},
//             infoWindow: const InfoWindow(
//               title: "Anna Home",
//               snippet: "more info about marker",
//             ),
//             icon: customIcon ?? BitmapDescriptor.defaultMarker,
//           ),
//         },
//         onMapCreated: (GoogleMapController controller){
//           googleMapController = controller;
//         },
//         initialCameraPosition: CameraPosition(
//           target: myCurrentLocation,
//           zoom: 15,
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.white,
//         onPressed: () async{
//           Position position = await currentPosition();
//           googleMapController.animateCamera(
//             CameraUpdate.newCameraPosition(
//               CameraPosition(
//                 zoom: 15,
//                 target: 
//               LatLng(position.latitude, position.longitude))
//             )
//           );
//           setState(() {
            
         
//           marker.clear();
//           marker.add(
//             Marker(markerId: const MarkerId('This is my location'),
//             position: LatLng(position.latitude, position.longitude))
//           );
//           isLoading = false;
//  });
//         },
//         child: const Icon(Icons.my_location, size: 30,),),
//     );
    
//   }
  
//   Future<Position> currentPosition() async {
//     bool serviceEnable;
//     LocationPermission permission;

//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         return Future.error("Location permission denied");
//       }
//     }
//       if (permission == LocationPermission.deniedForever) {
//         return Future.error("Location Denied permanently");
//       }

//       Position position = await Geolocator.getCurrentPosition();
//       return position;
      
//     }
// // 
//   }

