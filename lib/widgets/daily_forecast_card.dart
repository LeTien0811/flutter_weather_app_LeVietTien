import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/models/forecast_model.dart';
import 'package:weather_app/providers/weather_provider.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/utils/constants.dart';

class DailyForecastCard extends StatefulWidget {
  final List<ForecastModel> forecast;
  const DailyForecastCard({super.key, required this.forecast});

  @override
  State<DailyForecastCard> createState() => _DailyForecastCardState();
}

class _DailyForecastCardState extends State<DailyForecastCard> {
  List<Map<String, dynamic>> _dailyForcast = [];

  void processDataList() {
    try {
      Map<String, dynamic> tempMap = {};
      for (var i in widget.forecast) {
        String dateKey = DateFormat('yyyy-MM-dd').format(i.dateTime);
        if (!tempMap.containsKey(dateKey)) {
          tempMap[dateKey] = {
            'date': i.dateTime,
            'temp': i.temperature,
            'temp_max': i.tempMax,
            'temp_min': i.tempMin,
            'icon': i.icon,
            'description': i.description,
          };
        } else {
          tempMap[dateKey]['temp_min'] = i.tempMin < tempMap[dateKey]['temp_min']
              ? i.tempMin
              : tempMap[dateKey]['temp_min'];
          tempMap[dateKey]['temp_max'] = i.tempMax > tempMap[dateKey]['temp_max']
              ? i.tempMax
              : tempMap[dateKey]['temp_max'];
        }
      }
      
      List<Map<String, dynamic>> sortedList = List<Map<String, dynamic>>.from(
        tempMap.values,
      );
      sortedList.sort((a, b) {
        DateTime dateA = a['date'];
        DateTime dateB = b['date'];
        return dateA.compareTo(dateB);
      });
      setState(() {
        _dailyForcast = sortedList;
      });
    } catch (e) {
      print('loi khi loc ngay $e');
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    processDataList();
  }

  @override
  void didUpdateWidget(covariant DailyForecastCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.forecast != oldWidget.forecast) {
      processDataList();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_dailyForcast.isEmpty) return SizedBox.shrink();

    return Consumer<WeatherProvider>(
      builder: (context, provider, child) => Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Text(
              'Dự Báo Những Ngày Tới',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 17,
              ),
            ),
            SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                mainAxisSize: MainAxisSize.min,
                children: _dailyForcast.map((i) {
                  return Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 3,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.black.withOpacity(0.2),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white.withOpacity(0.2),
                    ),
                    height: 230,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Text(
                                Constants.getDayOfWeek(i['date']),
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(height: 10),
                              Text(
                                Constants.formatDateVN(i['date']),
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(height: 10),
                              Image.network(
                                'https://openweathermap.org/img/wn/${i['icon']}@2x.png',
                                width: 60,
                                fit: BoxFit.fitWidth,
                                // loi ko load dc ko co mạng
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(Icons.cloud, size: 60, color: Colors.grey);
                                },
                              ),
                              SizedBox(height: 10),
                              Text(
                                i['description'],
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "${Constants.getTemperature(i['temp_min'], provider.setting!.isCelsius)} / ${Constants.getTemperature(i['temp_max'], provider.setting!.isCelsius)}",
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
