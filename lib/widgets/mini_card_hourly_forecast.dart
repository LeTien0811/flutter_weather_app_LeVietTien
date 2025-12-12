import 'dart:ui';
import 'package:flutter/material.dart';

class MiniCardHourlyForecast extends StatefulWidget {
  final String nhietDo;
  final String ThoiTiet;
  final String icon;
  final String thoiGian;   

  const MiniCardHourlyForecast({
    super.key,
    required this.nhietDo,
    required this.ThoiTiet,
    required this.icon,
    required this.thoiGian,
  });

  @override
  State<MiniCardHourlyForecast> createState() => _MiniCardHourlyForecastState();
}

class _MiniCardHourlyForecastState extends State<MiniCardHourlyForecast> {
  bool _currentHour = false;

  @override
  void initState() {
    super.initState();
    checkCurrentHour();
  }

  void checkCurrentHour() {
    try {
      final now = DateTime.now();
      final inputHour = int.parse(widget.thoiGian.split(':')[0]); 
      _currentHour = (now.hour == inputHour);
    } catch (e) {
      _currentHour = false;
      print("Lỗi check giờ: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = _currentHour
        ? const Color.fromARGB(255, 87, 219, 25).withOpacity(0.6)
        : Colors.white.withOpacity(0.2);    

    final border = _currentHour
        ? Border.all(color: const Color.fromARGB(255, 87, 219, 25).withOpacity(0.2), width: 2)
        : Border.all(color: Colors.black.withOpacity(0.2), width: 1);

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: border,
        boxShadow: _currentHour 
          ? [BoxShadow(color: Colors.blue.withOpacity(0.5), blurRadius: 10)] 
          : [],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0), 
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.thoiGian, 
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold
                  ),
                ),

                Image.network(
                  'https://openweathermap.org/img/wn/${widget.icon}@2x.png',
                  width: 40,
                  fit: BoxFit.fitWidth,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.cloud, size: 30, color: Colors.grey);
                  },
                ),

                Text(
                  widget.ThoiTiet,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: _currentHour ? FontWeight.bold : FontWeight.normal,
                  ),
                ),

                SizedBox(height: 10,),
                
                Text(
                  widget.nhietDo,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: _currentHour ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}