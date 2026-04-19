import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  static const double restaurantLatitude = 17.6868;
  static const double restaurantLongitude = 83.2185;

  Future<Position> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      throw Exception('Location services are disabled.');
    }

    // Check for location permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      await Geolocator.openLocationSettings();
      throw Exception(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    // Get the current position
    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  double calculateDistance(double lat1, double lon1) {
    return Geolocator.distanceBetween(
            lat1, lon1, restaurantLatitude, restaurantLongitude) /
        1000; // Convert to kilometers
  }

  int calculateDeliveryTime(double distance) {
    const double speed = 30; // Average speed in km/h
    return (distance / speed * 60).round(); // Convert to minutes
  }

  double calculateDeliveryFee(double distance) {
    if (distance <= 3) {
      return 0.0; // Free delivery for distances up to 3 km
    } else {
      return distance * 3.0; // Flat fee for distances greater than 3 km
    }
  }

  Future<String> getAddressFromCoordinates(
      double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        return '${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}';
      }
      return 'Unknown location';
    } catch (e) {
      throw Exception('Failed to get address: $e');
    }
  }
}
