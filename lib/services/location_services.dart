import 'dart:convert';

import 'package:e_commerce/config/env_config.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class LocationServices {
  Future<dynamic> getLocationDetails(Position position) async {
    String placAddress = '';
    final apiKey = EnvConfig.googleMapsApiKey;
    
    if (apiKey.isEmpty || apiKey == 'YOUR_GOOGLE_MAPS_API_KEY') {
      throw Exception('Google Maps API key not configured');
    }
    
    var response = await http.get(Uri.parse(
        'https://maps.googleapis.com/maps/api/geocode/json?latlng=${position.latitude},${position.longitude}&key=$apiKey'));

    if (response.statusCode == 200) {
      var jsonString = json.decode(response.body) as Map<String, dynamic>;

      if (jsonString != 'failed') {
        placAddress = jsonString["results"][0]["formatted_address"];
      }

      return placAddress;
    }
  }
}
