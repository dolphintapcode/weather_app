import 'package:flutter/material.dart';
import 'package:weather_app/gen/assets.gen.dart';

class HomeDetailWeather extends StatelessWidget {
  const HomeDetailWeather({
    super.key,
    required this.humidity,
    required this.speedWind,
  });

  final num humidity;
  final num speedWind;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Column(
          children: [
            Image.asset(Assets.icons.vector.path),
            Text(
              '${speedWind}km/h',
              style: TextStyle(fontSize: 21, color: Colors.white),
            ),
          ],
        ),
        Column(
          children: [
            Image.asset(Assets.icons.humidity1.path),
            Text(
              '$humidity%',
              style: TextStyle(fontSize: 21, color: Colors.white),
            ),
          ],
        ),
      ],
    );
  }
}
