import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:test/expect.dart';
import 'package:test/scaffolding.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

void main() {
  group('WeatherService Tests', () {
    test('Parse weather JSON correctly', () {
      final json = {
        "coord": {
          "lon": 106.6667,
          "lat": 10.75
        },
        "weather": [
          {
            "id": 801,
            "main": "Clouds",
            "description": "few clouds",
            "icon": "02d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 304.86,
          "feels_like": 311.06,
          "temp_min": 304.86,
          "temp_max": 306.16,
          "pressure": 1008,
          "humidity": 65,
          "sea_level": 1008,
          "grnd_level": 1008
        },
        "visibility": 10000,
        "wind": {
          "speed": 2.57,
          "deg": 110
        },
        "clouds": {
          "all": 20
        },
        "dt": 1765522064,
        "sys": {
          "type": 2,
          "id": 2093009,
          "country": "VN",
          "sunrise": 1765494115,
          "sunset": 1765535531
        },
        "timezone": 25200,
        "id": 1566083,
        "name": "Ho Chi Minh City",
        "cod": 200
      };
      final weather = WeatherModel.fromJson(json);
      expect(weather.temperature, 304.86);
      expect(weather.cityName, 'Ho Chi Minh City');
    });

    test('Handle API error gracefully', () async {
      // Mock HTTP error
      await dotenv.load(fileName: ".env");
      String apiKey = dotenv.env['OPENWEATHER_API_KEY'] ?? '';
      WeatherService service = WeatherService(apiKey: apiKey);
      expect(
            () => service.getCurrentWeatherByCity('InvalidCity'),
        throwsException,
      );
    });
  });
}