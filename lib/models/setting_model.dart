class SettingModel {
  bool isCelsius = true;
  bool is24HourFormat = true;
  bool isMsSpeed = true;

  SettingModel({
    required this.isCelsius,
    required this.is24HourFormat,
    required this.isMsSpeed,
});

  factory SettingModel.fromJson(Map<String, dynamic> json) {
    try {
      return SettingModel(
        isCelsius: json['isCelsius'],
        is24HourFormat: json['is24HourFormat'],
        isMsSpeed: json['isMsSpeed'],
      );
    } catch (e) {
      throw Exception('Loi khi nhan json $e');
    }
  }

  Map<String, dynamic> toJson() {
    try {
      return {
        'isCelsius': isCelsius,
        'is24HourFormat': is24HourFormat,
        'isMsSpeed': isMsSpeed,
      };
    } catch (e) {
      throw Exception('Loi khi tra ve json $e');
    }
  }
}