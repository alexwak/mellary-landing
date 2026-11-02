import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mcp_toolkit/mcp_toolkit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/mellary_app.dart';
import 'data/database/app_database.dart';
import 'data/repositories/glucose_entry_repository.dart';
import 'features/entries/logic/glucose_entry.dart';
import 'features/diary/logic/diary_providers.dart';
import 'features/entries/logic/meal_category.dart';
import 'features/entries/logic/insulin_dose.dart';
import 'features/entries/logic/medication_intake.dart';
import 'features/settings/logic/insulin_type.dart';
import 'data/repositories/food_item_repository.dart';
import 'data/repositories/insulin_type_repository.dart';
import 'features/food_database/logic/food_item.dart';
import 'features/food_database/logic/food_selection.dart';
import 'features/entries/logic/entry_editor_field_order.dart';
import 'features/reminders/logic/reminder_scheduler.dart';

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      MCPToolkitBinding.instance
        ..initialize()
        ..initializeFlutterToolkit();
      // Don't await: on some Android devices the platform channel reply can
      // stall when the activity is still attaching during a VS Code debug
      // launch, which leaves the app on the splash screen indefinitely.
      unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge));
      final sharedPreferences = await SharedPreferences.getInstance();
      if (!(sharedPreferences.getBool('landing_demo_seeded') ?? false)) {
        await sharedPreferences.setBool('onboarding_completed', true);
        const lang = String.fromEnvironment('DEMO_LANG', defaultValue: 'uk');
        await sharedPreferences.setString('language_preference', lang);
        await sharedPreferences.setString(
          'time_format_preference',
          lang == 'uk' ? '24h' : '12h',
        );
        await sharedPreferences.setString(
          'glucose_unit',
          lang == 'en' ? 'mg_dl' : 'mmol_l',
        );
        final db = AppDatabase();
        final repo = GlucoseEntryRepository(db.glucoseEntryDao);
        final medicineRepo = InsulinTypeRepository(db.insulinTypeDao);
        await medicineRepo.seedInsulinTypes(['Orvelis', 'Nyvetra', 'Velkora']);
        await medicineRepo.insertAll([
          InsulinType(
            name: 'Kalcyra',
            kind: MedicationKind.medicine,
            form: MedicationForm.tablet,
            createdAt: DateTime.now().millisecondsSinceEpoch,
          ),
          InsulinType(
            name: 'Metuvia',
            kind: MedicationKind.medicine,
            form: MedicationForm.tablet,
            createdAt: DateTime.now().millisecondsSinceEpoch,
          ),
        ]);
        final now = DateTime(2026, 4, 12, 20);
        final entries = <GlucoseEntry>[];
        const categories = [
          MealCategory.breakfast,
          MealCategory.lunch,
          MealCategory.snack,
          MealCategory.dinner,
        ];
        const hours = [8, 13, 16, 19];
        const glucose = [5.8, 6.3, 7.8, 6.0, 5.6, 6.8, 6.1, 6.4];
        final notes = lang == 'en'
            ? [
                'Oatmeal with berries and coffee',
                'Rice with vegetables and chicken',
                'After a walk',
                'Evening reading',
              ]
            : [
                'Вівсянка з ягодами та кава',
                'Рис з овочами й куркою',
                'Після прогулянки',
                'Вечірній вимір',
              ];
        final foods = lang == 'en'
            ? ['Oatmeal', 'Rice', 'Apple', 'Pasta']
            : ['Вівсянка', 'Рис', 'Яблуко', 'Паста'];
        final foodRepo = FoodItemRepository(db.foodItemDao);
        final foodIds = <int>[];
        for (var i = 0; i < foods.length; i++) {
          foodIds.add(
            await foodRepo.insert(
              FoodItem(
                syncId: 'landing-food-$i',
                name: foods[i],
                caloriesPer100g: 100,
                proteinPer100g: 3,
                fatPer100g: 2,
                carbsPer100g: 18,
                createdAt: now.millisecondsSinceEpoch,
                updatedAt: now.millisecondsSinceEpoch,
              ),
            ),
          );
        }
        for (var day = 0; day < 14; day++) {
          for (var i = 0; i < 4; i++) {
            final date = DateTime(
              now.year,
              now.month,
              now.day - day,
              hours[i],
              i * 9,
            );
            if (date.isAfter(now)) continue;
            entries.add(
              GlucoseEntry(
                timestamp: date.millisecondsSinceEpoch,
                category: categories[i],
                glucose: day == 0 && i == 2
                    ? 7.2
                    : glucose[(day * 3 + i) % glucose.length],
                carbsXe: i < 2 ? 2.25 : null,
                insulinDoses: i == 2
                    ? []
                    : [
                        InsulinDose(
                          type: i == 3 ? 'Nyvetra' : 'Orvelis',
                          units: [4.0, 5.0, 0.0, 4.0][i],
                        ),
                      ],
                foodSelections: i < 2
                    ? [
                        FoodSelection(
                          foodId: foodIds[i],
                          foodSyncId: 'landing-food-$i',
                          name: foods[i],
                          amount: 150,
                          unit: FoodServingUnit.grams,
                          grams: 150,
                          carbsGrams: 27,
                        ),
                      ]
                    : [],
                medicationIntakes: i == 0
                    ? [
                        MedicationIntake(
                          name: 'Kalcyra',
                          quantity: 1,
                          form: MedicationForm.tablet,
                        ),
                      ]
                    : [],
                notes: notes[i],
              ),
            );
          }
        }
        // Extra readings give the same day a fuller graph in every locale.
        const extraHours = [14, 15, 17, 18];
        const extraGlucose = [7.2, 7.6, 6.6, 6.4];
        const extraCategories = [
          MealCategory.afterLunch,
          MealCategory.afterLunch,
          MealCategory.beforeDinner,
          MealCategory.snack,
        ];
        for (var i = 0; i < extraHours.length; i++) {
          final hasFood = i == 3;
          entries.add(
            GlucoseEntry(
              timestamp: DateTime(
                2026,
                4,
                12,
                extraHours[i],
                5,
              ).millisecondsSinceEpoch,
              glucose: extraGlucose[i],
              category: extraCategories[i],
              carbsXe: hasFood ? 2.25 : null,
              foodSelections: hasFood
                  ? [
                      FoodSelection(
                        foodId: foodIds[2],
                        foodSyncId: 'landing-food-2',
                        name: foods[2],
                        amount: 150,
                        unit: FoodServingUnit.grams,
                        grams: 150,
                        carbsGrams: 27,
                      ),
                    ]
                  : [],
              notes: hasFood ? (lang == 'en' ? 'Apple' : 'Яблуко') : null,
            ),
          );
        }
        await repo.insertAll(entries, replaceExisting: false);
        await db.close();
        await sharedPreferences.setBool('landing_demo_seeded', true);
      }
      await initializeNotificationsEarly();
      runApp(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(sharedPreferences),
            diaryNowProvider.overrideWith(
              (ref) => Stream.value(
                DateTime(2026, 4, 12, 20).millisecondsSinceEpoch,
              ),
            ),
          ],
          child: const MellaryApp(),
        ),
      );
    },
    (error, stack) {
      MCPToolkitBinding.instance.handleZoneError(error, stack);
    },
  );
}
