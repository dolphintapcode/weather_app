import 'package:flutter/widgets.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/model/weather.dart';
import 'package:weather_app/reponsitories/api_reponsitories.dart';

class WeatherProvider extends ChangeNotifier {
  Position? position;
  String nameCity = 'Hà Nội';

  void updatePosition(Position positionCurrent) {
    position = positionCurrent;
    notifyListeners();
  }

  Future<WeatherData> getWeatherCurrent() async {
    WeatherData result = await ApiReponsitories.callApiGetWeather(position);
    nameCity = result.name;
    notifyListeners();
    return result;
  }

  Future<List<WeatherDetail>> getWeatherDetail() async {
    List<WeatherDetail> result = await ApiReponsitories.callApiGetWeatherDetail(
      position,
    );
    return result;
  }
}
