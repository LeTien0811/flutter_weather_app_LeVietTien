import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/providers/weather_provider.dart';
import 'package:weather_app/screens/home_screen.dart';
import 'package:weather_app/services/location_service.dart';
import 'package:weather_app/services/storage_service.dart';
import 'package:weather_app/services/weather_service.dart';

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();

    try {
      await dotenv.load(fileName: ".env");
    } catch (e) {
      throw Exception('khong tim thay file env $e');
    }
    await initializeDateFormatting('vi', null);

    String apiKey = dotenv.env['OPENWEATHER_API_KEY'] ?? '';
    final storageServices = StorageService();
    final weatherServices = WeatherService(apiKey: apiKey);
    final locationServices = LocationService();

    final weatherProvider = WeatherProvider(
      weatherServices,
      locationServices,
      storageServices,
    );
    runApp(
      ChangeNotifierProvider(
        create: (context) => weatherProvider,
        child: const MainApp(),
      ),
    );
  } catch (e) {
    print("loi khi load $e");
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: HomeScreen(),
    );
  }
}
