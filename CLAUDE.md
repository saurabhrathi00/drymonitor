# AC Dryness Tester App

## What Is This

A lightweight mobile app that calculates how much humidity is reduced due to prolonged AC usage. It combines user inputs (room size, AC runtime, AC type) with real-time weather API data (outdoor humidity, temperature) to calculate the estimated percentage of humidity reduction inside the room.

The app is intentionally simple in functionality — the real investment is in making the UI/UX best-of-the-best, premium, and visually stunning.

## Core Goal

1. Take some data from the user (room size, AC runtime, AC type, windows)
2. Fetch real data from weather API (outdoor humidity, temperature)
3. Calculate: how much % humidity has been reduced in the room
4. Show the result with stunning environmental visuals — desert feel if dry, forest/ocean feel if balanced
5. Show recommendations on the next page (secondary importance)

The app's simplicity is the feature. The UI/UX IS the product.

## Tech Stack

- **Framework**: Flutter (cross-platform — Android priority, iOS secondary)
- **Language**: Dart
- **State Management**: TBD (likely Riverpod or Bloc)
- **Backend**: NONE — fully client-side
- **Weather API**: OpenWeatherMap / WeatherAPI / Tomorrow.io (TBD)
- **Analytics**: Firebase Analytics + Crashlytics
- **Ads**: Google AdMob
- **Min Android SDK**: 21+
- **Min iOS**: 14+

## Core User Flow

5 screens total:

1. **Home / Input Screen** — user enters room & AC details, taps "Check Dryness"
2. **Analyzing Screen** — app fetches weather, calculates impact, shows smart loading
3. **Result Screen (Dry)** — desert environment, high risk, estimated indoor humidity %, symptoms
4. **Result Screen (Good)** — forest/waterfall environment, good status, comfort benefits
5. **Recommendations Screen** — actionable tips, feeling selector for personalization

Target: user reaches results in under 15 seconds from app open.

## Dryness Estimation Logic

Inputs to the algorithm:
- AC runtime duration (hours/day)
- Room size category (with approx sq ft)
- AC type (Split AC, Window AC, etc.)
- AC capacity/tonnage (1, 1.5, 2+ ton)
- Windows status (mostly closed/open)
- Outdoor humidity % (from weather API)
- Outdoor temperature °C (from weather API)

Output:
- **Estimated Indoor Humidity %** — the main number shown to user (e.g. "28%" or "48%")
- **Dryness risk level**: High / Moderate / Good
- **Environment label**: "Very Dry Environment", "Comfortable Environment", etc.
- **Environmental comparison**: "Your room feels like a DRY DESERT" or "REFRESHING FOREST"
- **Symptom/benefit indicators**: what the user may experience at this level

## Screens (Based on Reference Mockup)

### Screen 1 — Home / Input Screen
- Top: hamburger menu (left) + location icon (right)
- App title: "AC DRYNESS" with "CHECK" in green accent
- Hero headline: "Is your AC **drying** your room too much?" — "drying" in green accent
- Subtext: "We use local weather and your AC usage to estimate dryness risk."
- Small AC unit illustration below subtext
- Input fields as dropdown cards with icons, stacked vertically:
  - Room Size (e.g. "Medium Room — 150-250 sq ft") with grid icon
  - AC Type (e.g. "Split AC") with AC icon
  - AC Capacity (e.g. "1.5 Ton") with snowflake icon
  - Daily AC Runtime (e.g. "8 Hours / Day") with clock icon + plus/minus buttons
  - Windows (e.g. "Mostly Closed") with window grid icon
- Each input card: white rounded card, icon on left (green), label bold, value below, chevron/control on right
- CTA button: full-width rounded dark green button — "Check Dryness"
- Color scheme: white/light background, dark green accent (#1B5E20 range), clean and minimal

### Screen 2 — Analyzing Screen
- Back arrow top-left
- Title: "Analyzing..."
- Subtext: "Fetching weather and calculating dryness impact"
- Large circular progress indicator showing percentage (e.g. "82%")
- Background: nature landscape illustration (mountains, water, greenery) — atmospheric and premium
- Info cards row at bottom showing fetched data:
  - Outside Humidity (e.g. "62%") with droplet icon
  - Temperature (e.g. "32°C") with thermometer icon
  - Your AC Runtime (e.g. "8h") with clock icon
- Tip box at bottom: "Long AC usage in low humidity can increase dryness in your room."
- This screen builds perceived intelligence — 2-4 seconds

### Screen 3 — Result Screen: DRY (MOST IMPORTANT — UI IS EVERYTHING)
- Header: back arrow + "Dryness Risk" title + share icon
- Main result text: "High" in large red/orange text
- Badge: "Very Dry Environment" in red/coral pill
- **Hero illustration: desert landscape** — sand dunes, dry sun, warm orange/sand tones, arid atmosphere
- Description: "Your room currently feels like a **DRY DESERT**" — "DRY DESERT" in bold red/coral
- Subtext: "Low humidity + Long AC usage may cause discomfort."
- Estimated Indoor Humidity: large number (e.g. "28%") in red with "Very Low" label + circular progress indicator
- "You may experience" section: symptom chips in red/coral — Dry throat, Dry skin, Itchy eyes, Poor sleep

### Screen 4 — Result Screen: GOOD (Same layout, different visuals)
- Same header structure
- Main result text: "Good" in large green text
- Badge: "Comfortable Environment" in green pill
- **Hero illustration: forest with waterfall** — lush green trees, waterfall, birds, fresh atmosphere
- Description: "Your room currently feels like a **REFRESHING FOREST**" — in bold green
- Subtext: "Humidity level is balanced and comfortable."
- Estimated Indoor Humidity: large number (e.g. "48%") in green with "Good" label + circular progress indicator
- "You may experience" section: positive chips in green — Better sleep, Healthy skin, Better breathing, Overall comfort

### Screen 5 — Recommendations (SECONDARY IMPORTANCE)
- Header: back arrow + "Recommendations" title
- Section title: "What you can do"
- List of recommendation cards, each with:
  - Icon on left (in green circle)
  - Bold title + short description
  - Chevron arrow on right
- Recommendations:
  - Use a Humidifier — "Add moisture back to the air."
  - Keep a bowl of water — "Naturally increase humidity."
  - Add indoor plants — "Plants help improve air moisture."
  - Reduce AC runtime — "Try reducing by 1-2 hours if possible."
  - Stay Hydrated — "Drink more water throughout the day."
- Bottom section: "How are you feeling?" with emoji-style face icons for:
  - Dry Throat, Dry Skin, Dry Eyes, Poor Sleep
- Recommendations adapt based on feeling selection
- Ad placement below (native-style, minimal)

## Design System

### Design Philosophy
The UI/UX is the product. Since the app logic is simple, ALL effort goes into making it look and feel best-of-the-best. Premium, calm, modern, trustworthy, wellness-oriented. Inspired by Apple Weather, Headspace, modern wellness apps. Glassmorphism + atmospheric gradients. Every screen should feel screenshot-worthy.

### Colors
- **Primary accent**: dark green (#1B5E20 range) — used for buttons, titles, icons, good state
- **Dry/High risk state**: red/coral/orange tones — result text, badges, symptom chips
- **Good state**: green tones — result text, badges, positive chips
- **Backgrounds**: white/light cream for input screen, atmospheric illustrations for result screens
- **Cards**: white with subtle shadows, rounded corners
- **Desert illustration palette**: warm sand, orange sun, dusty brown, arid tones
- **Forest illustration palette**: lush greens, waterfall blues, fresh atmosphere, birds

### Typography
- Font: SF Pro Display or Inter
- Large clean headings, minimal text density, soft spacing

### Spacing
- Generous whitespace everywhere — the app should breathe visually
- No clutter, no dense cards, no dashboard feeling

### Animations
- Soft, atmospheric, smooth, subtle
- Slow floating particles, ambient gradient movement, smooth meter transitions, fade-based state changes
- No flashy/aggressive/gaming aesthetics

### Dark Mode (REQUIRED)
- Cinematic, atmospheric, premium feel
- Deep gradients, soft glows, ambient lighting

### Icons
- Thin modern icons, rounded edges, premium wellness feel
- No cartoon icons, no emoji-heavy design

## Recommendations (Secondary Feature)

Recommendations are shown on a separate page after results. They are useful but NOT the main attraction.

They adapt based on dryness level + selected symptoms.

Examples:
- Increase AC temperature slightly
- Drink more water
- Ventilate room briefly
- Avoid running AC continuously overnight at very low temperatures
- Keep indoor plants
- Consider a humidifier

## Monetization

- **Primary**: AdMob ads (minimal, trust-preserving, clean placements)
- **Secondary**: Affiliate products (humidifiers, air purifiers, sleep products, indoor plants, skincare)
- No aggressive interstitials, no fake buttons, no UX-blocking ads

## Analytics Events to Track

- App opens
- Result generation
- Dryness category frequency
- Recommendation clicks
- Symptom selections
- Session duration
- Repeat usage
- Ad interactions

## Product Principles

### DO
- Keep UX extremely simple
- Focus on emotional clarity and visual storytelling
- Use approximate guidance wording
- Make it feel premium
- Prioritize speed and simplicity

### DO NOT
- Overcomplicate calculations
- Add login/auth systems
- Add social features
- Add AI chatbot gimmicks
- Add unnecessary onboarding
- Use technical jargon in UI
- Skimp on UI/UX — this is where all the effort goes

## MVP Scope

MVP includes ONLY:
- Location permission + weather fetch
- Basic inputs (runtime, room size, AC type, windows)
- Dryness estimation algorithm
- Environmental visualization (desert/forest states)
- Recommendations
- Symptom selector
- AdMob ads
- Firebase analytics + crash reporting

NOT in MVP: smart home integrations, wearables, sleep scoring, sensor support, room history, web version, user accounts.

## Error Handling

- Calm, reassuring tone — no technical jargon
- Location unavailable: offer manual city selection or graceful fallback
- Weather fetch failed: "Unable to fetch local weather right now. Please try again."
- No empty white screens — always show atmospheric background

## Target Audience

- AC users in hot climates (India, Middle East, SEA)
- People experiencing dry throat/skin/eyes from AC
- Sleep optimization users
- Wellness-conscious users
- Parents with babies in AC rooms

## Success Metrics

- Primary: completion rate, retention, shares/screenshots, repeat opens
- Secondary: ad revenue, affiliate CTR
