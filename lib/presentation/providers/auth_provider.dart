import 'package:flutter/foundation.dart';
import '../../data/models/user_model.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _user;
  bool _isLoading = false;
  bool _isLocating = false;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  bool get isLocating => _isLocating;

  void setUser(UserModel user) {
    _user = user;
    notifyListeners();
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void setLocating(bool locating) {
    _isLocating = locating;
    notifyListeners();
  }

  void logout() {
    _user = null;
    notifyListeners();
  }

  void updateUserLocation(String location, double latitude, double longitude) {
    if (_user != null) {
      _user = _user!.copyWith(
        location: location,
        latitude: latitude,
        longitude: longitude,
      );
      notifyListeners();
    }
  }

  void updateUserProfile({
    String? name,
    String? soilType,
    double? waterAvailability,
    List<String>? cropTypes,
    String? location,
    double? latitude,
    double? longitude,
  }) {
    if (_user != null) {
      _user = _user!.copyWith(
        name: name,
        soilType: soilType,
        waterAvailability: waterAvailability,
        cropTypes: cropTypes,
        location: location,
        latitude: latitude,
        longitude: longitude,
      );
      notifyListeners();
    }
  }
}