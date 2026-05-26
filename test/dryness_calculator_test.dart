import 'package:flutter_test/flutter_test.dart';

import 'package:ac_dryness_tester/models/dryness_result.dart';
import 'package:ac_dryness_tester/models/room_input.dart';
import 'package:ac_dryness_tester/models/weather_data.dart';
import 'package:ac_dryness_tester/services/dryness_calculator.dart';

void main() {
  late DrynessCalculator calculator;

  setUp(() {
    calculator = DrynessCalculator();
  });

  WeatherData weather(double humidity, double temp, [String city = 'Test']) {
    return WeatherData(
      humidity: humidity,
      temperature: temp,
      condition: 'Clear',
      cityName: city,
      source: 'test',
    );
  }

  RoomInput input({
    RoomSize roomSize = RoomSize.medium,
    AcType acType = AcType.split,
    AcCapacity acCapacity = AcCapacity.onePointFive,
    int runtimeHours = 8,
    WindowStatus windowStatus = WindowStatus.mostlyClosed,
  }) {
    return RoomInput(
      roomSize: roomSize,
      acType: acType,
      acCapacity: acCapacity,
      runtimeHours: runtimeHours,
      windowStatus: windowStatus,
    );
  }

  group('Algorithm sanity checks', () {
    test('indoor humidity should always be between 15% and 95%', () {
      for (final hum in [10.0, 30.0, 50.0, 70.0, 90.0, 100.0]) {
        for (final hours in [1, 4, 8, 12, 16]) {
          for (final cap in AcCapacity.values) {
            for (final room in RoomSize.values) {
              final result = calculator.calculate(
                input(runtimeHours: hours, acCapacity: cap, roomSize: room),
                weather(hum, 35),
              );
              expect(result.estimatedIndoorHumidity, greaterThanOrEqualTo(15.0),
                  reason: 'hum=$hum hours=$hours cap=$cap room=$room');
              expect(result.estimatedIndoorHumidity, lessThanOrEqualTo(95.0),
                  reason: 'hum=$hum hours=$hours cap=$cap room=$room');
            }
          }
        }
      }
    });

    test('indoor humidity should always be <= outdoor humidity', () {
      for (final hum in [30.0, 50.0, 70.0, 90.0]) {
        final result = calculator.calculate(input(), weather(hum, 35));
        expect(result.estimatedIndoorHumidity, lessThanOrEqualTo(hum),
            reason: 'outdoor=$hum indoor=${result.estimatedIndoorHumidity}');
      }
    });

    test('more hours = lower indoor humidity', () {
      final result2h = calculator.calculate(
          input(runtimeHours: 2), weather(70, 35));
      final result8h = calculator.calculate(
          input(runtimeHours: 8), weather(70, 35));
      final result14h = calculator.calculate(
          input(runtimeHours: 14), weather(70, 35));

      expect(result8h.estimatedIndoorHumidity,
          lessThan(result2h.estimatedIndoorHumidity));
      expect(result14h.estimatedIndoorHumidity,
          lessThan(result8h.estimatedIndoorHumidity));
    });

    test('bigger AC = drier room', () {
      final r1ton = calculator.calculate(
          input(acCapacity: AcCapacity.oneTon), weather(65, 34));
      final r15ton = calculator.calculate(
          input(acCapacity: AcCapacity.onePointFive), weather(65, 34));
      final r2ton = calculator.calculate(
          input(acCapacity: AcCapacity.twoPlus), weather(65, 34));

      expect(r15ton.estimatedIndoorHumidity,
          lessThan(r1ton.estimatedIndoorHumidity));
      expect(r2ton.estimatedIndoorHumidity,
          lessThan(r15ton.estimatedIndoorHumidity));
    });

    test('smaller room = drier', () {
      final small = calculator.calculate(
          input(roomSize: RoomSize.small), weather(65, 34));
      final medium = calculator.calculate(
          input(roomSize: RoomSize.medium), weather(65, 34));
      final large = calculator.calculate(
          input(roomSize: RoomSize.large), weather(65, 34));

      expect(small.estimatedIndoorHumidity,
          lessThan(medium.estimatedIndoorHumidity));
      expect(medium.estimatedIndoorHumidity,
          lessThan(large.estimatedIndoorHumidity));
    });

    test('open windows = less drying', () {
      final closed = calculator.calculate(
          input(windowStatus: WindowStatus.mostlyClosed), weather(65, 34));
      final partial = calculator.calculate(
          input(windowStatus: WindowStatus.partiallyOpen), weather(65, 34));
      final open = calculator.calculate(
          input(windowStatus: WindowStatus.open), weather(65, 34));

      expect(partial.estimatedIndoorHumidity,
          greaterThan(closed.estimatedIndoorHumidity));
      expect(open.estimatedIndoorHumidity,
          greaterThan(partial.estimatedIndoorHumidity));
    });

    test('split AC dries more than window AC dries more than portable', () {
      final split = calculator.calculate(
          input(acType: AcType.split), weather(65, 34));
      final window = calculator.calculate(
          input(acType: AcType.window), weather(65, 34));
      final portable = calculator.calculate(
          input(acType: AcType.portable), weather(65, 34));

      expect(split.estimatedIndoorHumidity,
          lessThan(window.estimatedIndoorHumidity));
      expect(window.estimatedIndoorHumidity,
          lessThan(portable.estimatedIndoorHumidity));
    });

    test('diminishing returns — 10th hour has less effect than 1st hour', () {
      final base = calculator.calculate(
          input(runtimeHours: 0), weather(70, 34));
      final h1 = calculator.calculate(
          input(runtimeHours: 1), weather(70, 34));
      final h9 = calculator.calculate(
          input(runtimeHours: 9), weather(70, 34));
      final h10 = calculator.calculate(
          input(runtimeHours: 10), weather(70, 34));

      final firstHourDrop = base.estimatedIndoorHumidity -
          h1.estimatedIndoorHumidity;
      final tenthHourDrop = h9.estimatedIndoorHumidity -
          h10.estimatedIndoorHumidity;

      expect(tenthHourDrop, lessThan(firstHourDrop),
          reason: 'Diminishing returns: 10th hour ($tenthHourDrop%) should '
              'dry less than 1st hour ($firstHourDrop%)');
    });
  });

  group('Classification thresholds', () {
    test('below 30% = high risk', () {
      // Force very low humidity: dry climate + long runtime + small room + big AC
      final result = calculator.calculate(
        input(
          roomSize: RoomSize.small,
          acCapacity: AcCapacity.twoPlus,
          runtimeHours: 12,
          windowStatus: WindowStatus.mostlyClosed,
        ),
        weather(38, 42),
      );
      expect(result.level, DrynessLevel.high);
      expect(result.estimatedIndoorHumidity, lessThan(30));
    });

    test('30-45% = moderate risk', () {
      final result = calculator.calculate(
        input(
          roomSize: RoomSize.medium,
          acCapacity: AcCapacity.onePointFive,
          runtimeHours: 6,
        ),
        weather(55, 32),
      );
      expect(result.level, DrynessLevel.moderate,
          reason: 'Indoor humidity: ${result.estimatedIndoorHumidity}%');
      expect(result.estimatedIndoorHumidity, greaterThanOrEqualTo(30));
      expect(result.estimatedIndoorHumidity, lessThan(45));
    });

    test('above 45% = good', () {
      final result = calculator.calculate(
        input(
          roomSize: RoomSize.large,
          acCapacity: AcCapacity.oneTon,
          runtimeHours: 2,
          windowStatus: WindowStatus.partiallyOpen,
        ),
        weather(80, 30),
      );
      expect(result.level, DrynessLevel.good);
      expect(result.estimatedIndoorHumidity, greaterThanOrEqualTo(45));
    });
  });

  // ───────────────────────────────────────────────
  // REAL-WORLD SCENARIOS — cities across climates
  // ───────────────────────────────────────────────

  group('🌍 Real-world: Hot & Humid regions', () {
    test('Mumbai, India — monsoon (85% humidity, 30°C, 8h split AC)', () {
      final result = calculator.calculate(
        input(runtimeHours: 8, acCapacity: AcCapacity.onePointFive),
        weather(85, 30, 'Mumbai'),
      );
      // Very humid outside, AC should bring it down significantly
      // but still comfortable because starting point is high
      print('Mumbai monsoon: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.estimatedIndoorHumidity, greaterThan(40));
      expect(result.estimatedIndoorHumidity, lessThan(75));
      expect(result.level, isNot(DrynessLevel.high),
          reason: 'Mumbai monsoon should NOT be dry — too much outdoor moisture');
    });

    test('Singapore — typical day (84% humidity, 31°C, 10h split AC)', () {
      final result = calculator.calculate(
        input(runtimeHours: 10, acCapacity: AcCapacity.onePointFive),
        weather(84, 31, 'Singapore'),
      );
      print('Singapore: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.estimatedIndoorHumidity, greaterThan(35));
      expect(result.estimatedIndoorHumidity, lessThan(70));
    });

    test('Bangkok, Thailand — hot season (75% humidity, 35°C, 12h split AC)', () {
      final result = calculator.calculate(
        input(runtimeHours: 12, acCapacity: AcCapacity.twoPlus),
        weather(75, 35, 'Bangkok'),
      );
      print('Bangkok: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.estimatedIndoorHumidity, greaterThan(25));
      expect(result.estimatedIndoorHumidity, lessThan(60));
    });

    test('Dubai — summer (55% humidity, 42°C, 14h split AC, small room)', () {
      final result = calculator.calculate(
        input(
          runtimeHours: 14,
          acCapacity: AcCapacity.twoPlus,
          roomSize: RoomSize.small,
        ),
        weather(55, 42, 'Dubai'),
      );
      print('Dubai summer: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      // Long runtime in already moderate humidity → should be dry
      expect(result.estimatedIndoorHumidity, lessThan(35));
      expect(result.level, isNot(DrynessLevel.good),
          reason: 'Dubai 14h AC in small room should cause noticeable dryness');
    });
  });

  group('🏜️ Real-world: Hot & Dry regions', () {
    test('Rajasthan, India — summer (20% humidity, 45°C, 10h split AC)', () {
      final result = calculator.calculate(
        input(runtimeHours: 10, acCapacity: AcCapacity.onePointFive),
        weather(20, 45, 'Jaisalmer'),
      );
      print('Rajasthan: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      // Already bone-dry outside, AC makes it worse
      expect(result.level, DrynessLevel.high,
          reason: 'Desert + long AC = extreme dryness');
      expect(result.estimatedIndoorHumidity, lessThan(20));
    });

    test('Riyadh, Saudi Arabia — summer (12% humidity, 46°C, 16h AC)', () {
      final result = calculator.calculate(
        input(
          runtimeHours: 16,
          acCapacity: AcCapacity.twoPlus,
          roomSize: RoomSize.medium,
        ),
        weather(12, 46, 'Riyadh'),
      );
      print('Riyadh: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.level, DrynessLevel.high);
      // Should hit the 15% floor
      expect(result.estimatedIndoorHumidity, equals(15.0));
    });

    test('Phoenix, Arizona — summer (15% humidity, 43°C, 12h split AC)', () {
      final result = calculator.calculate(
        input(runtimeHours: 12, acCapacity: AcCapacity.twoPlus),
        weather(15, 43, 'Phoenix'),
      );
      print('Phoenix: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.level, DrynessLevel.high);
      expect(result.estimatedIndoorHumidity, equals(15.0));
    });

    test('Cairo, Egypt — summer (25% humidity, 38°C, 8h window AC)', () {
      final result = calculator.calculate(
        input(
          runtimeHours: 8,
          acType: AcType.window,
          acCapacity: AcCapacity.onePointFive,
        ),
        weather(25, 38, 'Cairo'),
      );
      print('Cairo: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.level, DrynessLevel.high);
    });
  });

  group('🌲 Real-world: Temperate / Comfortable regions', () {
    test('London, UK — summer (65% humidity, 22°C, 4h portable AC)', () {
      final result = calculator.calculate(
        input(
          runtimeHours: 4,
          acType: AcType.portable,
          acCapacity: AcCapacity.oneTon,
        ),
        weather(65, 22, 'London'),
      );
      print('London: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.level, DrynessLevel.good,
          reason: 'Mild use in moderate climate should be fine');
      expect(result.estimatedIndoorHumidity, greaterThan(50));
    });

    test('Tokyo, Japan — summer (72% humidity, 32°C, 8h split AC)', () {
      final result = calculator.calculate(
        input(runtimeHours: 8),
        weather(72, 32, 'Tokyo'),
      );
      print('Tokyo: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.estimatedIndoorHumidity, greaterThan(30));
      expect(result.estimatedIndoorHumidity, lessThan(60));
    });

    test('Sydney, Australia — summer (60% humidity, 28°C, 6h split AC)', () {
      final result = calculator.calculate(
        input(runtimeHours: 6, acCapacity: AcCapacity.onePointFive),
        weather(60, 28, 'Sydney'),
      );
      print('Sydney: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.estimatedIndoorHumidity, greaterThan(30));
      expect(result.estimatedIndoorHumidity, lessThan(55));
    });

    test('New York — summer (70% humidity, 30°C, 8h window AC)', () {
      final result = calculator.calculate(
        input(runtimeHours: 8, acType: AcType.window),
        weather(70, 30, 'New York'),
      );
      print('New York: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.estimatedIndoorHumidity, greaterThan(30));
    });
  });

  group('🇮🇳 Real-world: Indian cities across seasons', () {
    test('Delhi — peak summer (30% humidity, 44°C, 12h split AC, small room)', () {
      final result = calculator.calculate(
        input(
          runtimeHours: 12,
          roomSize: RoomSize.small,
          acCapacity: AcCapacity.onePointFive,
        ),
        weather(30, 44, 'Delhi'),
      );
      print('Delhi summer: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.level, DrynessLevel.high,
          reason: 'Delhi summer with long AC = very dry');
    });

    test('Delhi — monsoon (78% humidity, 33°C, 6h split AC)', () {
      final result = calculator.calculate(
        input(runtimeHours: 6),
        weather(78, 33, 'Delhi'),
      );
      print('Delhi monsoon: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.level, isNot(DrynessLevel.high),
          reason: 'Monsoon humidity should prevent extreme dryness');
    });

    test('Chennai — year round (80% humidity, 34°C, 10h split AC)', () {
      final result = calculator.calculate(
        input(runtimeHours: 10, acCapacity: AcCapacity.twoPlus),
        weather(80, 34, 'Chennai'),
      );
      print('Chennai: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.estimatedIndoorHumidity, greaterThan(30));
    });

    test('Bangalore — comfortable (65% humidity, 28°C, 4h split AC)', () {
      final result = calculator.calculate(
        input(runtimeHours: 4, acCapacity: AcCapacity.oneTon),
        weather(65, 28, 'Bangalore'),
      );
      print('Bangalore: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.level, DrynessLevel.good,
          reason: 'Mild climate + short AC = comfortable');
    });

    test('Kolkata — humid (82% humidity, 35°C, 8h window AC, large hall)', () {
      final result = calculator.calculate(
        input(
          runtimeHours: 8,
          acType: AcType.window,
          roomSize: RoomSize.large,
        ),
        weather(82, 35, 'Kolkata'),
      );
      print('Kolkata: ${result.estimatedIndoorHumidity}% → ${result.levelLabel}');
      expect(result.estimatedIndoorHumidity, greaterThan(45),
          reason: 'Large room + window AC + very humid = still okay');
    });
  });

  group('Edge cases', () {
    test('0 hours runtime = no change from outdoor humidity', () {
      final result = calculator.calculate(
        input(runtimeHours: 0),
        weather(60, 30),
      );
      expect(result.estimatedIndoorHumidity, equals(60.0));
      expect(result.level, DrynessLevel.good);
    });

    test('1 hour runtime = minimal drying', () {
      final result = calculator.calculate(
        input(runtimeHours: 1),
        weather(60, 30),
      );
      expect(result.estimatedIndoorHumidity, greaterThan(55));
    });

    test('extreme: 16h in desert with big AC, small closed room', () {
      final result = calculator.calculate(
        input(
          runtimeHours: 16,
          roomSize: RoomSize.small,
          acCapacity: AcCapacity.twoPlus,
          acType: AcType.split,
          windowStatus: WindowStatus.mostlyClosed,
        ),
        weather(10, 48),
      );
      expect(result.estimatedIndoorHumidity, equals(15.0),
          reason: 'Should hit the floor of 15%');
      expect(result.level, DrynessLevel.high);
    });

    test('extreme: 1h portable AC in large room, windows open, 95% humidity', () {
      final result = calculator.calculate(
        input(
          runtimeHours: 1,
          roomSize: RoomSize.large,
          acCapacity: AcCapacity.oneTon,
          acType: AcType.portable,
          windowStatus: WindowStatus.open,
        ),
        weather(95, 28),
      );
      expect(result.estimatedIndoorHumidity, greaterThan(90),
          reason: 'Barely any drying effect');
      expect(result.level, DrynessLevel.good);
    });

    test('windows open dramatically reduces drying in any scenario', () {
      final closed = calculator.calculate(
        input(runtimeHours: 10, windowStatus: WindowStatus.mostlyClosed),
        weather(60, 35),
      );
      final open = calculator.calculate(
        input(runtimeHours: 10, windowStatus: WindowStatus.open),
        weather(60, 35),
      );
      final diff = open.estimatedIndoorHumidity - closed.estimatedIndoorHumidity;
      expect(diff, greaterThan(10),
          reason: 'Open windows should make a big difference ($diff%)');
    });
  });

  group('DrynessResult labels', () {
    test('high level labels', () {
      final result = DrynessResult(
        estimatedIndoorHumidity: 20,
        outdoorHumidity: 30,
        temperature: 40,
        runtimeHours: 10,
        level: DrynessLevel.high,
      );
      expect(result.levelLabel, 'High');
      expect(result.environmentLabel, 'Very Dry Environment');
      expect(result.environmentComparison, 'DRY DESERT');
      expect(result.humidityLabel, 'Very Low');
      expect(result.symptoms, hasLength(4));
      expect(result.symptoms, contains('Dry throat'));
    });

    test('good level labels', () {
      final result = DrynessResult(
        estimatedIndoorHumidity: 55,
        outdoorHumidity: 70,
        temperature: 28,
        runtimeHours: 4,
        level: DrynessLevel.good,
      );
      expect(result.levelLabel, 'Good');
      expect(result.environmentLabel, 'Comfortable Environment');
      expect(result.environmentComparison, 'REFRESHING FOREST');
      expect(result.symptoms, contains('Better sleep'));
    });
  });

  // Print a summary table at the end
  group('📊 Summary table — all scenarios', () {
    test('print comparison table', () {
      final calc = DrynessCalculator();
      final scenarios = <(String, RoomInput, WeatherData)>[
        ('Mumbai monsoon', input(runtimeHours: 8), weather(85, 30)),
        ('Singapore', input(runtimeHours: 10), weather(84, 31)),
        ('Bangkok 12h', input(runtimeHours: 12, acCapacity: AcCapacity.twoPlus), weather(75, 35)),
        ('Dubai 14h', input(runtimeHours: 14, acCapacity: AcCapacity.twoPlus, roomSize: RoomSize.small), weather(55, 42)),
        ('Rajasthan', input(runtimeHours: 10), weather(20, 45)),
        ('Riyadh 16h', input(runtimeHours: 16, acCapacity: AcCapacity.twoPlus), weather(12, 46)),
        ('Phoenix', input(runtimeHours: 12, acCapacity: AcCapacity.twoPlus), weather(15, 43)),
        ('Cairo', input(runtimeHours: 8, acType: AcType.window), weather(25, 38)),
        ('London 4h', input(runtimeHours: 4, acType: AcType.portable, acCapacity: AcCapacity.oneTon), weather(65, 22)),
        ('Tokyo', input(runtimeHours: 8), weather(72, 32)),
        ('Delhi summer', input(runtimeHours: 12, roomSize: RoomSize.small), weather(30, 44)),
        ('Delhi monsoon', input(runtimeHours: 6), weather(78, 33)),
        ('Chennai', input(runtimeHours: 10, acCapacity: AcCapacity.twoPlus), weather(80, 34)),
        ('Bangalore', input(runtimeHours: 4, acCapacity: AcCapacity.oneTon), weather(65, 28)),
        ('Kolkata', input(runtimeHours: 8, acType: AcType.window, roomSize: RoomSize.large), weather(82, 35)),
      ];

      print('\n${'=' * 80}');
      print('${'City'.padRight(18)} | ${'Outdoor'.padLeft(7)} | ${'Temp'.padLeft(5)} | '
          '${'Hours'.padLeft(5)} | ${'Indoor'.padLeft(7)} | ${'Level'.padLeft(10)}');
      print('${'-' * 80}');

      for (final (name, inp, w) in scenarios) {
        final r = calc.calculate(inp, w);
        print('${name.padRight(18)} | ${w.humidity.toInt().toString().padLeft(5)}% | '
            '${w.temperature.toInt().toString().padLeft(3)}°C | '
            '${inp.runtimeHours.toString().padLeft(3)}h  | '
            '${r.estimatedIndoorHumidity.toInt().toString().padLeft(5)}% | '
            '${r.levelLabel.padLeft(10)}');
      }
      print('${'=' * 80}\n');
    });
  });
}
