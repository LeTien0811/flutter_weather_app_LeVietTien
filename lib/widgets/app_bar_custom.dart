import 'package:flutter/material.dart';
import 'package:weather_app/screens/search_screen.dart';
import 'package:weather_app/screens/setting_screen.dart';

class AppBarCustom extends StatelessWidget implements PreferredSizeWidget {
  final double height;
  const AppBarCustom({super.key, this.height = kToolbarHeight});

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => SearchScreen()));
        }, icon: Icon(Icons.search)),
      title: Text('Thời Tiết'),
      actions: [IconButton(onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsScreen()));
      }, icon: Icon(Icons.settings))],
    );
  }
}
