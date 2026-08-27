# Weather App

A simple, clean weather app built with Flutter that lets users search any city and instantly see current weather conditions — temperature, humidity, and wind speed.

## Features

- 🔍 Search weather by city name
- 🌡️ Live temperature, condition, humidity, and wind speed
- ⏳ Loading state while fetching data
- ⚠️ Friendly error handling (city not found, no internet connection)
- 🎨 Clean, minimal Material Design UI

## Screenshots

 ![Empty](screenshots/empty.png) | ![Loading](screenshots/loading.png) | ![Result](screenshots/result.png) | ![Error](screenshots/error.png) |

## Tech Stack

- Framework:Flutter (Dart)
- Weather Data: [Open-Meteo API](https://open-meteo.com/) — free, no API key required
- Architecture: Clean separation between UI (screens/widgets) and logic (models/services)
- HTTP Client: `http` package

## Project Structure

lib/
├── main.dart                  # App entry point
├── models/
│   └── weather_model.dart     # Weather data model + parsing logic
├── services/
│   └── weather_service.dart   # API calls (geocoding + weather fetch)
├── screens/
│   └── home_screen.dart       # Main screen with search + state handling
└── widgets/
    ├── weather_card.dart      # Displays weather result
    └── state_views.dart       # Empty, loading, and error views

## How It Works

1. User types a city name and searches
2. The app calls Open-Meteo's geocoding API to convert the city name into coordinates
3. Those coordinates are used to fetch the current weather from Open-Meteo's forecast API
4. The result is parsed into a `WeatherModel` and displayed on screen

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed
- An emulator or physical Android device

### Setup

1. Clone the repository
   bash
   git clone https://github.com/sumitrochakraborty51-lab/weather_app.git
   cd weather-app
   

2. Install dependencies
   bash
   flutter pub get
   

3. Run the app
   bash
   flutter run
   

No API key or `.env` setup needed — Open-Meteo's endpoints are free and public.

## Author

Sumitro Chakraborty
Built as part of an internship task on GitHub project workflow and repository management.