import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/providers/weather_provider.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/utils/constants.dart';

class CurrentWeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const CurrentWeatherCard({required this.weather});

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(
        builder: (context, provider, child) => Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: Colors.black.withOpacity(0.2),
                  width: 1
              ),
              color: Colors.white.withOpacity(0.2),
            ),

            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Text(
                        weather.cityName,
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        '${Constants.getDayOfWeek(weather.dateTime)}',
                        style: TextStyle(
                          fontSize: 28,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                      Image.network(
                        'https://openweathermap.org/img/wn/${weather.icon}@2x.png',
                        width: 100,
                        fit: BoxFit.fitWidth,
                        // loi ko load dc ko co mạng
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.cloud, size: 80, color: Colors.grey);
                        },
                      ),

                      Text(
                        Constants.getTemperature(weather.temperature, provider.setting!.isCelsius),
                        style: TextStyle(fontSize: 40, color: Colors.black),
                      ),

                      Text(
                        weather.description.toUpperCase(),
                        style: TextStyle(fontSize: 20, color: Colors.black),
                      ),
                      Text(
                        'Feels like ${Constants.getTemperature(weather.temperature, provider.setting!.isCelsius)}',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),

                      SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem(
                              icon: Icons.air,
                              label: "Gió",
                              value: Constants.getWindSpeed(weather.windSpeed, provider.setting!.isMsSpeed)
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

                      SizedBox(height: 10),

                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildStatItem(
                                icon: Icons.remove_red_eye_sharp,
                                label: "Tầm nhìn",
                                value: Constants.getWindSpeed(weather.visibility!.toDouble(), provider.setting!.isMsSpeed)
                            ),
                            _buildStatItem(
                                icon: Icons.cloud_rounded,
                                label: "Mật độ mây",
                                value: "${weather.cloudiness}"
                            ),

                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            )
        ),
    );
  }
  Widget _buildStatItem({required IconData icon, required String label, required String value}) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.blue[50],
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(icon, color: Colors.blue, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }
}
