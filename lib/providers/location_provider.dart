import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class LocationProvider with ChangeNotifier {
  Position? _currentPosition;
  Position? _mockPosition;
  bool _useMockLocation = false;
  bool _isLoading = false;
  String? _errorMessage;
  StreamSubscription<Position>? _positionStream;

  Position? get currentPosition => _useMockLocation ? _mockPosition : _currentPosition;
  bool get useMockLocation => _useMockLocation;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Returns true if a position fix (real or mock) is available.
  bool get hasPosition => currentPosition != null;

  /// Requests permission and starts streaming location updates every 10 s.
  Future<void> startTracking() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // 1. Check if location services are enabled on the device.
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _errorMessage = 'Location services are disabled. Please enable GPS.';
        _isLoading = false;
        notifyListeners();
        return;
      }

      // 2. Check / request permission.
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _errorMessage = 'Location permission denied.';
        _isLoading = false;
        notifyListeners();
        return;
      }

      // 3. Get an immediate fix to show something right away.
      _currentPosition = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      _isLoading = false;
      notifyListeners();

      // 4. Then stream updates every ~10 seconds.
      const settings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 20, // metres moved before next update
      );
      _positionStream = Geolocator.getPositionStream(
        locationSettings: settings,
      ).listen(
        (position) {
          _currentPosition = position;
          notifyListeners();
        },
        onError: (e) {
          debugPrint('LocationProvider stream error: $e');
        },
      );
    } catch (e) {
      _errorMessage = 'Could not get location: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Calculates the straight-line distance in kilometres between the
  /// user's current position and a given [lat]/[lng] using Haversine.
  /// Returns null if position is not yet available.
  double? distanceTo(double lat, double lng) {
    final pos = currentPosition;
    if (pos == null) return null;
    final metres = Geolocator.distanceBetween(
      pos.latitude,
      pos.longitude,
      lat,
      lng,
    );
    return metres / 1000.0;
  }

  /// Manually sets a mock location (e.g., Makkah) for testing.
  void setMockLocation(double lat, double lng) {
    _useMockLocation = true;
    _mockPosition = Position(
      latitude: lat,
      longitude: lng,
      timestamp: DateTime.now(),
      accuracy: 0,
      altitude: 0,
      heading: 0,
      speed: 0,
      speedAccuracy: 0,
      altitudeAccuracy: 0,
      headingAccuracy: 0,
    );
    notifyListeners();
  }

  /// Disables mock location and returns to real GPS data.
  void disableMockLocation() {
    _useMockLocation = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    super.dispose();
  }
}
