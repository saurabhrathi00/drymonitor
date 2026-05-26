import '../models/dryness_result.dart';
import '../models/room_input.dart';
import '../models/weather_data.dart';

class DrynessCalculator {
  DrynessResult calculate(RoomInput input, WeatherData weather) {
    final outdoorHumidity = weather.humidity;

    // Base dehumidification rate per hour by AC capacity
    final baseRate = switch (input.acCapacity) {
      AcCapacity.oneTon => 2.5,
      AcCapacity.onePointFive => 3.2,
      AcCapacity.twoPlus => 4.0,
    };

    // Room size factor — smaller rooms dry faster
    final roomFactor = switch (input.roomSize) {
      RoomSize.small => 1.3,
      RoomSize.medium => 1.0,
      RoomSize.large => 0.7,
    };

    // AC type efficiency factor
    final acTypeFactor = switch (input.acType) {
      AcType.split => 1.0,
      AcType.window => 0.85,
      AcType.portable => 0.7,
    };

    // Window ventilation factor — open windows reduce drying effect
    final windowFactor = switch (input.windowStatus) {
      WindowStatus.mostlyClosed => 1.0,
      WindowStatus.partiallyOpen => 0.6,
      WindowStatus.open => 0.3,
    };

    // Diminishing returns — first hours dry more than later hours
    final effectiveHours = _diminishingHours(input.runtimeHours);

    // Total humidity reduction percentage
    double reduction =
        baseRate * effectiveHours * roomFactor * acTypeFactor * windowFactor;

    // Higher outdoor humidity means more moisture to remove,
    // but AC works harder in humid conditions
    if (outdoorHumidity > 70) {
      reduction *= 0.85;
    } else if (outdoorHumidity < 40) {
      reduction *= 1.15;
    }

    // Estimate indoor humidity
    double indoorHumidity = (outdoorHumidity - reduction).clamp(15.0, 95.0);

    // Determine risk level
    final level = _classifyLevel(indoorHumidity);

    return DrynessResult(
      estimatedIndoorHumidity: indoorHumidity.roundToDouble(),
      outdoorHumidity: outdoorHumidity,
      temperature: weather.temperature,
      runtimeHours: input.runtimeHours,
      level: level,
    );
  }

  double _diminishingHours(int hours) {
    if (hours <= 2) return hours.toDouble();
    if (hours <= 6) return 2.0 + (hours - 2) * 0.8;
    return 2.0 + 4 * 0.8 + (hours - 6) * 0.5;
  }

  DrynessLevel _classifyLevel(double indoorHumidity) {
    if (indoorHumidity < 30) return DrynessLevel.high;
    if (indoorHumidity < 45) return DrynessLevel.moderate;
    return DrynessLevel.good;
  }
}
