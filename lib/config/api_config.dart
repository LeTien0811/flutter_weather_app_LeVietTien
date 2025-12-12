class ApiConfig {
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String apiKey = 'ee2dcef9f2aef2fc3bfdccfd161b2781';

  static const String currentWeather = '/weather';
  static const String forecast = '/forecast';
  static const String oneCall = '/onecall';

  static String buildUrl(String endpoint, Map<String, dynamic> params) {
    final uri = Uri.parse('$baseUrl$endpoint');
    params['appid'] = apiKey;
    params['units'] = 'metric';
    params['lang'] = 'vi';
    
    final Map<String, dynamic> convertedParams = params.map(
      (key, value) => MapEntry(key, value.toString()),
    );

    return uri.replace(queryParameters: convertedParams).toString();
  }

  // String _url =
  //     'http://api.weatherapi.com/v1/forecast.json?key=a797b289227f41fe9ba73810250112&q=VietNam&days=10&aqi=yes&alerts=yes';
}
