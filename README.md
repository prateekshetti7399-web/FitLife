# FitLife

Flutter fitness and nutrition tracker.

## Run
1. Open this folder as a Flutter project.
2. Run `flutter pub get`.
3. Run `flutter run`.

## Navigation
- Home: daily dashboard
- Workout: beginner workout checklist
- Food Calculator: food search, servings, nutrition estimate and food diary
- Nutrition: totals calculated from saved diary entries
- Progress: weight log
- Food Scanner: placeholder screen (camera/AI integration not yet connected)
- Water Tracker: water intake tracker
- AI Coach: placeholder screen (requires a secure backend and AI service)

## Data and limitations
- Food diary, water and weight data are stored locally with `shared_preferences`.
- Food values are estimates from the starter food list, not a verified comprehensive database.
- The scanner and AI coach are UI placeholders. Real scanning/coaching requires camera permissions and a secure backend.
- Step and sleep tracking are not connected to phone sensors or health platforms yet.
