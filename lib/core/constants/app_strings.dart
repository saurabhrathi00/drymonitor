abstract final class AppStrings {
  static const appTitle = 'AC DRYNESS';
  static const appSubtitle = 'CHECK';

  // Home Screen
  static const homeHeadline = 'Is your AC drying your room too much?';
  static const homeSubtext =
      'We use local weather and your AC usage to estimate dryness risk.';
  static const checkDryness = 'Check Dryness';

  // Input Labels
  static const roomSize = 'Room Size';
  static const acType = 'AC Type';
  static const acCapacity = 'AC Capacity';
  static const dailyRuntime = 'Daily AC Runtime';
  static const windows = 'Windows';

  // Analyzing Screen
  static const analyzing = 'Analyzing...';
  static const analyzingSubtext =
      'Fetching weather and calculating dryness impact';
  static const outsideHumidity = 'Outside\nHumidity';
  static const temperature = 'Temperature';
  static const yourRuntime = 'Your AC\nRuntime';
  static const tipText =
      'Long AC usage in low humidity can increase dryness in your room.';

  // Result Screen
  static const drynessRisk = 'Dryness Risk';
  static const estimatedIndoorHumidity = 'Estimated Indoor Humidity';
  static const youMayExperience = 'You may experience';

  // Dry State
  static const riskHigh = 'High';
  static const veryDryEnvironment = 'Very Dry Environment';
  static const dryDesert = 'DRY DESERT';
  static const dryDescription =
      'Your room currently feels like a';
  static const drySubtext =
      'Low humidity + Long AC usage may cause discomfort.';
  static const veryLow = 'Very Low';

  // Good State
  static const riskGood = 'Good';
  static const comfortableEnvironment = 'Comfortable Environment';
  static const refreshingForest = 'REFRESHING FOREST';
  static const goodDescription =
      'Your room currently feels like a';
  static const goodSubtext =
      'Humidity level is balanced and comfortable.';
  static const good = 'Good';

  // Dry Symptoms
  static const dryThroat = 'Dry throat';
  static const drySkin = 'Dry skin';
  static const itchyEyes = 'Itchy eyes';
  static const poorSleep = 'Poor sleep';

  // Good Benefits
  static const betterSleep = 'Better sleep';
  static const healthySkin = 'Healthy skin';
  static const betterBreathing = 'Better breathing';
  static const overallComfort = 'Overall comfort';

  // Recommendations
  static const recommendations = 'Recommendations';
  static const whatYouCanDo = 'What you can do';
  static const howAreYouFeeling = 'How are you feeling?';
  static const feelingSubtext = 'Help us personalize better tips.';

  // Error States
  static const locationError =
      'Unable to access your location. Please enable location services.';
  static const weatherError =
      'Unable to fetch local weather right now. Please try again.';
}
