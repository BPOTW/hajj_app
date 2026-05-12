import 'dart:convert';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:hajj_app/core/config/app_config.dart';

class DirectionsResult {
  final List<LatLng> polylinePoints;
  final String distance;
  final String duration;

  DirectionsResult({
    required this.polylinePoints,
    required this.distance,
    required this.duration,
  });
}

class DirectionsService {
  static Future<DirectionsResult?> getRoute({
    required LatLng origin,
    required LatLng destination,
    List<LatLng> waypoints = const [],
    String mode = 'driving',
  }) async {
    final apiKey = AppConfig.mapsApiKey;
    if (apiKey.isEmpty) return null;

    String waypointsStr = '';
    if (waypoints.isNotEmpty) {
      waypointsStr = '&waypoints=optimize:false|' + 
        waypoints.map((w) => '${w.latitude},${w.longitude}').join('|');
    }

    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/directions/json?'
      'origin=${origin.latitude},${origin.longitude}'
      '&destination=${destination.latitude},${destination.longitude}'
      '$waypointsStr'
      '&mode=$mode'
      '&key=$apiKey',
    );

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if ((data['routes'] as List).isNotEmpty) {
          final route = data['routes'][0];
          final polyline = route['overview_polyline']['points'];
          final leg = route['legs'][0];
          
          return DirectionsResult(
            polylinePoints: _decodePolyline(polyline),
            distance: leg['distance']['text'],
            duration: leg['duration']['text'],
          );
        }
      }
    } catch (e) {
      print('Directions Error: $e');
    }
    return null;
  }

  static List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> polyline = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      polyline.add(LatLng(lat / 1e5, lng / 1e5));
    }
    return polyline;
  }
}
