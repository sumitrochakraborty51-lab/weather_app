import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  static const String _geocodeUrl =
      'https://geocoding-api.open-meteo.com/v1/search';
  static const String _weatherUrl = 'https://api.open-meteo.com/v1/forecast';

  Future<WeatherModel> fetchWeather(String city) async {
    // Step 1: convert city name into latitude/longitude
    final geoUri = Uri.parse('$_geocodeUrl?name=$city&count=1');

    late final http.Response geoResponse;
    try {
      geoResponse = await http.get(geoUri).timeout(const Duration(seconds: 10));
    } catch (_) {
      throw Exception('No internet connection. Check your network.');
    }

    if (geoResponse.statusCode != 200) {
      throw Exception('Something went wrong. Try again later.');
    }

    final geoData = jsonDecode(geoResponse.body) as Map<String, dynamic>;
    final results = geoData['results'] as List<dynamic>?;

    if (results == null || results.isEmpty) {
      throw Exception('City not found. Try another search.');
    }

    final location = results[0] as Map<String, dynamic>;
    final double lat = (location['latitude'] as num).toDouble();
    final double lon = (location['longitude'] as num).toDouble();
    final String resolvedName = location['name'] as String;

    // Step 2: fetch current weather for those coordinates
    final weatherUri = Uri.parse(
      '$_weatherUrl?latitude=$lat&longitude=$lon&current=temperature_2m,relative_humidity_2m,wind_speed_10m,weather_code',
    );

    late final http.Response weatherResponse;
    try {
      weatherResponse = await http
          .get(weatherUri)
          .timeout(const Duration(seconds: 10));
    } catch (_) {
      throw Exception('No internet connection. Check your network.');
    }

    if (weatherResponse.statusCode != 200) {
      throw Exception('Something went wrong. Try again later.');
    }

    final weatherData =
        jsonDecode(weatherResponse.body) as Map<String, dynamic>;
    return WeatherModel.fromJson(weatherData, resolvedName);
  }
}
