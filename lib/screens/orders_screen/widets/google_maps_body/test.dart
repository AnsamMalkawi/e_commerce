// import 'package:e_commerce/providers/location_ptovidr.dart';
// import 'package:e_commerce/providers/orders_provider.dart';
// import 'package:e_commerce/providers/user_address_provider.dart';
// import 'package:e_commerce/services/location_services.dart';
// import 'package:e_commerce/widgets/WideButton.dart';
// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:provider/provider.dart';

// class GoogleMapBody extends StatefulWidget {
//   @override
//   _GoogleMapBodyState createState() => _GoogleMapBodyState();
// }

// class _GoogleMapBodyState extends State<GoogleMapBody> {
//   LocationServices location = LocationServices();
//   late GoogleMapController _googleMapsController;
//   LatLng target = LatLng(374.22, -122.084);
//   LatLng targetLocation = LatLng(30.5852, 36.2384);
//   // late LocationData _currentPosition;
//   String address = '';
//   Position? currentLocation;

//   void _locationPosition() async {
//     await context.read<LocationProvider>().determineCurrentLocation();
//     currentLocation = context.read<LocationProvider>().currentLocation;
//     context.read<UserAdreessProvider>().lat = currentLocation!.latitude;
//     context.read<UserAdreessProvider>().long = currentLocation!.longitude;
//     setState(() {
//       targetLocation =
//           LatLng(currentLocation!.latitude, currentLocation!.longitude);
//     });
//     print(targetLocation);
//     // CameraPosition cameraPosition =
//     //     CameraPosition(target: targetLocation, zoom: 16);
//     address = await location.getLocationDetails(currentLocation!);
//     context.read<UserAdreessProvider>().fullAddress = address;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Expanded(
//           child: GoogleMap(
//             myLocationEnabled: true,
//             mapType: MapType.normal,
//             myLocationButtonEnabled: true,
//             zoomGesturesEnabled: true,
//             zoomControlsEnabled: true,
//             // onMapCreated: (GoogleMapController controller) {
//             //   _googleMapsController = controller;
//             //   setState(() {
//             //     _locationPosition();
//             //   });
//             // },
//             initialCameraPosition:
//                 CameraPosition(target: LatLng(374.22, -122.084), zoom: 16),
//           ),
//         ),
//         Positioned(
//           bottom: 30,
//           left: 30,
//           right: 60,
//           child: Align(
//             alignment: Alignment.bottomCenter,
//             child: WideButton(
//                 onPress: () {
//                   context.read<OrdersProvider>().orderLocation = address;
//                   context.read<UserAdreessProvider>().addAdress();
//                   print(context.read<OrdersProvider>().orderLocation);
//                   Navigator.pop(context);
//                 },
//                 widget: Text('Select Location')),
//           ),
//         ),
//       ],
//     );
//   }
// }
