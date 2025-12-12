import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:weather_app/models/forecast_model.dart';
import 'package:weather_app/models/setting_model.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/location_service.dart';
import 'package:weather_app/services/storage_service.dart';
import 'package:weather_app/services/weather_service.dart';

enum WeatherState { initial, loading, loaded, error }

class WeatherProvider extends ChangeNotifier {
  final WeatherService _weatherService;
  final LocationService _locationService;
  final StorageService _storageService;


  WeatherModel? _currentWeather;
  SettingModel? _setting;
  List<ForecastModel> _forecast = [];
  List<String> _searchHistory = [];
  List<String> _favoriteCities = [];
  WeatherState _state = WeatherState.initial;
  String _errorMessage = '';


  WeatherProvider(
    this._weatherService,
    this._locationService,
    this._storageService,
  );

  // Getters
  WeatherModel? get currentWeather => _currentWeather;
  SettingModel? get setting => _setting;
  List<ForecastModel> get forecast => _forecast;
  List<String> get searchHistory => _searchHistory;
  List<String> get favoriteCities => _favoriteCities;
  WeatherState get state => _state;
  String get errorMessage => _errorMessage;

  Future<void> mainLoading() async{
    try {
      await Future.wait([
        loadUserData(),
        loadSettingData(),
      ]);
      await fetchWeatherByLocation();
    } catch(e) {
      print('loi khi fetch dau tien $e');
    }
  }

  Future<void> loadUserData() async {
    try {
      _state = WeatherState.loading;
      notifyListeners();
      _searchHistory = await _storageService.getSearchData();
      _favoriteCities = await _storageService.getFavoriteCities();

      _state = WeatherState.loaded;
      notifyListeners();
    } catch(e) {
      _errorMessage = 'Loi khi loading cache nguoi dung $e';
      _state = WeatherState.error;
    }
  }

  Future<void> loadSettingData() async {
    try {
      _state = WeatherState.loading;
      notifyListeners();

      _state = WeatherState.loading;
      _setting = await _storageService.loadSettings();

      _state = WeatherState.loaded;
      notifyListeners();
    } catch(e) {
      _errorMessage = 'Loi khi loading setting nguoi dung $e';
      _state = WeatherState.error;
    }
  }

  // Fetch weather by city
  Future<void> fetchWeatherByCity(String cityName) async {
    _state = WeatherState.loading;
    notifyListeners();
    try {
      _currentWeather = await _weatherService.getCurrentWeatherByCity(cityName);
      _forecast = await _weatherService.getForecast(cityName);

      await _storageService.saveWeatherData(_currentWeather!);
      await _storageService.saveForecastData(_forecast);

      _errorMessage = '';
      _state = WeatherState.loaded;
      notifyListeners();
    } catch (e) {
      _state = WeatherState.error;
      _errorMessage = e.toString();
      await loadCachedWeather();
      notifyListeners();
    }
  }

  // Fetch weather by current location
  Future<void> fetchWeatherByLocation() async {
    _state = WeatherState.loading;
    notifyListeners();
    try {
      final position = await _locationService.getCurrentLocation();

      List<Placemark> placemark = await placemarkFromCoordinates(position.latitude, position.longitude);
      print(placemark[0]);

      _currentWeather = await _weatherService.getCurrentWeatherByCoordinates(
        position.latitude,
        position.longitude,
      );

      final cityName = await _locationService.getCityName(
        position.latitude,
        position.longitude,
      );
      _forecast = await _weatherService.getForecast(cityName);

      await _storageService.saveWeatherData(_currentWeather!);
      await _storageService.saveForecastData(_forecast);

      _errorMessage = '';
      _state = WeatherState.loaded;
      notifyListeners();
    } catch (e) {
      print(' loi khi lay du lieu $e');
      _state = WeatherState.error;
      _errorMessage = e.toString();
      await loadCachedWeather();
      notifyListeners();
    }

  }

  // Load cached weather
  Future<void> loadCachedWeather() async {
    try {
      final lastUpdate = await _storageService.getLastUpdateData();
      final cachedWeather = await _storageService.getCachedWeather();
      final cachedForecast = await _storageService.getCachedForecast();
      if (cachedWeather == null || cachedForecast == null || cachedForecast.isEmpty) {
        throw Exception('Chưa có dữ liệu cache hoặc cache bị rỗng');
      }
      if (lastUpdate < 1) {
        _currentWeather = cachedWeather;
        _forecast = cachedForecast;
      } else if(lastUpdate < 7){
        WeatherModel? tempWeather = _weatherService.getTodayWeather(cachedForecast, cachedWeather);
        _forecast = cachedForecast;
        if (tempWeather != null) {
          _currentWeather = tempWeather;
          _forecast = cachedForecast;
        } else {
          throw Exception('Dữ liệu dự báo không khớp với ngày hiện tại');
        }
      } else {
        throw Exception ('Dữ liệu đã quá hạn vui lòng cập nhật dữ liệu');
      }

      _state = WeatherState.loaded;
      _errorMessage = 'Đang hiển thị dữ liệu cũ (Offline)';
      notifyListeners();
    } catch (e) {
      _state = WeatherState.error;
      _errorMessage = 'Lỗi khi lấy dữ liệu offline từ bộ nhớ: $e';
      notifyListeners();
    }
  }

  // Refresh weather data
  Future<void> refreshWeather() async {
    if (_currentWeather != null) {
      await fetchWeatherByCity(_currentWeather!.cityName);
    } else {
      await fetchWeatherByLocation();
    }
  }

  Future<void> toggleTemperature(bool value) async {
    try {
      _state = WeatherState.loading;
      _setting = await _storageService.toggleTemperature(value);
    } catch(e) {
      _errorMessage = 'Loi khi thay doi temperature setting nguoi dung $e';
      _state = WeatherState.error;
    } finally {
      notifyListeners();
      _state = WeatherState.loaded;
    }
  }

  Future<void> toggleTimeFormat(bool value) async {
    try {
      _state = WeatherState.loading;
      _setting = await _storageService.toggleTimeFormat(value);
    } catch(e) {
      _errorMessage = 'Loi khi thay doi temperature setting nguoi dung $e';
      _state = WeatherState.error;
    } finally {
      notifyListeners();
      _state = WeatherState.loaded;
    }
  }

  Future<void> toggleWindSpeed(bool value) async {
    try {
      _state = WeatherState.loading;
      _setting = await _storageService.toggleWindSpeed(value);
    } catch(e) {
      _errorMessage = 'Loi khi thay doi temperature setting nguoi dung $e';
      _state = WeatherState.error;
    } finally {
      notifyListeners();
      _state = WeatherState.loaded;
    }
  }

  Future<void> addToHistory(String cityName) async {
    _state = WeatherState.loading;
    _searchHistory = await _storageService.saveSearchData(cityName);
    _state = WeatherState.loaded;
    notifyListeners();
  }

  Future<void> clearHistory() async {
    _state = WeatherState.loading;
    _searchHistory = [];
    await _storageService.clearSearchData();
    _state = WeatherState.loaded;
    notifyListeners();
  }

  bool isFavorite(String data) {
    return  _favoriteCities.contains(data);
  }

  Future<void> addToFavorite(String cityName) async {
    _state = WeatherState.loading;
    _favoriteCities = await _storageService.saveFavoriteCities(cityName);
    _state = WeatherState.loaded;
    notifyListeners();
  }

  Future<void> removeFavorite(String cityName) async {
    _state = WeatherState.loading;
    _favoriteCities = await _storageService.removeFavoriteCities(cityName);
    _state = WeatherState.loaded;
    notifyListeners();
  }

}
