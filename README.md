<<<<<<< HEAD
# FlavorHub – Recipe Explorer App

## Student Information
- Student Name: Rai Bina
- Student ID: 2024791109
- Course: Mobile App Design
- Semester: 2026-2

## Project Description
FlavorHub is a Flutter-based mobile recipe application that helps users discover and explore different recipes. Users can browse meals by category, search for recipes, view detailed cooking instructions, and save their favorite meals.

Recipe information is retrieved from TheMealDB API.

## Main Features
- Browse recipes by category.
- View meal images and names.
- Search for meals.
- View detailed recipe information.
- See ingredients and measurements.
- Read cooking instructions.
- Add and remove favorite recipes.
- Save favorites locally on the device.
- Bottom navigation for Home, Search, and Favorites.
- Loading indicators and error handling.
- About screen with student information and photo.

## Optional Extensions Implemented
- Pull-to-refresh on the Home screen to reload recipe categories.

## Technologies Used
- Flutter
- Dart
- TheMealDB API
- HTTP package
- Shared Preferences
- Material UI
- Flutter Version: 3.50.1 (stable)
- Dart Version: 3.14.0

## Screenshots

### Home Screen
![Home Screen](screenshots/home.png)

### Search Screen
![Search Screen](screenshots/search.png)

### Favorites Screen
![Favorites Screen](screenshots/favorite.png)

## How to Run the Project

1. Install Flutter SDK.
2. Install Android Studio or VS Code.
3. Clone this repository:

   `git clone https://github.com/braee1525-byte/mobile-app-final-2024791109.git`

4. Open the project folder.
5. Run:

   `flutter pub get`

6. Start an Android emulator.
7. Run the application:

   `flutter run`

## API
Recipe data is provided by TheMealDB:

https://www.themealdb.com/api.php

## App Name
**FlavorHub – Discover, Explore and Enjoy Recipes!**
=======
# Recipe Explorer 🍲

A Flutter recipe discovery app built for Mobile App Design, powered by the free [TheMealDB API](https://www.themealdb.com/api.php).

## Implemented features
- Browse meal categories in a grid.
- Open a category to browse its meals.
- View full recipe details: image, meal name, category, cuisine/area, ingredients and instructions.
- Search meals by name.
- Add and remove favorites.
- Persist favorite meal IDs locally with `shared_preferences`.
- Bottom navigation: Home, Search and Favorites.
- Loading indicators, empty states, error messages and retry actions.
- Random meal discovery.
- About dialog with student details.

## Tech stack
- Flutter / Dart
- `http` for REST API requests
- `shared_preferences` for local favorite storage
- Material 3 widgets and Navigator routes

## Setup
Install Flutter and configure an Android emulator or connect an Android device. Then run:

```bash
flutter pub get
flutter analyze
flutter run
```

## TheMealDB endpoints
Base URL: `https://www.themealdb.com/api/json/v1/1`

| Purpose | Endpoint |
|---|---|
| Categories | `categories.php` |
| Meals by category | `filter.php?c=Seafood` |
| Full meal details | `lookup.php?i=52772` |
| Search by meal name | `search.php?s=chicken` |
| Random meal | `random.php` |

## Source structure
```
lib/
  main.dart
  models/
    category.dart
    meal.dart
  services/
    meal_api.dart
    favorites_storage.dart
  screens/
    home_screen.dart
    meal_list_screen.dart
    meal_detail_screen.dart
    search_screen.dart
    favorites_screen.dart
  widgets/
    meal_card.dart
```

## Student details
- Name: Surendra Shahi
- Student ID: 2024591043

The About dialog currently contains these details. Confirm they match your official university records before submission.



## Notes
TheMealDB is a public API; network access is required. API response times and availability depend on the service.
>>>>>>> origin/main
