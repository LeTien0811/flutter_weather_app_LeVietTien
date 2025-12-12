import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:weather_app/models/forecast_model.dart';
import 'package:weather_app/providers/weather_provider.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/utils/constants.dart';
import 'package:weather_app/widgets/mini_card_hourly_forecast.dart';

class HourlyForecastList extends StatefulWidget {
  final List<ForecastModel> data;
  const HourlyForecastList({super.key, required this.data});

  @override
  State<HourlyForecastList> createState() => _HourlyForecastListState();
}

class _HourlyForecastListState extends State<HourlyForecastList> {
  final ItemScrollController _itemScrollController = ItemScrollController();
  final DateFormat displayFormat = DateFormat('HH:mm');
  List<ForecastModel> today = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollToCurrentHour();
    });
  }

  @override
  void didUpdateWidget(covariant HourlyForecastList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.data != oldWidget.data) {
      // Đợi UI render lại list mới rồi mới scroll
      WidgetsBinding.instance.addPostFrameCallback((_) {
        scrollToCurrentHour();
      });
    }
  }

  void scrollToCurrentHour() {
    if (widget.data.isEmpty) return;
    DateTime now = DateTime.now().toLocal();
    int targetIndex = 0;
    bool found = false;

    setState(() {
      today = widget.data.where((i) {
        return now.day == i.dateTime.day && now.month == i.dateTime.month && now.year == i.dateTime.year;
      }).toList();
      // today.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    });

    if(today.isEmpty) {
      return;
    }
    print(today);
    // int foundIndex = today.indexWhere((item) => item.dateTime.hour >= now.hour);
    // if (foundIndex != -1) {
    //   if ((today[foundIndex].dateTime.hour - now.hour).abs() <= 3) {
    //     targetIndex = foundIndex;
    //   } else {
    //     targetIndex = 0;
    //   }
    // } else {
    //   targetIndex = today.length - 1;
    // }
    //
    // if (targetIndex < 0) targetIndex = 0;
    // if (targetIndex >= today.length) targetIndex = today.length - 1;
    //
    // if (_itemScrollController.isAttached) {
    //   _itemScrollController.scrollTo(
    //     index: targetIndex,
    //     duration: const Duration(seconds: 1),
    //     curve: Curves.easeInOut,
    //     alignment: 0.05,
    //   );
    // }
  }

  @override
  Widget build(BuildContext context) {
    if (today.length < 0) {
      return SizedBox.shrink();
    }

    return Consumer<WeatherProvider>(
      builder: (context, provider, child) => Container(
        height: 260,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.black,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Text('Dự Báo Hôm Nay', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 17),),
            SizedBox(height: 10),
            Expanded(
              child: ScrollablePositionedList.builder(
                scrollDirection: Axis.horizontal,
                itemCount: today.length,
                itemScrollController: _itemScrollController,
                itemBuilder: (context, index) {
                  if (index < 0 || index >= today.length) {
                    return const SizedBox();
                  }
                  final item = today[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: MiniCardHourlyForecast(
                      nhietDo: "${Constants.getTemperature(item.temperature, provider.setting!.isCelsius)}",
                      icon: WeatherService(apiKey: '').getIconUrl(item.icon),
                      ThoiTiet: item.description,
                      thoiGian: Constants.getTime(item.dateTime, provider.setting!.is24HourFormat),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      )
    );
  }
}
