import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/apps/utils/const.dart';
import 'package:weather_app/model/weather.dart';

class ApiReponsitories {
  static Future<WeatherData> callApiGetWeather(Position? position) async {
    try {
      final dio = Dio();
      final res = await dio.get(
        'https://api.openweathermap.org/data/2.5/weather?lat=${position?.latitude}&lon=${position?.longitude}&units=metric&appid=${MyKey.api_token}',
      );
      final data = res.data;
      WeatherData result = WeatherData.fromMap(data);
      // Gọi API ở đây, ví dụ:
      // final response = await http.get(Uri.parse('https://api.weather.com/...'));
      // Xử lý response và trả về dữ liệu cần thiết
      return result;
    } catch (e) {
      // Xử lý lỗi nếu có
      debugPrint('Lỗi khi gọi API: $e');
      rethrow;
    }
  }

  static Future<List<WeatherDetail>> callApiGetWeatherDetail(
    Position? position,
  ) async {
    try {
      final dio = Dio();
      final res = await dio.get(
        'https://api.openweathermap.org/data/2.5/forecast?lat=${position?.latitude}&lon=${position?.longitude}&units=metric&appid=${MyKey.api_token}',
      );
      final data = res.data['list'];
      List<WeatherDetail> result = List<WeatherDetail>.from(
        data.map((e) => WeatherDetail.fromMap(e)),
      );
      // Gọi API ở đây, ví dụ:
      // final response = await http.get(Uri.parse('https://api.weather.com/...'));
      // Xử lý response và trả về dữ liệu cần thiết
      return result;
    } catch (e) {
      // Xử lý lỗi nếu có
      debugPrint('Lỗi khi gọi API: $e');
      rethrow;
    }
  }
}
