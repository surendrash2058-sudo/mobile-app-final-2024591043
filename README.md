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

## Before final submission
1. Run `flutter pub get`, `flutter analyze` and test on an emulator/device.
2. Commit the generated `pubspec.lock` file.
3. Add at least three genuine screenshots from your running app (Home, Meal Details, Favorites) in a `screenshots/` folder and embed them here.
4. Confirm the About screen has the student photo if this is required by your instructor.
5. Clone this repository into a fresh folder and run it again to verify setup.

## Notes
TheMealDB is a public API; network access is required. API response times and availability depend on the service.
