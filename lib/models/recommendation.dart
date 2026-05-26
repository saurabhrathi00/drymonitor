import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class Recommendation {
  final IconData icon;
  final String title;
  final String description;
  final List<RecommendationStep> steps;
  final List<String> advantages;
  final List<String> precautions;

  const Recommendation({
    required this.icon,
    required this.title,
    required this.description,
    this.steps = const [],
    this.advantages = const [],
    this.precautions = const [],
  });

  static List<Recommendation> forDryState() => const [
        Recommendation(
          icon: Iconsax.drop,
          title: 'Use a Humidifier',
          description: 'Add moisture back to the air.',
          steps: [
            RecommendationStep(
              title: 'Choose the right type',
              detail:
                  'Ultrasonic humidifiers are quiet and energy-efficient — ideal for bedrooms. Evaporative humidifiers are better for larger rooms. Cool-mist is safer around children.',
            ),
            RecommendationStep(
              title: 'Place it correctly',
              detail:
                  'Keep it on a flat elevated surface, at least 3 feet from your bed. Point the mist away from walls and electronics to prevent moisture damage.',
            ),
            RecommendationStep(
              title: 'Maintain target humidity',
              detail:
                  'Aim for 40–60% indoor humidity. Many humidifiers have a built-in hygrometer. Turn it off once optimal levels are reached.',
            ),
            RecommendationStep(
              title: 'Clean it regularly',
              detail:
                  'Empty and rinse the tank daily. Deep clean with white vinegar weekly. Replace filters as per manufacturer guidelines to prevent mold and bacteria buildup.',
            ),
          ],
          advantages: [
            'Relieves dry throat, skin irritation, and nasal congestion',
            'Improves sleep quality in AC-cooled rooms',
            'Reduces static electricity buildup indoors',
          ],
          precautions: [
            'Over-humidifying can cause mold growth on walls and furniture',
            'Use distilled or filtered water to avoid white mineral dust',
            'Never leave a humidifier running unattended for days',
          ],
        ),
        Recommendation(
          icon: Iconsax.cup,
          title: 'Keep a bowl of water',
          description: 'Naturally increase humidity.',
          steps: [
            RecommendationStep(
              title: 'Use a wide, shallow bowl',
              detail:
                  'A wider surface area means more evaporation. Stainless steel or ceramic bowls work best. Fill it about three-quarters full.',
            ),
            RecommendationStep(
              title: 'Place near the AC vent',
              detail:
                  'Position the bowl where cool air flows directly over it. The moving air accelerates evaporation, spreading moisture throughout the room.',
            ),
            RecommendationStep(
              title: 'Change water every 24 hours',
              detail:
                  'Stagnant water is a breeding ground for mosquitoes — larvae can appear in just 48 hours. Replace water daily and wipe the bowl clean.',
            ),
            RecommendationStep(
              title: 'Add natural elements',
              detail:
                  'Drop a few lemon slices or eucalyptus leaves for a fresh scent. You can also add small pebbles to increase surface area for evaporation.',
            ),
          ],
          advantages: [
            'Zero cost and no electricity needed',
            'Works immediately with no setup or installation',
            'Can be combined with essential oils for aromatherapy',
          ],
          precautions: [
            'Change water daily to prevent mosquito breeding',
            'Keep bowls out of reach of children and pets',
            'Avoid placing on wooden surfaces — use a tray underneath',
          ],
        ),
        Recommendation(
          icon: Iconsax.tree,
          title: 'Add indoor plants',
          description: 'Plants help improve air moisture.',
          steps: [
            RecommendationStep(
              title: 'Areca Palm (best for humidity)',
              detail:
                  'Releases about 1 liter of water per day through transpiration. Place in bright indirect light. Water when the top inch of soil is dry. One of NASA\'s top air purifiers.',
            ),
            RecommendationStep(
              title: 'Peace Lily',
              detail:
                  'Thrives in low light — perfect for AC rooms. Increases humidity and removes toxins like formaldehyde. Water once a week. The leaves droop when thirsty.',
            ),
            RecommendationStep(
              title: 'Boston Fern',
              detail:
                  'One of the best natural humidifiers among houseplants. Prefers indirect light and consistent moisture. Mist the fronds regularly in dry rooms.',
            ),
            RecommendationStep(
              title: 'Snake Plant (Sansevieria)',
              detail:
                  'Extremely low maintenance — survives in any light condition. Releases oxygen at night, ideal for bedrooms. Water every 2–3 weeks. Nearly impossible to kill.',
            ),
          ],
          advantages: [
            'Natural air purifiers — remove VOCs and toxins',
            'Improve mental well-being and reduce stress',
            'Add aesthetic value and life to AC-cooled rooms',
          ],
          precautions: [
            'Some plants are toxic to cats and dogs (Peace Lily, for example)',
            'Overwatering in AC rooms can lead to root rot',
            'Check for soil gnats if keeping many plants indoors',
          ],
        ),
        Recommendation(
          icon: Iconsax.timer_pause,
          title: 'Reduce AC runtime',
          description: 'Try reducing by 1–2 hours if possible.',
          steps: [
            RecommendationStep(
              title: 'Set temperature to 24–26°C',
              detail:
                  'Running AC at 24°C instead of 18°C reduces dryness by roughly 30%. The compressor cycles less, preserving more ambient moisture in the air.',
            ),
            RecommendationStep(
              title: 'Use a timer or sleep mode',
              detail:
                  'Set the AC to turn off after 2–3 hours at night. Most modern ACs have sleep mode that gradually raises temperature, reducing dryness while you sleep.',
            ),
            RecommendationStep(
              title: 'Use fans to supplement',
              detail:
                  'A ceiling or pedestal fan circulates cool air more evenly, letting you set the AC a few degrees higher without losing comfort.',
            ),
            RecommendationStep(
              title: 'Ventilate before turning AC on',
              detail:
                  'Open windows for 10 minutes before switching on the AC to let fresh, humid air in. This gives the room a better starting humidity level.',
            ),
          ],
          advantages: [
            'Significantly reduces dryness-related health issues',
            'Lowers electricity bills by 15–20%',
            'Extends the lifespan of your AC unit',
          ],
          precautions: [
            'Don\'t sacrifice sleep comfort in extreme heat',
            'Ensure adequate ventilation if reducing AC use in humid areas',
            'Monitor room temperature for elderly and infants',
          ],
        ),
        Recommendation(
          icon: Iconsax.health,
          title: 'Stay Hydrated',
          description: 'Drink more water throughout the day.',
          steps: [
            RecommendationStep(
              title: 'Drink 8–10 glasses of water daily',
              detail:
                  'AC rooms accelerate moisture loss from skin and breathing. Increase water intake by 1–2 extra glasses when spending extended hours in air conditioning.',
            ),
            RecommendationStep(
              title: 'Eat water-rich foods',
              detail:
                  'Cucumbers, watermelon, oranges, and yogurt provide hydration plus electrolytes. These are especially helpful when AC dries your skin from the inside out.',
            ),
            RecommendationStep(
              title: 'Moisturize your skin',
              detail:
                  'Apply a good moisturizer after bathing and before bed. Use a hydrating lip balm. Consider a humectant-based cream with hyaluronic acid for very dry environments.',
            ),
            RecommendationStep(
              title: 'Watch for dehydration signs',
              detail:
                  'Dry lips, dark urine, headaches, and fatigue are early signs. In AC rooms, you may not feel thirsty even when dehydrated — set hourly water reminders.',
            ),
          ],
          advantages: [
            'Prevents dry throat, cracked lips, and headaches',
            'Keeps skin healthy and glowing despite AC exposure',
            'Improves focus, energy, and overall well-being',
          ],
          precautions: [
            'Avoid excessive caffeine — it increases fluid loss',
            'Very cold water can shock the system; room temperature is better',
            'People with kidney conditions should consult a doctor about intake',
          ],
        ),
      ];

  static List<Recommendation> forModerateState() => const [
        Recommendation(
          icon: Iconsax.wind_2,
          title: 'Ventilate briefly',
          description: 'Open windows for 10–15 minutes.',
          steps: [
            RecommendationStep(
              title: 'Open windows in the morning',
              detail:
                  'Early morning air (6–9 AM) is the freshest and most humid. Open opposite windows for cross-ventilation to flush out stale, dry air quickly.',
            ),
            RecommendationStep(
              title: 'Ventilate for 10–15 minutes',
              detail:
                  'Even brief ventilation resets indoor air quality. This lets in natural humidity, reduces CO₂ levels, and removes airborne irritants.',
            ),
            RecommendationStep(
              title: 'Avoid peak pollution hours',
              detail:
                  'In urban areas, avoid opening windows during rush hours (8–10 AM, 5–7 PM). Evening (after 7 PM) is another good window for fresh air.',
            ),
          ],
          advantages: [
            'Instantly improves air quality and humidity balance',
            'Reduces CO₂ and volatile organic compounds (VOCs)',
            'Free and requires no equipment',
          ],
          precautions: [
            'Check outdoor air quality index (AQI) before opening windows',
            'Close windows before turning AC back on to avoid overworking it',
            'May not be suitable during dust storms or high-pollen days',
          ],
        ),
        Recommendation(
          icon: Iconsax.cloud_sunny,
          title: 'Raise AC temperature',
          description: 'Increase by 1–2°C for comfort.',
          steps: [
            RecommendationStep(
              title: 'Set to 24°C or above',
              detail:
                  'Every degree below 24°C significantly increases dryness. The Bureau of Energy Efficiency recommends 24°C as the optimal balance of comfort and efficiency.',
            ),
            RecommendationStep(
              title: 'Use dry mode wisely',
              detail:
                  'Most ACs have a "dry" mode that removes humidity without heavy cooling. Use it only when needed — continuous dry mode in already-dry rooms worsens the problem.',
            ),
          ],
          advantages: [
            'Preserves more natural moisture in the air',
            'Reduces energy consumption by 6% per degree raised',
          ],
          precautions: [
            'Don\'t raise temperature so high that it affects sleep quality',
          ],
        ),
        Recommendation(
          icon: Iconsax.tree,
          title: 'Add indoor plants',
          description: 'Plants help improve air moisture.',
          steps: [
            RecommendationStep(
              title: 'Start with low-maintenance plants',
              detail:
                  'Snake Plant and Pothos are nearly impossible to kill. They tolerate AC conditions well and gradually improve air quality over time.',
            ),
            RecommendationStep(
              title: 'Group plants together',
              detail:
                  'Clustering plants creates a micro-humidity zone through combined transpiration. Place 3–4 plants in one corner for the best effect.',
            ),
          ],
          advantages: [
            'Natural, chemical-free way to improve air quality',
            'Adds visual appeal and a calming atmosphere',
          ],
          precautions: [
            'Check pet safety before buying new plants',
          ],
        ),
        Recommendation(
          icon: Iconsax.health,
          title: 'Stay Hydrated',
          description: 'Drink more water throughout the day.',
          steps: [
            RecommendationStep(
              title: 'Keep a water bottle at your desk',
              detail:
                  'Having water visible and within reach increases intake by up to 25%. Use a marked bottle to track daily progress.',
            ),
            RecommendationStep(
              title: 'Set hourly reminders',
              detail:
                  'In moderate-dry conditions, you may not feel thirsty. A phone reminder every hour ensures consistent hydration.',
            ),
          ],
          advantages: [
            'Prevents subtle dehydration symptoms like fatigue',
            'Keeps skin and respiratory passages comfortable',
          ],
          precautions: [
            'Balance water with electrolytes if sweating',
          ],
        ),
      ];

  static List<Recommendation> forGoodState() => const [
        Recommendation(
          icon: Iconsax.tick_circle,
          title: 'Keep it up!',
          description: 'Your current setup maintains good humidity.',
          steps: [
            RecommendationStep(
              title: 'Maintain your current routine',
              detail:
                  'Your AC settings and room conditions are well-balanced. Continue with the same runtime and temperature settings.',
            ),
            RecommendationStep(
              title: 'Monitor seasonal changes',
              detail:
                  'Humidity levels drop in winter even without AC. Re-check your room\'s dryness risk if you notice dry skin or throat during colder months.',
            ),
          ],
          advantages: [
            'Balanced humidity supports overall health',
            'Good sleep quality and skin hydration',
          ],
          precautions: [
            'Re-test if you change AC settings or room layout',
          ],
        ),
        Recommendation(
          icon: Iconsax.tree,
          title: 'Indoor plants help',
          description: 'Plants maintain natural air quality.',
          steps: [
            RecommendationStep(
              title: 'Maintain your plants',
              detail:
                  'Continue regular watering and ensure they get adequate light. Healthy plants contribute more to humidity through active transpiration.',
            ),
          ],
          advantages: [
            'Continuous air purification without electricity',
            'Aesthetic and psychological benefits',
          ],
          precautions: [
            'Don\'t overwater — root rot can attract pests',
          ],
        ),
        Recommendation(
          icon: Iconsax.health,
          title: 'Stay Hydrated',
          description: 'Regular water intake keeps you comfortable.',
          steps: [
            RecommendationStep(
              title: 'Keep up your water intake',
              detail:
                  'Even at good humidity levels, AC rooms dry the air you breathe. Maintaining 8 glasses per day is still recommended.',
            ),
          ],
          advantages: [
            'Supports consistent energy and focus',
          ],
          precautions: [
            'Reduce caffeine late in the day for better sleep',
          ],
        ),
      ];
}

class RecommendationStep {
  final String title;
  final String detail;

  const RecommendationStep({
    required this.title,
    required this.detail,
  });
}
