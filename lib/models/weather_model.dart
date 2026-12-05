// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class WeatherModel {
  final String cityName;
  final double currentTemp;
  final String currentSky;
  final int currentPressure;
  final double currentWindSpeed;
  final int currentHumidity;
  final List<dynamic> forecastList;
  WeatherModel({
    required this.cityName,
    required this.currentTemp,
    required this.currentSky,
    required this.currentPressure,
    required this.currentWindSpeed,
    required this.currentHumidity,
    this.forecastList = const [],
  });
  
  WeatherModel copyWith({
    String? cityName,
    double? currentTemp,
    String? currentSky,
    int? currentPressure,
    double? currentWindSpeed,
    int? currentHumidity,
    List<dynamic>? forecastList,
  }) {
    return WeatherModel(
      cityName: cityName ?? this.cityName,
      currentTemp: currentTemp ?? this.currentTemp,
      currentSky: currentSky ?? this.currentSky,
      currentPressure: currentPressure ?? this.currentPressure,
      currentWindSpeed: currentWindSpeed ?? this.currentWindSpeed,
      currentHumidity: currentHumidity ?? this.currentHumidity,
      forecastList: forecastList ?? this.forecastList,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cityName': cityName,
      'currentTemp': currentTemp,
      'currentSky': currentSky,
      'currentPressure': currentPressure,
      'currentWindSpeed': currentWindSpeed,
      'currentHumidity': currentHumidity,
      'list': forecastList,
    };
  }

  factory WeatherModel.fromMap(Map<String, dynamic> map) {
  final currentWeatherData = map['list'][0];

  // final currentTemp = currentWeatherData['main']['temp'];
  // final currentSky = currentWeatherData['weather'][0]['main'];
  // final currentPressure = currentWeatherData['main']['pressure']; // used to display the data on the screen
  // final currentWindSpeed = currentWeatherData['wind']['speed'];
  // final currentHumidity = currentWeatherData['main']['humidity'];
    return WeatherModel(
      cityName: map['city']['name'],
      currentTemp: currentWeatherData['main']['temp'],
      currentSky: currentWeatherData['weather'][0]['main'],
      currentPressure: currentWeatherData['main']['pressure'],
      currentWindSpeed: currentWeatherData['wind']['speed'],
      currentHumidity: currentWeatherData['main']['humidity'],
      forecastList: map['list'] ?? [],
    );
  }

  String toJson() => json.encode(toMap());

  factory WeatherModel.fromJson(String source) => WeatherModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'WeatherModel(cityName: $cityName, currentTemp: $currentTemp, currentSky: $currentSky, currentPressure: $currentPressure, currentWindSpeed: $currentWindSpeed, currentHumidity: $currentHumidity)';
  }

  @override
  bool operator ==(covariant WeatherModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.cityName == cityName &&
      other.currentTemp == currentTemp &&
      other.currentSky == currentSky &&
      other.currentPressure == currentPressure &&
      other.currentWindSpeed == currentWindSpeed &&
      other.currentHumidity == currentHumidity;
  }

  @override
  int get hashCode {
    return cityName.hashCode ^
      currentTemp.hashCode ^
      currentSky.hashCode ^
      currentPressure.hashCode ^
      currentWindSpeed.hashCode ^
      currentHumidity.hashCode ^
      forecastList.hashCode;
  }
}
