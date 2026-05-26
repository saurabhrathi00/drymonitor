class WeatherData {
  final double humidity;
  final double temperature;
  final String condition;
  final String cityName;
  final String source;

  const WeatherData({
    required this.humidity,
    required this.temperature,
    required this.condition,
    required this.cityName,
    this.source = 'unknown',
  });

  factory WeatherData.fromOpenMeteo(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    return WeatherData(
      humidity: (current['relative_humidity_2m'] as num).toDouble(),
      temperature: (current['temperature_2m'] as num).toDouble(),
      condition: _weatherCodeToCondition(current['weather_code'] as int? ?? 0),
      cityName: '',
      source: 'Open-Meteo',
    );
  }

  factory WeatherData.fromOpenWeatherMap(Map<String, dynamic> json) {
    return WeatherData(
      humidity: (json['main']['humidity'] as num).toDouble(),
      temperature: (json['main']['temp'] as num).toDouble(),
      condition: json['weather'][0]['main'] as String,
      cityName: json['name'] as String,
      source: 'OpenWeatherMap',
    );
  }

  factory WeatherData.fromSevenTimer(Map<String, dynamic> json) {
    final series = json['dataseries'] as List;
    if (series.isEmpty) throw const FormatException('Empty 7Timer response');
    final first = series[0] as Map<String, dynamic>;
    return WeatherData(
      humidity: (first['rh2m'] as num).toDouble(),
      temperature: (first['temp2m'] as num).toDouble(),
      condition: (first['prec_type'] as String?) ?? 'Clear',
      cityName: '',
      source: '7Timer',
    );
  }

  static String _weatherCodeToCondition(int code) {
    if (code == 0) return 'Clear';
    if (code <= 3) return 'Cloudy';
    if (code <= 49) return 'Fog';
    if (code <= 69) return 'Rain';
    if (code <= 79) return 'Snow';
    if (code <= 99) return 'Thunderstorm';
    return 'Unknown';
  }
}
