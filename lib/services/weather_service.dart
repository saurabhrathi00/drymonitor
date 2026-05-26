import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';
import '../models/weather_data.dart';

class WeatherService {
  final http.Client _client;

  WeatherService({http.Client? client}) : _client = client ?? http.Client();

  Future<WeatherData> fetchWeather(double lat, double lon) async {
    final errors = <String>[];

    // Try all APIs — first successful response wins
    for (final fetcher in [
      () => _fromOpenMeteo(lat, lon),
      () => _fromOpenWeatherMap(lat, lon),
      () => _fromSevenTimer(lat, lon),
    ]) {
      try {
        return await fetcher();
      } catch (e) {
        errors.add(e.toString());
      }
    }

    throw WeatherServiceException(
      'All weather sources failed:\n${errors.join('\n')}',
    );
  }

  Future<WeatherData> _fromOpenMeteo(double lat, double lon) async {
    final uri = Uri.parse(
      '${ApiConstants.openMeteoBaseUrl}/forecast'
      '?latitude=$lat&longitude=$lon'
      '&current=temperature_2m,relative_humidity_2m,weather_code',
    );
    final response = await _client.get(uri).timeout(
          const Duration(seconds: 8),
        );
    if (response.statusCode != 200) {
      throw WeatherServiceException('Open-Meteo: ${response.statusCode}');
    }
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return WeatherData.fromOpenMeteo(json);
  }

  Future<WeatherData> _fromOpenWeatherMap(double lat, double lon) async {
    if (ApiConstants.openWeatherMapKey == 'YOUR_API_KEY_HERE') {
      throw const WeatherServiceException('OpenWeatherMap: no API key configured');
    }
    final uri = Uri.parse(
      '${ApiConstants.openWeatherMapBaseUrl}/weather'
      '?lat=$lat&lon=$lon'
      '&appid=${ApiConstants.openWeatherMapKey}'
      '&units=metric',
    );
    final response = await _client.get(uri).timeout(
          const Duration(seconds: 8),
        );
    if (response.statusCode != 200) {
      throw WeatherServiceException('OpenWeatherMap: ${response.statusCode}');
    }
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return WeatherData.fromOpenWeatherMap(json);
  }

  Future<WeatherData> _fromSevenTimer(double lat, double lon) async {
    final uri = Uri.parse(
      '${ApiConstants.sevenTimerBaseUrl}'
      '?lon=$lon&lat=$lat&product=civil&output=json',
    );
    final response = await _client.get(uri).timeout(
          const Duration(seconds: 8),
        );
    if (response.statusCode != 200) {
      throw WeatherServiceException('7Timer: ${response.statusCode}');
    }
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return WeatherData.fromSevenTimer(json);
  }

  void dispose() => _client.close();
}

class WeatherServiceException implements Exception {
  final String message;
  const WeatherServiceException(this.message);

  @override
  String toString() => message;
}
