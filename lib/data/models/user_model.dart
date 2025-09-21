class UserModel {
  final String name;
  final String phone;
  final String soilType;
  final double waterAvailability;
  final List<String> cropTypes;
  final String location;
  final double? latitude;
  final double? longitude;
  final bool isLoggedIn;

  UserModel({
    required this.name,
    required this.phone,
    this.soilType = '',
    this.waterAvailability = 0,
    this.cropTypes = const [],
    this.location = '',
    this.latitude,
    this.longitude,
    this.isLoggedIn = false,
  });

  UserModel copyWith({
    String? name,
    String? phone,
    String? soilType,
    double? waterAvailability,
    List<String>? cropTypes,
    String? location,
    double? latitude,
    double? longitude,
    bool? isLoggedIn,
  }) {
    return UserModel(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      soilType: soilType ?? this.soilType,
      waterAvailability: waterAvailability ?? this.waterAvailability,
      cropTypes: cropTypes ?? this.cropTypes,
      location: location ?? this.location,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
    );
  }
}