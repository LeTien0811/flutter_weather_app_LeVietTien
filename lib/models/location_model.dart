class LocationModel {
  final String name;
  final String country;
  final double? lat;
  final double? lon;
  final String localtime;

  LocationModel({
    required this.name,
    required this.country,
    required this.lat,
    required this.lon,
    required this.localtime,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    try {
      return LocationModel(
        name: json['name'] ?? '',
        country: json['country'] ?? '',
        lat: (json['lat'] as num?)?.toDouble(),
        lon: (json['lon'] as num?)?.toDouble(),
        localtime: json['localtime'] ?? '',
      );
    } catch (e) {
      throw Exception("Loi Khi lay location ${e}");
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'country': country,
      'lat': lat,
      'lon': lon,
      'localtime': localtime,
    };
  }
}
