import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/apps/themes/theme_custom.dart';
import 'package:weather_app/page/bottom_navigation_custom/bottom_custom.dart';
import 'package:weather_app/providers/weather_provider.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.positionCurrent});

  final Position positionCurrent;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherProvider()..updatePosition(positionCurrent),
      child: MaterialApp(
        navigatorKey: navigatorKey,
        theme: ThemeCustom.lightTheme,
        debugShowCheckedModeBanner: false,
        home: BottomNavigationCustom(),
      ),
    );
  }
}
