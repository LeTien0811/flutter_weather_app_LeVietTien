import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/models/forecast_model.dart';
import 'package:weather_app/models/setting_model.dart';
import 'package:weather_app/models/weather_model.dart';

class StorageService {
  static const String _weatherKey = 'cached_weather';
  static const String _lastUpdateKey = 'last_update';
  static const String _favoriteCitiesKey = 'favorite_cities';
  static const String _SearchCityData = 'search_city_data';
  static const String _setting_data = 'setting_data';
  static const String _forcast_data = 'forcast_data';

  // Save weather data
  Future<void> saveWeatherData(WeatherModel weather) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_weatherKey, json.encode(weather.toJson()));
    await prefs.setInt(_lastUpdateKey, DateTime.now().millisecondsSinceEpoch);
  }

  Future<void> saveForecastData(List<ForecastModel> forecastList) async {
    final prefs = await SharedPreferences.getInstance();
    String encodedData = json.encode(
      forecastList.map((e) => e.toJson()).toList(),
    );
    await prefs.setString(_forcast_data, encodedData);
  }

  // Get cached weather data
  Future<WeatherModel?> getCachedWeather() async {
    final prefs = await SharedPreferences.getInstance();
    final weatherJson = prefs.getString(_weatherKey);

    if (weatherJson != null) {
      return WeatherModel.fromJson(json.decode(weatherJson));
    }
    return null;
  }

  Future<List<ForecastModel>> getCachedForecast() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_forcast_data);

    if (jsonString != null) {
      List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => ForecastModel.fromJson(e)).toList();
    }
    return [];
  }

  Future<int> getLastUpdateData() async {
    final prefs = await SharedPreferences.getInstance();
    final lastupdate = prefs.getInt(_lastUpdateKey) ?? 0;
    DateTime lastDate = DateTime.fromMillisecondsSinceEpoch(lastupdate);
    DateTime now =  DateTime.now();
    Duration difference = now.difference(lastDate);
    return difference.inDays;
  }
  
  
  Future<bool> isCacheValid() async {
    final prefs = await SharedPreferences.getInstance();
    final lastUpdate = prefs.getInt(_lastUpdateKey);

    if (lastUpdate == null) return false;

    final difference = DateTime.now().millisecondsSinceEpoch - lastUpdate;
    return difference < 30 * 60 * 1000; // 30 p
  }

  Future<List<String>> saveFavoriteCities(String cities) async {
    if(cities.isEmpty) return [];
    List<String> getList = await getFavoriteCities();
    getList.remove(cities);
    getList.insert(0, cities);
    if(getList.length > 5) {
      getList.removeLast();
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favoriteCitiesKey, getList);
    return getList;
  }

  Future<List<String>> removeFavoriteCities(String cities) async {
    if(cities.isEmpty) return [];
    List<String> getList = await getFavoriteCities();
    getList.remove(cities);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favoriteCitiesKey, getList);
    return getList;
  }

  Future<List<String>> getFavoriteCities() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favoriteCitiesKey) ?? [];
  }

  Future<List<String>> saveSearchData(String data) async{
    if(data.isEmpty) return [];
    List<String> getList = await getSearchData();
    getList.remove(data);
    getList.insert(0, data);
    if(getList.length > 10) {
      getList.removeLast();
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_SearchCityData, getList);
    return getList;
  }

  Future<List<String>> getSearchData() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_SearchCityData) ?? [];
  }

  Future<void> clearSearchData() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_SearchCityData, []);
  }


  // Load cài đặt từ bộ nhớ
  Future<SettingModel> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final get = prefs.getString(_setting_data);
    if (get == null) {
      return SettingModel(isCelsius: true, is24HourFormat: true, isMsSpeed: true);
    }
    SettingModel result = SettingModel.fromJson(json.decode(get));
    return result;
  }

  Future<SettingModel> toggleTemperature(bool value) async {
    SettingModel setting = await loadSettings();
    setting.isCelsius = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_setting_data, jsonEncode(setting));
    return setting;
  }

  Future<SettingModel> toggleTimeFormat(bool value) async {
    SettingModel setting = await loadSettings();
    setting.is24HourFormat = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_setting_data, jsonEncode(setting));
    return setting;
  }

  Future<SettingModel> toggleWindSpeed(bool value) async {
    SettingModel setting = await loadSettings();
    setting.isMsSpeed = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_setting_data, jsonEncode(setting));
    return setting;
  }
}
