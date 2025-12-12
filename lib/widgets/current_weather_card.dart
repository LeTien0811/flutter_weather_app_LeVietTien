import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/providers/weather_provider.dart';
import 'package:weather_app/utils/constants.dart';

class CurrentWeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const CurrentWeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(
      builder: (context, provider, child) {
        final bool isCelsius = provider.setting?.isCelsius ?? true;
        final bool isMsSpeed = provider.setting?.isMsSpeed ?? true;

        return Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
                color: Colors.black.withOpacity(0.1),
                width: 1
            ),
            color: Colors.white.withOpacity(0.3),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      weather.cityName,
                      style: const TextStyle(
                        fontSize: 24,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    Text(
                      Constants.getDayOfWeek(weather.dateTime),
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black87,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Image.network(
                      'https://openweathermap.org/img/wn/${weather.icon}@2x.png',
                      width: 100,
                      fit: BoxFit.fitWidth,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.cloud, size: 80, color: Colors.grey);
                      },
                    ),

                    Text(
                      Constants.getTemperature(weather.temperature, isCelsius),
                      style: const TextStyle(fontSize: 60, color: Colors.black, fontWeight: FontWeight.bold),
                    ),

                    Text(
                      weather.description.toUpperCase(),
                      style: const TextStyle(fontSize: 18, color: Colors.black54, fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 5),


                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "H: ${Constants.getTemperature(weather.tempMax!.toDouble(), isCelsius)}",
                          style: const TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(width: 20),
                        Text(
                          "L: ${Constants.getTemperature(weather.tempMin!.toDouble(), isCelsius)}",
                          style: const TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),

                    Text(
                      'Cảm giác như ${Constants.getTemperature(weather.feelsLike, isCelsius)}',
                      style: const TextStyle(fontSize: 14, color: Colors.black87, fontStyle: FontStyle.italic),
                    ),

                    const SizedBox(height: 20),
                    const Divider(color: Colors.black12),
                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem(
                            icon: Icons.air,
                            label: "Gió",
                            value: Constants.getWindSpeed(weather.windSpeed, isMsSpeed)
                        ),
                        _buildStatItem(
                            icon: Icons.water_drop,
                            label: "Độ ẩm",
                            value: "${weather.humidity}%"
                        ),
                        _buildStatItem(
                            icon: Icons.speed,
                            label: "Áp suất",
                            value: "${weather.pressure} hPa"
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem(
                              icon: Icons.visibility,
                              label: "Tầm nhìn",
                              value: "${(weather.visibility ?? 0) / 1000} km"
                          ),
                          _buildStatItem(
                              icon: Icons.cloud,
                              label: "Mây",
                              value: "${weather.cloudiness}%"
                          ),
                          const SizedBox(width: 60),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatItem({required IconData icon, required String label, required String value}) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.5),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(icon, color: Colors.blueAccent, size: 26),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(color: Colors.black54, fontSize: 12),
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
        ),
      ],
    );
  }
}