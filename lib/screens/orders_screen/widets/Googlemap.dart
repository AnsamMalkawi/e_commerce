import 'package:e_commerce/providers/location_ptovidr.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'google_maps_body/google_maps_body.dart';

class GoogleMapsAddress extends StatefulWidget {
  static const namedRoute = '/google_map';
  const GoogleMapsAddress({Key? key}) : super(key: key);

  @override
  _GoogleMapsAddressState createState() => _GoogleMapsAddressState();
}

class _GoogleMapsAddressState extends State<GoogleMapsAddress> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => LocationProvider(),
      child: Scaffold(
        //appBar: AppBar(),
        body: GoogleMapBody(),
      ),
    );
  }
}
