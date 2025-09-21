import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../services/location_service.dart';
import '../providers/auth_provider.dart';

class LocationDetector extends StatefulWidget {
  final Widget child;

  const LocationDetector({Key? key, required this.child}) : super(key: key);

  @override
  _LocationDetectorState createState() => _LocationDetectorState();
}

class _LocationDetectorState extends State<LocationDetector> {
  bool _hasShownLocationDialog = false;

  @override
  void initState() {
    super.initState();
    _detectLocation();
  }

  Future<void> _detectLocation() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    
    // Only detect location if user is logged in and we haven't shown the dialog yet
    if (authProvider.user?.isLoggedIn == true && !_hasShownLocationDialog) {
      authProvider.setLocating(true);
      
      // Check if we already have location
      if (authProvider.user?.location?.isEmpty ?? true) {
        await _getAndUpdateLocation(authProvider);
      }
      
      authProvider.setLocating(false);
    }
  }

  Future<void> _getAndUpdateLocation(AuthProvider authProvider) async {
    try {
      // Request location permission
      final hasPermission = await LocationService.requestLocationPermission();
      if (!hasPermission) {
        _showLocationPermissionDialog();
        return;
      }

      // Get current location
      final position = await LocationService.getCurrentLocation();
      if (position != null) {
        // Get address from coordinates
        final address = await LocationService.getAddressFromCoordinates(
          position.latitude,
          position.longitude,
        );

        // Update user location
        authProvider.updateUserLocation(
          address,
          position.latitude,
          position.longitude,
        );

        // Show location detected dialog
        _showLocationDetectedDialog(address);
        _hasShownLocationDialog = true;
      }
    } catch (e) {
      print('Error detecting location: $e');
      _showLocationErrorDialog();
    }
  }

  void _showLocationDetectedDialog(String address) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text('Location Detected'),
        content: Text('Your location has been detected as: $address\n\nThis has been saved to your profile.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showLocationPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Location Permission Required'),
        content: Text('Please enable location permissions to automatically detect your location for better agricultural recommendations.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  void _showLocationErrorDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Location Error'),
        content: Text('Could not detect your location. Please check your location settings and try again.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}