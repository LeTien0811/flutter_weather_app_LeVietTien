import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/providers/weather_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Cài đặt"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Consumer<WeatherProvider>(
        builder: (context, settings, child) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text("Đơn vị", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 10),

              // 1. Cài đặt Nhiệt độ
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: SwitchListTile(
                  title: const Text("Đơn vị nhiệt độ"),
                  subtitle: Text(settings.setting!.isCelsius ? "Độ C (°C)" : "Độ F (°F)"),
                  secondary: const Icon(Icons.thermostat, color: Colors.orange),
                  value: settings.setting!.isCelsius,
                  onChanged: (value) => settings.toggleTemperature(value),
                ),
              ),
              const SizedBox(height: 10),

              // 2. Cài đặt Tốc độ gió
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: SwitchListTile(
                  title: const Text("Tốc độ gió"),
                  subtitle: Text(settings.setting!.isMsSpeed ? "Mét/giây (m/s)" : "Kilômét/giờ (km/h)"),
                  secondary: const Icon(Icons.air, color: Colors.blue),
                  value: settings.setting!.isMsSpeed,
                  onChanged: (value) => settings.toggleWindSpeed(value),
                ),
              ),

              const SizedBox(height: 20),
              const Text("Hiển thị", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 10),

              // 3. Cài đặt Định dạng giờ
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: SwitchListTile(
                  title: const Text("Định dạng giờ"),
                  subtitle: Text(settings.setting!.is24HourFormat ? "24 giờ (13:00)" : "12 giờ (1:00 PM)"),
                  secondary: const Icon(Icons.access_time, color: Colors.green),
                  value: settings.setting!.is24HourFormat,
                  onChanged: (value) => settings.toggleTimeFormat(value),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}