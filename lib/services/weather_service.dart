import 'dart:convert';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/config/api_config.dart';
import 'package:weather_app/models/forecast_model.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/utils/constants.dart';

class WeatherService {
  final String apiKey;

  WeatherService({required this.apiKey});

  Future<WeatherModel> getCurrentWeatherByCity(String cityName) async {
    try {
      final url = ApiConfig.buildUrl(ApiConfig.currentWeather, {'q': Constants.removeDiacritics(cityName)});
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return WeatherModel.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 404) {
        throw Exception('city not found');
      } else {
        throw Exception('loi khi load weater data');
      }
    } catch (e) {
      throw Exception("Error from fetch current weather city: $e");
    }
  }

  Future<WeatherModel> getCurrentWeatherByCoordinates(
    double lat,
    double lon,
  ) async {
    try {
      final url = ApiConfig.buildUrl(ApiConfig.currentWeather, {
        'lat': lat,
        'lon': lon,
      });
      print(url);
        List<Placemark> placemark = await placemarkFromCoordinates(lat, lon);
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        Map<String, dynamic> json = jsonDecode(response.body);
        json['name'] = placemark[0].thoroughfare;
        print(json['name']);
        return WeatherModel.fromJson(json);
      } else if (response.statusCode == 404) {
        throw Exception('city not found');
      } else {
        throw Exception('loi khi load weater data');
      }
    } catch (e) {
      throw Exception("Error from fetch coordinates: $e");
    }
  }

  Future<List<ForecastModel>> getForecast(String cityName) async {
    try {
      final url = ApiConfig.buildUrl(ApiConfig.forecast, {'q': Constants.removeDiacritics(cityName)});
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> forecastList = data['list'];

        return forecastList
            .map((item) => ForecastModel.fromJson(item))
            .toList();
      } else if (response.statusCode == 404) {
        throw Exception('city not found');
      } else {
        throw Exception('loi khi load forecast data');
      }
    } catch (e) {
      throw Exception("Error from fetch forcast: $e");
    }
  }

  String getIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@2x.png';
  }

  WeatherModel? getTodayWeather(List<ForecastModel> forecast, WeatherModel? weather) {
    try {
      DateTime now = DateTime.now();
      List<ForecastModel> todayForecasts = forecast.where((i) {
        return i.dateTime.day == now.day &&
            i.dateTime.month == now.month &&
            i.dateTime.year == now.year;
      }).toList();

      if (todayForecasts.isEmpty) {
        throw Exception("Không tìm thấy dữ liệu dự báo cho hôm nay.");

      }
      double minTemp = todayForecasts[0].tempMin;
      double maxTemp = todayForecasts[0].tempMax;

      ForecastModel currentItem = todayForecasts[0];

      return WeatherModel(
        cityName: weather!.cityName,
        country: weather.country,
        temperature: currentItem.temperature,
        tempMin: minTemp,
        tempMax: maxTemp,
        description: currentItem.description,
        icon: currentItem.icon,
        humidity: currentItem.humidity,
        windSpeed: currentItem.windSpeed,
        pressure: weather.pressure,
        feelsLike: currentItem.temperature,
        mainCondition: '',
        dateTime: currentItem.dateTime,
        visibility: 10000,
        cloudiness: 0,
      );
    } catch (e) {
      print('loi khi loc ngay $e');
      return null;
    }
  }
}
