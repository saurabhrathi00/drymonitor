enum DrynessLevel {
  high,
  moderate,
  good,
}

class DrynessResult {
  final double estimatedIndoorHumidity;
  final double outdoorHumidity;
  final double temperature;
  final int runtimeHours;
  final DrynessLevel level;

  const DrynessResult({
    required this.estimatedIndoorHumidity,
    required this.outdoorHumidity,
    required this.temperature,
    required this.runtimeHours,
    required this.level,
  });

  String get levelLabel => switch (level) {
        DrynessLevel.high => 'High',
        DrynessLevel.moderate => 'Moderate',
        DrynessLevel.good => 'Good',
      };

  String get environmentLabel => switch (level) {
        DrynessLevel.high => 'Very Dry Environment',
        DrynessLevel.moderate => 'Moderately Dry Environment',
        DrynessLevel.good => 'Comfortable Environment',
      };

  String get environmentComparison => switch (level) {
        DrynessLevel.high => 'DRY DESERT',
        DrynessLevel.moderate => 'WARM SAVANNA',
        DrynessLevel.good => 'REFRESHING FOREST',
      };

  String get description => switch (level) {
        DrynessLevel.high =>
          'Low humidity + Long AC usage may cause discomfort.',
        DrynessLevel.moderate =>
          'Moderate dryness detected. Consider ventilating briefly.',
        DrynessLevel.good =>
          'Humidity level is balanced and comfortable.',
      };

  String get humidityLabel => switch (level) {
        DrynessLevel.high => 'Very Low',
        DrynessLevel.moderate => 'Low',
        DrynessLevel.good => 'Good',
      };

  List<String> get symptoms => switch (level) {
        DrynessLevel.high => [
            'Dry throat',
            'Dry skin',
            'Itchy eyes',
            'Poor sleep',
          ],
        DrynessLevel.moderate => [
            'Mild dryness',
            'Slight discomfort',
            'Okay sleep',
            'Normal skin',
          ],
        DrynessLevel.good => [
            'Better sleep',
            'Healthy skin',
            'Better breathing',
            'Overall comfort',
          ],
      };
}
