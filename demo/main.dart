import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mcp_toolkit/mcp_toolkit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/mellary_app.dart';
import 'data/database/app_database.dart';
import 'data/repositories/food_item_repository.dart';
import 'data/repositories/glucose_entry_repository.dart';
import 'data/repositories/insulin_type_repository.dart';
import 'features/diary/logic/diary_providers.dart';
import 'features/entries/logic/entry_editor_field_order.dart';
import 'features/entries/logic/glucose_entry.dart';
import 'features/entries/logic/insulin_dose.dart';
import 'features/entries/logic/meal_category.dart';
import 'features/entries/logic/medication_intake.dart';
import 'features/food_database/logic/food_item.dart';
import 'features/food_database/logic/food_selection.dart';
import 'features/reminders/logic/reminder_scheduler.dart';
import 'features/settings/logic/custom_entry_category.dart';
import 'features/settings/logic/insulin_type.dart';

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
      const demoTheme = String.fromEnvironment(
        'DEMO_THEME',
        defaultValue: 'light',
      );
      await sharedPreferences.setInt('theme_mode', demoTheme == 'dark' ? 2 : 1);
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
        await sharedPreferences.setString(
          'custom_categories',
          jsonEncode([
            CustomEntryCategory(
              id: _afterWalkCategoryId,
              title: lang == 'en' ? 'After a walk' : 'Після прогулянки',
              iconName: CustomCategoryIcon.directionsWalk.rawName,
              sortOrder: 0,
              createdAt: DateTime(2026, 4, 12).millisecondsSinceEpoch,
            ).toJson(),
          ]),
        );
        final demoNow = DateTime(2026, 4, 12, 20);
        final db = AppDatabase();
        final entryRepo = GlucoseEntryRepository(db.glucoseEntryDao);
        final medicineRepo = InsulinTypeRepository(db.insulinTypeDao);
        await medicineRepo.seedInsulinTypes(['Orvelis', 'Nyvetra', 'Velkora']);
        await medicineRepo.insertAll([
          InsulinType(
            name: 'Kalcyra',
            kind: MedicationKind.medicine,
            form: MedicationForm.tablet,
            createdAt: demoNow.millisecondsSinceEpoch,
          ),
          InsulinType(
            name: 'Metuvia',
            kind: MedicationKind.medicine,
            form: MedicationForm.tablet,
            createdAt: demoNow.millisecondsSinceEpoch,
          ),
        ]);
        final foodRepo = FoodItemRepository(db.foodItemDao);
        final foodIds = <String, int>{};
        for (final food in _demoFoods) {
          foodIds[food.key] = await foodRepo.insert(
            FoodItem(
              syncId: food.syncId,
              name: food.name(lang),
              caloriesPer100g: food.calories,
              proteinPer100g: food.protein,
              fatPer100g: food.fat,
              carbsPer100g: food.carbs,
              createdAt: demoNow.millisecondsSinceEpoch,
              updatedAt: demoNow.millisecondsSinceEpoch,
            ),
          );
        }
        await entryRepo.insertAll(
          _buildDemoEntries(lang, foodIds, demoNow),
          replaceExisting: false,
        );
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

/// Demo food catalog with values that make the visible portions, carbs and
/// bread units agree with each other.
class _DemoFood {
  const _DemoFood(
    this.key,
    this.ukName,
    this.enName,
    this.calories,
    this.protein,
    this.fat,
    this.carbs,
  );

  final String key;
  final String ukName;
  final String enName;
  final double calories;
  final double protein;
  final double fat;
  final double carbs;

  String get syncId => 'landing-food-$key';

  String name(String lang) => lang == 'en' ? enName : ukName;
}

class _FoodSpec {
  const _FoodSpec(this.key, this.grams);

  final String key;
  final double grams;
}

class _DayMenu {
  const _DayMenu({
    required this.breakfast,
    required this.lunch,
    required this.snack,
    required this.dinner,
  });

  final List<_FoodSpec> breakfast;
  final List<_FoodSpec> lunch;
  final List<_FoodSpec> snack;
  final List<_FoodSpec> dinner;
}

const _carbsGramsPerXe = 12.0;
const _afterWalkCategoryId = 'landing-after-walk';

const _demoFoods = <_DemoFood>[
  _DemoFood('oats', 'Вівсянка', 'Oatmeal', 88, 3.0, 1.8, 12.0),
  _DemoFood('berries', 'Ягоди', 'Berries', 43, 1.0, 0.4, 8.0),
  _DemoFood('rice', 'Рис', 'Rice', 130, 2.7, 0.3, 28.0),
  _DemoFood('chicken', 'Курка', 'Chicken', 165, 31.0, 3.6, 0.0),
  _DemoFood('vegetables', 'Овочі', 'Vegetables', 35, 1.5, 0.3, 6.0),
  _DemoFood('apple', 'Яблуко', 'Apple', 52, 0.3, 0.2, 14.0),
  _DemoFood('yogurt', 'Йогурт', 'Yogurt', 60, 3.5, 3.0, 5.0),
  _DemoFood('pasta', 'Паста', 'Pasta', 131, 5.0, 1.1, 25.0),
  _DemoFood('bread', 'Хліб', 'Bread', 250, 9.0, 3.2, 43.0),
  _DemoFood('eggs', 'Яйця', 'Eggs', 155, 13.0, 11.0, 1.1),
  _DemoFood('banana', 'Банан', 'Banana', 89, 1.1, 0.3, 23.0),
  _DemoFood('buckwheat', 'Гречка', 'Buckwheat', 92, 3.4, 0.6, 20.0),
  _DemoFood('cheese', 'Сир', 'Cheese', 350, 25.0, 27.0, 1.5),
  _DemoFood('salad', 'Салат', 'Salad', 20, 1.2, 0.2, 3.0),
];

const _dayMenus = <_DayMenu>[
  _DayMenu(
    breakfast: [_FoodSpec('oats', 180), _FoodSpec('berries', 80)],
    lunch: [
      _FoodSpec('rice', 150),
      _FoodSpec('chicken', 120),
      _FoodSpec('vegetables', 100),
    ],
    snack: [_FoodSpec('apple', 120)],
    dinner: [_FoodSpec('pasta', 150), _FoodSpec('vegetables', 100)],
  ),
  _DayMenu(
    breakfast: [
      _FoodSpec('eggs', 100),
      _FoodSpec('bread', 60),
      _FoodSpec('cheese', 30),
    ],
    lunch: [
      _FoodSpec('buckwheat', 150),
      _FoodSpec('chicken', 120),
      _FoodSpec('salad', 100),
    ],
    snack: [_FoodSpec('banana', 90)],
    dinner: [
      _FoodSpec('rice', 150),
      _FoodSpec('vegetables', 100),
      _FoodSpec('chicken', 100),
    ],
  ),
  _DayMenu(
    breakfast: [_FoodSpec('oats', 180), _FoodSpec('banana', 80)],
    lunch: [
      _FoodSpec('pasta', 150),
      _FoodSpec('chicken', 120),
      _FoodSpec('vegetables', 100),
    ],
    snack: [_FoodSpec('yogurt', 150), _FoodSpec('berries', 80)],
    dinner: [
      _FoodSpec('buckwheat', 150),
      _FoodSpec('vegetables', 100),
      _FoodSpec('chicken', 100),
    ],
  ),
  _DayMenu(
    breakfast: [
      _FoodSpec('bread', 60),
      _FoodSpec('cheese', 30),
      _FoodSpec('eggs', 100),
    ],
    lunch: [
      _FoodSpec('rice', 150),
      _FoodSpec('chicken', 120),
      _FoodSpec('salad', 100),
    ],
    snack: [_FoodSpec('yogurt', 150), _FoodSpec('berries', 80)],
    dinner: [_FoodSpec('pasta', 150), _FoodSpec('vegetables', 100)],
  ),
];

// One slot list shared by every day: fasting, breakfast, after breakfast,
// before lunch, lunch, after lunch, snack, before dinner, dinner, after dinner.
const _slotCategories = <MealCategory>[
  MealCategory.fasting,
  MealCategory.breakfast,
  MealCategory.afterBreakfast,
  MealCategory.beforeLunch,
  MealCategory.lunch,
  MealCategory.afterLunch,
  MealCategory.snack,
  MealCategory.beforeDinner,
  MealCategory.dinner,
  MealCategory.afterDinner,
];

const _slotTimes = <({int hour, int minute})>[
  (hour: 6, minute: 55),
  (hour: 8, minute: 10),
  (hour: 10, minute: 10),
  (hour: 12, minute: 40),
  (hour: 13, minute: 10),
  (hour: 15, minute: 10),
  (hour: 17, minute: 15),
  (hour: 18, minute: 50),
  (hour: 19, minute: 25),
  (hour: 21, minute: 15),
];

// A normal day sits between 5.2 and 8.6 mmol/L. The offsets keep the daily
// curves different without inventing alarming readings.
const _glucosePattern = <double>[
  5.6,
  5.8,
  7.3,
  6.2,
  6.0,
  7.6,
  6.4,
  6.3,
  6.1,
  7.4,
];

const _dayGlucoseOffsets = <double>[
  0.0,
  0.3,
  -0.2,
  0.4,
  0.1,
  -0.3,
  0.2,
  -0.1,
  0.5,
  -0.4,
  0.25,
  -0.25,
  0.15,
  0.05,
];

List<GlucoseEntry> _buildDemoEntries(
  String lang,
  Map<String, int> foodIds,
  DateTime now,
) {
  final foodsByKey = {for (final food in _demoFoods) food.key: food};
  final entries = <GlucoseEntry>[];
  for (var day = 0; day < 14; day++) {
    final date = DateTime(now.year, now.month, now.day - day);
    final menu = _dayMenus[day % _dayMenus.length];
    final glucoseOffset = _dayGlucoseOffsets[day % _dayGlucoseOffsets.length];
    final isWeekend = date.weekday >= DateTime.saturday;
    for (var slot = 0; slot < _slotCategories.length; slot++) {
      if (slot == 0 && day % 4 == 2) continue;
      if (slot == 6 && day % 4 == 3) continue;
      if (slot == 9 && day == 0) continue;
      final time = _slotTimes[slot];
      final foods = _foodSelectionsForSlot(
        slot,
        menu,
        foodsByKey,
        foodIds,
        lang,
      );
      final carbsGrams = foods.fold<double>(
        0,
        (sum, selection) => sum + selection.carbsGrams,
      );
      final insulin = <InsulinDose>[];
      final medications = <MedicationIntake>[];
      if (slot == 1) {
        insulin.add(
          InsulinDose(type: 'Orvelis', units: _rapidUnits(carbsGrams)),
        );
        insulin.add(const InsulinDose(type: 'Nyvetra', units: 8));
        medications.add(
          const MedicationIntake(
            name: 'Kalcyra',
            quantity: 1,
            form: MedicationForm.tablet,
          ),
        );
      } else if (slot == 4) {
        insulin.add(
          InsulinDose(type: 'Orvelis', units: _rapidUnits(carbsGrams)),
        );
        medications.add(
          const MedicationIntake(
            name: 'Metuvia',
            quantity: 1,
            form: MedicationForm.tablet,
          ),
        );
      } else if (slot == 8) {
        insulin.add(
          InsulinDose(type: 'Orvelis', units: _rapidUnits(carbsGrams)),
        );
      }
      final isAfterWalk = slot == 5 && isWeekend;
      entries.add(
        GlucoseEntry(
          timestamp: DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          ).millisecondsSinceEpoch,
          category: isAfterWalk ? MealCategory.none : _slotCategories[slot],
          customCategoryId: isAfterWalk ? _afterWalkCategoryId : null,
          glucose: double.parse(
            (_glucosePattern[slot] + glucoseOffset).toStringAsFixed(1),
          ),
          carbsXe: foods.isEmpty ? null : carbsGrams / _carbsGramsPerXe,
          insulinDoses: insulin,
          medicationIntakes: medications,
          foodSelections: foods,
          notes: isAfterWalk ? null : _noteForSlot(slot, isWeekend, lang),
        ),
      );
    }
  }
  return entries;
}

List<FoodSelection> _foodSelectionsForSlot(
  int slot,
  _DayMenu menu,
  Map<String, _DemoFood> foodsByKey,
  Map<String, int> foodIds,
  String lang,
) {
  final specs = switch (slot) {
    1 => menu.breakfast,
    4 => menu.lunch,
    6 => menu.snack,
    8 => menu.dinner,
    _ => const <_FoodSpec>[],
  };
  return [
    for (final spec in specs)
      FoodSelection(
        foodId: foodIds[spec.key]!,
        foodSyncId: foodsByKey[spec.key]!.syncId,
        name: foodsByKey[spec.key]!.name(lang),
        amount: spec.grams,
        unit: FoodServingUnit.grams,
        grams: spec.grams,
        carbsGrams: foodsByKey[spec.key]!.carbs * spec.grams / 100,
      ),
  ];
}

/// Technical demo ratio: one unit per seven grams of carbs, rounded to half a
/// unit. Not a dosing recommendation.
double _rapidUnits(double carbsGrams) {
  final units = (carbsGrams / 7 * 2).round() / 2;
  if (units < 1) return 1;
  if (units > 12) return 12;
  return units;
}

String? _noteForSlot(int slot, bool isWeekend, String lang) {
  final en = lang == 'en';
  return switch (slot) {
    0 => en ? 'After waking' : 'Після сну',
    4 => isWeekend
        ? (en ? 'Lunch at home' : 'Обід вдома')
        : (en ? 'Lunch at work' : 'Обід на роботі'),
    8 => isWeekend ? (en ? 'Dinner with family' : 'Вечеря з родиною') : null,
    _ => null,
  };
}
