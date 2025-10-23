class UserLocation {
  final String city;
  final String state;
  final String country;
  final String postcode;
  final LocationStreet street;
  final LocationCoordinates coordinates;
  final LocationTimezoneCoordinates timezone;

  UserLocation({
    required this.city,
    required this.state,
    required this.country,
    required this.postcode,
    required this.street,
    required this.coordinates,
    required this.timezone,
  });

  factory UserLocation.fromMap(Map<String, dynamic> json) {
    final coordinates = LocationCoordinates.fromMap(json['coordinates']);
    final street = LocationStreet.fromMap(json['street']);
    final timezone = LocationTimezoneCoordinates.fromMap(json['timezone']);
    return UserLocation(
      city: json['city'],
      country: json['country'],
      postcode: json['postcode'].toString(),
      state: json['state'],
      street: street,
      coordinates: coordinates,
      timezone: timezone,
    );
  }
}

class LocationStreet {
  final int numbers;
  final String name;
  LocationStreet({required this.name, required this.numbers});
  factory LocationStreet.fromMap(Map<String, dynamic> json) {
    return LocationStreet(name: json['name'], numbers: json['numbers'] ?? 0);
  }
}

class LocationCoordinates {
  final String latitude;
  final String longitude;
  LocationCoordinates({required this.latitude, required this.longitude});
  factory LocationCoordinates.fromMap(Map<String, dynamic> json) {
    return LocationCoordinates(
      latitude: (json ['coordinates'] ?? 0.0,).toString(),
      longitude: json ['longitude'],
    );
  }
}

class LocationTimezoneCoordinates {
  final String offset;
  final String description;
  LocationTimezoneCoordinates({
    required this.offset,
    required this.description,
  });
  factory LocationTimezoneCoordinates.fromMap(Map<String, dynamic> json) {
    return LocationTimezoneCoordinates(
      offset: json['offset'],
      description: json['description'],
    );
  }
}
