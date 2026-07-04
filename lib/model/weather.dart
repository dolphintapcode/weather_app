import 'dart:convert';

class Weather {
  int id;
  String main;
  String description;
  Weather({required this.id, required this.main, required this.description});
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'main': main,
      'description': description,
    };
  }

  factory Weather.fromMap(Map<String, dynamic> map) {
    return Weather(
      id: map['id'] as int,
      main: map['main'] as String,
      description: map['description'] as String,
    );
  }
  String toJson() => json.encode(toMap());
  factory Weather.fromJson(String source) =>
      Weather.fromMap(json.decode(source) as Map<String, dynamic>);
}

class Main {
  num temp;
  num feelsLike;
  num tempMin;
  num tempMax;
  num pressure;
  num humidity;
  num seaLevel;
  num grndLevel;
  Main({
    required this.temp,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.pressure,
    required this.humidity,
    required this.seaLevel,
    required this.grndLevel,
  });
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'temp': temp,
      'feelsLike': feelsLike,
      'tempMin': tempMin,
      'tempMax': tempMax,
      'pressure': pressure,
      'humidity': humidity,
      'seaLevel': seaLevel,
      'grndLevel': grndLevel,
    };
  }

  factory Main.fromMap(Map<String, dynamic> map) {
    return Main(
      temp: map['temp'] as num? ?? 0,
      // Phải là feels_like mới khớp với API
      feelsLike: map['feels_like'] as num? ?? 0,
      tempMin: map['temp_min'] as num? ?? 0,
      tempMax: map['temp_max'] as num? ?? 0,
      pressure: map['pressure'] as num? ?? 0,
      humidity: map['humidity'] as num? ?? 0,
      // sea_level và grnd_level rất hay bị null từ API
      seaLevel: map['sea_level'] as num? ?? 0,
      grndLevel: map['grnd_level'] as num? ?? 0,
    );
  }
  String toJson() => json.encode(toMap());
  factory Main.fromJson(String source) =>
      Main.fromMap(json.decode(source) as Map<String, dynamic>);
}

class Wind {
  num speed;
  num deg;
  num gust;
  Wind({required this.speed, required this.deg, required this.gust});
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'speed': speed, 'deg': deg, 'gust': gust};
  }

  factory Wind.fromMap(Map<String, dynamic> map) {
    return Wind(
      speed: map['speed'] as num? ?? 0,
      deg: map['deg'] as num? ?? 0,
      // gust thường xuyên không có trong API nếu trời không có gió giật
      gust: map['gust'] as num? ?? 0,
    );
  }
  String toJson() => json.encode(toMap());
  factory Wind.fromJson(String source) =>
      Wind.fromMap(json.decode(source) as Map<String, dynamic>);
}

class WeatherData {
  int id;
  String name;
  List<Weather> weather;
  String base;
  Main main;
  int visibility;
  Wind wind;
  int cod;

  WeatherData({
    required this.id,
    required this.name,
    required this.weather,
    required this.base,
    required this.main,
    required this.visibility,
    required this.wind,
    required this.cod,
  });
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'weather': weather.map((x) => x.toMap()).toList(),
      'base': base,
      'main': main.toMap(),
      'visibility': visibility,
      'wind': wind.toMap(),
      'cod': cod,
    };
  }

  factory WeatherData.fromMap(Map<String, dynamic> map) {
    return WeatherData(
      id: map['id'] as int,
      name: map['name'] as String,
      weather: List<Weather>.from(
        (map['weather'] as List).map<Weather>(
          (x) => Weather.fromMap(x as Map<String, dynamic>),
        ),
      ),
      base: map['base'] as String,
      main: Main.fromMap(map['main'] as Map<String, dynamic>),
      visibility: map['visibility'] as int,
      wind: Wind.fromMap(map['wind'] as Map<String, dynamic>),
      cod: map['cod'] as int,
    );
  }
  String toJson() => json.encode(toMap());
  factory WeatherData.fromJson(String source) =>
      WeatherData.fromMap(json.decode(source) as Map<String, dynamic>);
}

class WeatherDetail {
  Main main;
  Weather weather;
  String dt_txt;
  WeatherDetail({
    required this.main,
    required this.weather,
    required this.dt_txt,
  });
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'main': main.toMap(),
      'weather': weather.toMap(),
      'dt_txt': dt_txt,
    };
  }

  factory WeatherDetail.fromMap(Map<String, dynamic> map) {
    return WeatherDetail(
      main: Main.fromMap(map['main'] as Map<String, dynamic>),
      weather: Weather.fromMap(map['weather'][0] as Map<String, dynamic>),
      dt_txt: map['dt_txt'] as String,
    );
  }
  String toJson() => json.encode(toMap());
  factory WeatherDetail.fromJson(String source) =>
      WeatherDetail.fromMap(json.decode(source) as Map<String, dynamic>);
}
