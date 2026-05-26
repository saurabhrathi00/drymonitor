import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/dryness_result.dart';
import '../models/room_input.dart';
import '../models/weather_data.dart';
import '../services/dryness_calculator.dart';
import '../services/location_service.dart';
import '../services/weather_service.dart';

// Theme
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

// Services
final locationServiceProvider = Provider((ref) => LocationService());
final weatherServiceProvider = Provider((ref) => WeatherService());
final drynessCalculatorProvider = Provider((ref) => DrynessCalculator());

// Room Input State
final roomInputProvider = StateNotifierProvider<RoomInputNotifier, RoomInput>(
  (ref) => RoomInputNotifier(),
);

class RoomInputNotifier extends StateNotifier<RoomInput> {
  RoomInputNotifier() : super(const RoomInput());

  void setRoomSize(RoomSize size) => state = state.copyWith(roomSize: size);
  void setAcType(AcType type) => state = state.copyWith(acType: type);
  void setAcCapacity(AcCapacity cap) => state = state.copyWith(acCapacity: cap);
  void setRuntimeHours(int hours) =>
      state = state.copyWith(runtimeHours: hours);
  void setWindowStatus(WindowStatus status) =>
      state = state.copyWith(windowStatus: status);
}

// Analysis State
enum AnalysisStatus { idle, loading, success, error }

class AnalysisState {
  final AnalysisStatus status;
  final WeatherData? weather;
  final DrynessResult? result;
  final String? error;
  final double progress;

  const AnalysisState({
    this.status = AnalysisStatus.idle,
    this.weather,
    this.result,
    this.error,
    this.progress = 0,
  });

  AnalysisState copyWith({
    AnalysisStatus? status,
    WeatherData? weather,
    DrynessResult? result,
    String? error,
    double? progress,
  }) {
    return AnalysisState(
      status: status ?? this.status,
      weather: weather ?? this.weather,
      result: result ?? this.result,
      error: error ?? this.error,
      progress: progress ?? this.progress,
    );
  }
}

final analysisProvider =
    StateNotifierProvider<AnalysisNotifier, AnalysisState>(
  (ref) => AnalysisNotifier(ref),
);

class AnalysisNotifier extends StateNotifier<AnalysisState> {
  final Ref _ref;

  AnalysisNotifier(this._ref) : super(const AnalysisState());

  Future<void> analyze() async {
    state = const AnalysisState(
      status: AnalysisStatus.loading,
      progress: 0,
    );

    try {
      // Step 1: Get location
      final locationService = _ref.read(locationServiceProvider);
      final position = await locationService.getCurrentPosition();
      state = state.copyWith(progress: 0.2);

      // Step 2: Fetch weather
      state = state.copyWith(progress: 0.5);
      final weatherService = _ref.read(weatherServiceProvider);
      final weather = await weatherService.fetchWeather(
        position.latitude,
        position.longitude,
      );

      // Step 3: Calculate dryness
      state = state.copyWith(progress: 0.8, weather: weather);
      final calculator = _ref.read(drynessCalculatorProvider);
      final input = _ref.read(roomInputProvider);
      final result = calculator.calculate(input, weather);

      // Step 4: Done
      await Future.delayed(const Duration(milliseconds: 500));
      state = AnalysisState(
        status: AnalysisStatus.success,
        weather: weather,
        result: result,
        progress: 1.0,
      );
    } catch (e) {
      state = AnalysisState(
        status: AnalysisStatus.error,
        error: e.toString(),
      );
    }
  }

  void setMockResult(DrynessLevel level) {
    final (humidity, outdoor, temp, label) = switch (level) {
      DrynessLevel.high => (22.0, 30.0, 44.0, 'Delhi'),
      DrynessLevel.moderate => (38.0, 55.0, 32.0, 'Sydney'),
      DrynessLevel.good => (55.0, 72.0, 28.0, 'Bangalore'),
    };
    state = AnalysisState(
      status: AnalysisStatus.success,
      weather: WeatherData(
        humidity: outdoor,
        temperature: temp,
        condition: 'Clear',
        cityName: label,
        source: 'Preview',
      ),
      result: DrynessResult(
        estimatedIndoorHumidity: humidity,
        outdoorHumidity: outdoor,
        temperature: temp,
        runtimeHours: 8,
        level: level,
      ),
      progress: 1.0,
    );
  }

  void reset() => state = const AnalysisState();
}
