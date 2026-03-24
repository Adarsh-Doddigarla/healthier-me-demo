# Indian Meal Prep & Planner — iOS App Specification

---

## App Overview

**Thali** is a personalized, region-specific Indian meal planning and nutrition app for iOS. The app addresses a fundamental gap in the health-tech market: most global nutrition apps are built around Western cuisine, leaving hundreds of millions of Indians without a meaningful tool that understands their food culture. Thali bridges this gap by combining BMI-based calorie science with a hand-curated, region-aware Indian recipe database — allowing users to generate structured weekly meal plans, auto-build grocery lists, and log progress, all from their iPhone, entirely offline.

The primary target users are health-conscious Indians aged 18–45 — urban professionals, homemakers, and fitness enthusiasts — who eat predominantly Indian food and want to lose, maintain, or gain weight without abandoning their cuisine. A secondary persona is the NRI (Non-Resident Indian) who wants culturally familiar meal guidance while living abroad. These users are comfortable with smartphone apps and expect a clean, modern UI, but have been failed by apps that treat "Indian food" as an afterthought with a single biryani recipe. Thali's MVP focuses on South Indian cuisine (Telangana, Andhra Pradesh, Tamil Nadu) and will expand to other regions in subsequent releases.

Thali's value proposition is precision + culture. Every recipe in the database carries metadata for region, meal type (breakfast/lunch/dinner/snack), dietary type (veg/non-veg/egg/vegan), prep time, and per-serving macronutrients. The weekly planner computes a user's TDEE (Total Daily Energy Expenditure) from their BMI and goal, distributes calories intelligently across meals, and selects recipes that fit within calorie bands while respecting user preferences. The grocery list is auto-generated from the plan and deduplicates overlapping ingredients, giving users a ready-to-use shopping list. Progress tracking lets users log weight entries and see their BMI trend over time, alongside a simple meal completion tracker.

---

## Functional Requirements

### Onboarding & Profile

- **US-01** — As a new user, I can complete a guided onboarding flow (max 4 screens) that collects my name, age, biological sex, height (cm or ft/in), weight (kg or lbs), region preference (South Indian — Telangana/Andhra/Tamil), and dietary type (Vegetarian / Egg-Vegetarian / Non-Vegetarian / Vegan).
- **US-02** — As a new user, I can select my primary health goal: Lose Weight, Maintain Weight, or Gain Weight.
- **US-03** — As a new user, my BMI is automatically calculated from height and weight and displayed with an interpretive label (Underweight / Normal / Overweight / Obese) and my daily calorie target is computed and shown before I finalize onboarding.
- **US-04** — As a returning user, I can edit all profile fields from the Profile screen at any time; changes immediately recalculate BMI and daily calorie target.
- **US-05** — As a user, I can toggle unit preferences (metric/imperial) for height and weight on the profile screen; the app converts stored metric values for display only.
- **US-06** — As a user, I can select my activity level (Sedentary / Lightly Active / Moderately Active / Very Active) to refine my TDEE estimate.
- **US-07** — As a user, I can choose allergen/preference exclusions (e.g., No Peanuts, No Dairy, No Gluten) that are applied as hard filters when the planner selects recipes.

---

### Recipes & Browsing

- **US-08** — As a user, I can browse a curated library of South Indian recipes organized by meal type (Breakfast, Lunch, Dinner, Snack).
- **US-09** — As a user, I can filter recipes by: region (Telangana / Andhra / Tamil Nadu), dietary type, prep time (≤ 15 min / 15–30 min / 30–60 min / 60+ min), and calorie range (< 200 / 200–400 / 400–600 / 600+).
- **US-10** — As a user, I can search recipes by name or ingredient keyword; results are filtered to recipes matching my dietary type by default.
- **US-11** — As a user, I can view the full detail of a recipe including: name, image, region tag, prep time, servings, macro breakdown (calories, protein, carbs, fat, fiber), ingredient list with quantities, and step-by-step instructions.
- **US-12** — As a user, I can mark any recipe as a Favorite; favorites are persisted locally and accessible from a dedicated Favorites section.
- **US-13** — As a user, I can adjust the serving size on the Recipe Detail screen and all ingredient quantities and macros update proportionally.

---

### Weekly Planning

- **US-14** — As a user, I can tap "Generate Plan" on the Home screen to automatically create a 7-day meal plan tailored to my calorie target, region, and dietary preferences.
- **US-15** — As a user, I can view the weekly plan as a scrollable 7-day calendar grid, tapping each day to see its assigned meals (Breakfast, Lunch, Dinner, Snack).
- **US-16** — As a user, I can manually swap any meal in the plan by tapping it and choosing a replacement recipe from a filtered list (same meal type, within ±20% of the original calorie slot).
- **US-17** — As a user, I can re-generate the entire plan or regenerate a single day's plan while keeping the rest unchanged.
- **US-18** — As a user, I can see the estimated total daily calories for each day in the plan, with a visual indicator (green / amber / red) showing how far I am from my target.
- **US-19** — As a user, the generated plan respects my dietary type, region preference, allergen exclusions, and prioritizes my Favorited recipes when possible.
- **US-20** — As a user, I can save multiple named weekly plans (e.g., "Week 1 – Cut Phase") and load them later.

---

### Grocery List

- **US-21** — As a user, I can tap "Generate Grocery List" from any weekly plan to instantly create a deduplicated, combined shopping list for the full 7-day plan.
- **US-22** — As a user, the grocery list is organized by ingredient category (Vegetables & Greens / Grains & Flours / Lentils & Legumes / Dairy & Eggs / Meat & Poultry / Spices & Masalas / Oils & Condiments / Other).
- **US-23** — As a user, I can check off individual items on the grocery list as I shop; checked state persists within the session.
- **US-24** — As a user, I can manually add custom items to the grocery list.
- **US-25** — As a user, I can share the grocery list as plain text via the iOS share sheet.
- **US-26** — As a user, I can generate a grocery list for a single day (not just the whole week) by long-pressing a day in the weekly plan.

---

### Tracking

- **US-27** — As a user, I can log my current weight at any time from the Progress screen; each entry is stored with a timestamp and BMI is recomputed on entry.
- **US-28** — As a user, I can view a line chart of my weight and BMI history over the past 30 / 90 / 180 days.
- **US-29** — As a user, I can mark individual meals in the weekly plan as "completed" by tapping a checkbox next to each meal; overall completion percentage is calculated and displayed.
- **US-30** — As a user, I can see a weekly summary card showing: planned vs. completed meals (%), average daily calories from completed meals, and my latest BMI.
- **US-31** — As a user, my weight log and BMI history are stored locally (SwiftData) and never sent to any server.

---

## Non-Functional Requirements

### Performance
- App launch (cold start) must complete within 1.5 seconds on an iPhone 12 or newer.
- Recipe list must render with no perceptible lag for a library of up to 500 recipes; use lazy loading with `LazyVStack` or `List`.
- Meal plan generation must complete within 2 seconds for a 7-day plan on the main thread or offloaded to a `Task` in the ViewModel.
- Grocery list deduplication and aggregation must complete within 500 ms for any 7-day plan.

### Offline-First Behavior
- All recipe data ships as a bundled JSON file (`recipes.json`) embedded in the app bundle. No network request is required for any core feature.
- All user data (profile, weekly plans, grocery lists, weight log) is persisted locally using SwiftData with no iCloud sync in MVP (planned post-MVP).
- The app must be fully functional with zero internet connectivity after first launch.

### Error Handling
- If the planner cannot fill a meal slot (e.g., no recipes match all active filters for a calorie band), it relaxes the calorie constraint by ±15% and retries. If still no match, it inserts a placeholder "Choose Manually" slot and presents a banner: "We couldn't auto-fill [Meal] on [Day]. Tap to pick manually."
- All JSON decoding is performed with safe fallbacks; a corrupted or missing field logs to console and uses a safe default rather than crashing.
- SwiftData read/write errors are caught and displayed as non-blocking toast messages ("Could not save. Please try again.").
- Profile validation errors (e.g., height = 0, age > 120) are caught inline with field-level error messages.

### Privacy
- No analytics SDK, no crash reporting SDK, no advertising SDK in MVP.
- No user account, no login, no network traffic in MVP.
- All data is stored in the device's sandboxed SwiftData store.
- A brief Privacy Notice is shown on the final onboarding screen explaining local-only data storage.

### Accessibility
- All interactive elements must have accessibility labels and hints conforming to VoiceOver.
- Minimum touch target size: 44×44 pt.
- Dynamic Type support for all text elements.
- Color-blind safe palette: never rely on color alone to convey meaning; always pair color with a text label or icon.

### Supported OS & Devices
- iOS 17.0+ minimum deployment target (required for SwiftData stable API).
- iPhone only (Portrait orientation). iPad not targeted in MVP.

---

## Data Model (Very Detailed)

### 1. `UserProfile`

**Storage:** SwiftData `@Model` class (single-row singleton, identified by a fixed UUID).

| Property | Type | Description |
|---|---|---|
| `id` | `UUID` | Fixed UUID; always `UserProfile.defaultID`. |
| `name` | `String` | User's display name. |
| `age` | `Int` | Age in years (1–120). |
| `biologicalSex` | `BiologicalSex` (enum) | `.male`, `.female`, `.preferNotToSay`. |
| `heightCm` | `Double` | Height stored in centimetres; convert for display. |
| `weightKg` | `Double` | Current weight in kilograms; updated from weight log. |
| `regionPreference` | `IndianRegion` (enum) | `.telangana`, `.andhraPradesh`, `.tamilNadu`. |
| `dietType` | `DietType` (enum) | `.vegetarian`, `.eggVegetarian`, `.nonVegetarian`, `.vegan`. |
| `activityLevel` | `ActivityLevel` (enum) | `.sedentary`, `.lightlyActive`, `.moderatelyActive`, `.veryActive`. |
| `goal` | `HealthGoal` (enum) | `.loseWeight`, `.maintainWeight`, `.gainWeight`. |
| `allergenExclusions` | `[AllergenTag]` | Array of exclusion tags (e.g., `.peanuts`, `.dairy`, `.gluten`). |
| `preferMetricUnits` | `Bool` | `true` = display in cm/kg; `false` = ft-in/lbs. |
| `onboardingCompleted` | `Bool` | Guards showing the main app vs. onboarding flow. |
| `createdAt` | `Date` | Timestamp of profile creation. |

**Computed (not stored):**
- `bmi: Double` → `weightKg / (heightCm/100)²`
- `bmiStatus: BMIStatus` → derived from `bmi`
- `dailyCalorieTarget: Int` → computed via `CalorieCalculator.compute(for: self)` (see Planning Algorithm)

---

### 2. `BMIStatus`

**Type:** Swift `enum` (value type, not persisted independently).

```swift
enum BMIStatus: String, CaseIterable {
    case underweight   // BMI < 18.5
    case normal        // 18.5 ≤ BMI < 25.0
    case overweight    // 25.0 ≤ BMI < 30.0
    case obese         // BMI ≥ 30.0

    var label: String { rawValue.capitalized }
    var color: Color { /* .blue, .green, .orange, .red */ }
    var description: String { /* "Your BMI is in the healthy range." etc. */ }
}
```

---

### 3. `Recipe`

**Storage:** Decoded from bundled `recipes.json` into in-memory Swift structs; NOT stored in SwiftData. Favorites are stored as a `Set<String>` (recipe IDs) in SwiftData via `UserFavorites` model.

| Property | Type | Description |
|---|---|---|
| `id` | `String` | Unique slug, e.g. `"pesarattu-andhra"`. |
| `name` | `String` | Display name, e.g. "Pesarattu". |
| `localName` | `String?` | Native script name, e.g. "పెసరట్టు". |
| `region` | `IndianRegion` | `.andhraPradesh`, `.telangana`, `.tamilNadu`. |
| `mealType` | `MealType` (enum) | `.breakfast`, `.lunch`, `.dinner`, `.snack`. |
| `dietType` | `DietType` | `.vegetarian`, `.vegan`, etc. |
| `prepTimeMinutes` | `Int` | Preparation + cooking time in minutes. |
| `servings` | `Int` | Default number of servings the recipe yields. |
| `calories` | `Int` | Total kcal for `servings` servings. |
| `caloriesPerServing` | `Int` | Computed: `calories / servings`. |
| `protein` | `Double` | Grams protein (total for default servings). |
| `carbs` | `Double` | Grams carbohydrates. |
| `fat` | `Double` | Grams fat. |
| `fiber` | `Double` | Grams dietary fiber. |
| `ingredients` | `[Ingredient]` | List of ingredients with quantities. |
| `steps` | `[String]` | Ordered cooking steps as plain strings. |
| `tags` | `[String]` | Free-form tags: `"high-protein"`, `"festive"`, `"quick"`, etc. |
| `allergenTags` | `[AllergenTag]` | Tags for common allergens present in recipe. |
| `imageName` | `String` | Asset catalog image name (bundled asset). |
| `description` | `String` | 1–2 sentence recipe description. |

**Example JSON Snippet:**
```json
{
  "id": "pesarattu-andhra",
  "name": "Pesarattu",
  "localName": "పెసరట్టు",
  "region": "andhraPradesh",
  "mealType": "breakfast",
  "dietType": "vegan",
  "prepTimeMinutes": 30,
  "servings": 2,
  "calories": 320,
  "caloriesPerServing": 160,
  "protein": 14.0,
  "carbs": 52.0,
  "fat": 5.0,
  "fiber": 8.0,
  "imageName": "pesarattu",
  "description": "A protein-rich green moong dal crepe from Andhra Pradesh, typically served with ginger chutney.",
  "tags": ["high-protein", "gluten-free", "quick"],
  "allergenTags": [],
  "ingredients": [
    { "id": "ing-001", "name": "Green Moong Dal", "quantity": 1.0, "unit": "cup", "category": "lentilsLegumes" },
    { "id": "ing-002", "name": "Green Chillies", "quantity": 2.0, "unit": "whole", "category": "vegetablesGreens" },
    { "id": "ing-003", "name": "Ginger", "quantity": 0.5, "unit": "inch", "category": "spicesMasalas" },
    { "id": "ing-004", "name": "Oil", "quantity": 1.0, "unit": "tsp", "category": "oilsCondiments" },
    { "id": "ing-005", "name": "Salt", "quantity": 0.5, "unit": "tsp", "category": "spicesMasalas" }
  ],
  "steps": [
    "Soak green moong dal for 4–6 hours, then drain.",
    "Grind dal with green chillies, ginger, and salt into a coarse batter using minimal water.",
    "Heat a non-stick tawa on medium heat. Pour a ladle of batter and spread in a thin circle.",
    "Drizzle ½ tsp oil around the edges. Cook for 2–3 minutes until edges turn crisp.",
    "Flip and cook for 1 minute. Serve hot with ginger chutney."
  ]
}
```

---

### 4. `Ingredient`

**Type:** Swift `struct`, embedded inside `Recipe`.

| Property | Type | Description |
|---|---|---|
| `id` | `String` | Unique ID within the recipe, e.g. `"ing-001"`. |
| `name` | `String` | Ingredient name in English. |
| `quantity` | `Double` | Amount for the recipe's default serving count. |
| `unit` | `String` | Unit string: `"cup"`, `"tsp"`, `"g"`, `"whole"`, `"ml"`, `"inch"`, etc. |
| `category` | `IngredientCategory` (enum) | Used for grocery list grouping. |

**`IngredientCategory` enum cases:**
`.vegetablesGreens`, `.grainsFlours`, `.lentilsLegumes`, `.dairyEggs`, `.meatPoultry`, `.spicesMasalas`, `.oilsCondiments`, `.other`

---

### 5. `DailyPlan`

**Storage:** SwiftData `@Model`. Owned by a `WeeklyPlan`.

| Property | Type | Description |
|---|---|---|
| `id` | `UUID` | Auto-generated. |
| `dayIndex` | `Int` | 0 = Monday … 6 = Sunday. |
| `date` | `Date` | Calendar date this plan applies to. |
| `meals` | `[Meal]` | List of 3–4 `Meal` entries for the day. |
| `totalCalories` | `Int` | Sum of `meal.targetCalories` for the day. |
| `completedMealsCount` | `Int` | Count of meals marked as done. |
| `weeklyPlan` | `WeeklyPlan` | Back-reference to parent plan. |

---

### 6. `WeeklyPlan`

**Storage:** SwiftData `@Model`.

| Property | Type | Description |
|---|---|---|
| `id` | `UUID` | Auto-generated. |
| `name` | `String` | User-provided name, e.g. "Week 1 – Cut Phase". |
| `startDate` | `Date` | Monday date for week start. |
| `days` | `[DailyPlan]` | Exactly 7 `DailyPlan` objects, ordered Mon–Sun. |
| `createdAt` | `Date` | Creation timestamp. |
| `dailyCalorieTarget` | `Int` | Snapshot of user's target when plan was generated. |

---

### 7. `Meal`

**Storage:** SwiftData `@Model`. Owned by a `DailyPlan`.

| Property | Type | Description |
|---|---|---|
| `id` | `UUID` | Auto-generated. |
| `mealType` | `MealType` | `.breakfast`, `.lunch`, `.dinner`, `.snack`. |
| `recipeID` | `String` | References `Recipe.id` from the in-memory recipe library. |
| `servingCount` | `Double` | Number of servings assigned (default 1.0). |
| `targetCalories` | `Int` | Calorie slot assigned by the planner for this meal. |
| `actualCalories` | `Int` | `Int(recipe.caloriesPerServing * servingCount)` at plan time. |
| `isCompleted` | `Bool` | User has marked this meal as eaten. |
| `dailyPlan` | `DailyPlan` | Back-reference to parent day. |

---

### 8. `ShoppingItem`

**Storage:** SwiftData `@Model`. Owned by a `GroceryList` (see below).

| Property | Type | Description |
|---|---|---|
| `id` | `UUID` | Auto-generated. |
| `ingredientName` | `String` | Deduplicated ingredient name. |
| `totalQuantity` | `Double` | Aggregated quantity across all meals. |
| `unit` | `String` | Canonical unit after aggregation. |
| `category` | `IngredientCategory` | For grouped display. |
| `isChecked` | `Bool` | User has checked this off while shopping. |
| `isCustom` | `Bool` | `true` if user manually added this item. |

---

### 9. `GroceryList`

**Storage:** SwiftData `@Model`.

| Property | Type | Description |
|---|---|---|
| `id` | `UUID` | Auto-generated. |
| `weeklyPlanID` | `UUID?` | Optional reference to source `WeeklyPlan`. |
| `generatedAt` | `Date` | Timestamp of generation. |
| `items` | `[ShoppingItem]` | Full list of shopping items. |

---

### 10. `WeightEntry`

**Storage:** SwiftData `@Model`.

| Property | Type | Description |
|---|---|---|
| `id` | `UUID` | Auto-generated. |
| `weightKg` | `Double` | Logged weight in kg. |
| `bmi` | `Double` | BMI computed at time of logging (height from profile snapshot). |
| `loggedAt` | `Date` | Timestamp of the entry. |
| `note` | `String?` | Optional free-text note. |

---

### 11. `UserFavorites`

**Storage:** SwiftData `@Model` (single-row singleton).

| Property | Type | Description |
|---|---|---|
| `id` | `UUID` | Fixed UUID. |
| `recipeIDs` | `[String]` | Array of favorited `Recipe.id` strings. |

---

### Model Relationship Diagram

```
UserProfile (1) ─────────────────────── UserFavorites (1)
                                           │
WeeklyPlan (many) ──┬─── DailyPlan (7) ───┤
                    │        │             │
                    │      Meal (3-4)      │
                    │        │             │
                    │    Recipe.id ────────┘ (lookup in RecipeLibrary)
                    │
               GroceryList (1) ─── ShoppingItem (many)

UserProfile (1) ─── WeightEntry (many)
```

---

## Architecture

### MVVM Overview

The app follows strict MVVM with SwiftUI:
- **Models** are pure Swift structs/enums (value types for domain logic) and SwiftData `@Model` classes for persistence.
- **ViewModels** are `@Observable` classes (iOS 17 Observation framework, NOT `ObservableObject`). Each major screen or feature has one dedicated ViewModel. ViewModels own all business logic, data transformation, and coordination between the JSON recipe library and SwiftData persistence.
- **Views** are pure SwiftUI `View` structs. They read from ViewModels using the `@Environment` or direct property observation. Views never access SwiftData or JSON directly — all access goes through ViewModels.

### Data Flow

```
recipes.json (Bundle)
      │
      ▼
RecipeRepository.load()   ← called once at app launch
      │
      ▼
[Recipe] array (in-memory, shared via @Environment)
      │
      ├──► RecipeListViewModel (filters, search)
      ├──► PlannerViewModel (recipe selection)
      └──► RecipeDetailViewModel (single recipe)

SwiftData ModelContainer
      │
      ├──► UserProfileViewModel (read/write UserProfile)
      ├──► WeeklyPlanViewModel (read/write WeeklyPlan, DailyPlan, Meal)
      ├──► GroceryListViewModel (read/write GroceryList, ShoppingItem)
      └──► ProgressViewModel (read/write WeightEntry)
```

---

### Module & File Structure

```
ThaliApp/
├── ThaliApp.swift                      # @main entry, ModelContainer setup
├── AppEnvironment.swift                # Shared environment values injected at root
│
├── Models/
│   ├── Domain/
│   │   ├── Recipe.swift                # Recipe, Ingredient structs + JSON Codable
│   │   ├── Enums.swift                 # MealType, DietType, IndianRegion, ActivityLevel,
│   │   │                               # HealthGoal, BMIStatus, AllergenTag, IngredientCategory
│   │   └── BMICalculator.swift         # Pure functions: BMI, TDEE, CalorieTarget
│   │
│   ├── Persistence/
│   │   ├── UserProfile.swift           # SwiftData @Model
│   │   ├── WeeklyPlan.swift            # SwiftData @Model
│   │   ├── DailyPlan.swift             # SwiftData @Model
│   │   ├── Meal.swift                  # SwiftData @Model
│   │   ├── GroceryList.swift           # SwiftData @Model
│   │   ├── ShoppingItem.swift          # SwiftData @Model
│   │   ├── WeightEntry.swift           # SwiftData @Model
│   │   └── UserFavorites.swift         # SwiftData @Model
│   │
│   └── RecipeRepository.swift          # Loads + caches recipes.json; provides query methods
│
├── ViewModels/
│   ├── OnboardingViewModel.swift       # Manages multi-step onboarding state + profile creation
│   ├── ProfileViewModel.swift          # Reads/writes UserProfile; computes BMI & calorie target
│   ├── RecipeListViewModel.swift       # Filter state, search query, filtered recipe list
│   ├── RecipeDetailViewModel.swift     # Single recipe, serving adjustment, favorite toggle
│   ├── PlannerViewModel.swift          # Plan generation algorithm, swap meal, re-generate
│   ├── WeeklyPlanViewModel.swift       # CRUD for WeeklyPlan/DailyPlan/Meal in SwiftData
│   ├── GroceryListViewModel.swift      # Generate, display, check off, share grocery list
│   └── ProgressViewModel.swift         # Log weight, fetch WeightEntry history, chart data
│
├── Views/
│   ├── Root/
│   │   ├── ContentView.swift           # Root router: onboarding vs. main TabView
│   │   └── MainTabView.swift           # Tab bar: Home, Recipes, Plan, Grocery, Progress
│   │
│   ├── Onboarding/
│   │   ├── OnboardingContainerView.swift   # Step-based container with progress indicator
│   │   ├── Step1_BasicInfoView.swift       # Name, age, sex
│   │   ├── Step2_BodyMeasurementsView.swift # Height, weight, unit toggle
│   │   ├── Step3_PreferencesView.swift     # Region, diet type, allergens
│   │   ├── Step4_GoalActivityView.swift    # Goal, activity level
│   │   └── OnboardingSummaryView.swift     # BMI result + calorie target confirmation
│   │
│   ├── Home/
│   │   └── HomeView.swift              # Welcome card, BMI summary, quick actions
│   │
│   ├── Recipes/
│   │   ├── RecipeListView.swift        # Searchable, filterable list of recipes
│   │   ├── RecipeFilterView.swift      # Bottom sheet with filter controls
│   │   ├── RecipeCardView.swift        # Reusable card: image, name, macros, tags
│   │   └── RecipeDetailView.swift      # Full recipe detail: macros, ingredients, steps
│   │
│   ├── WeeklyPlan/
│   │   ├── WeeklyPlanView.swift        # 7-day calendar grid + daily calorie bar
│   │   ├── DayPlanView.swift           # Expanded single day: 3-4 meal slots
│   │   ├── MealSlotView.swift          # Individual meal slot with complete checkbox
│   │   ├── MealSwapView.swift          # Sheet: replacement recipe picker
│   │   └── PlanListView.swift          # List of saved weekly plans
│   │
│   ├── GroceryList/
│   │   ├── GroceryListView.swift       # Grouped, checkable shopping list
│   │   └── GroceryItemRowView.swift    # Single row: name, qty, unit, checkbox
│   │
│   ├── Progress/
│   │   ├── ProgressView.swift          # Weight/BMI chart + log entry + weekly summary card
│   │   └── WeightLogEntryView.swift    # Sheet: log new weight entry
│   │
│   ├── Profile/
│   │   └── ProfileView.swift           # All profile fields, editable form
│   │
│   └── Components/
│       ├── BMIGaugeView.swift          # Reusable semicircular BMI gauge
│       ├── MacroBarView.swift          # Horizontal macro breakdown bar
│       ├── CalorieBadgeView.swift      # Pill badge showing calorie count
│       ├── TagPillView.swift           # Chip-style tag (region, diet type, etc.)
│       └── ToastView.swift             # Non-blocking overlay message
│
├── Resources/
│   ├── recipes.json                    # Bundled recipe database
│   └── Assets.xcassets/               # Recipe images, app icon, colors
│
└── Utilities/
    ├── Extensions.swift                # Date+formatting, Double+rounded, Color+hex, etc.
    ├── UnitConverter.swift             # cm↔ft-in, kg↔lbs
    └── GroceryAggregator.swift         # Ingredient deduplication + unit normalization logic
```

---

## Screens and Navigation

### Navigation Structure

```
ContentView
  ├── (if !onboardingCompleted) → OnboardingContainerView (full screen cover)
  └── (if onboardingCompleted)  → MainTabView
        ├── Tab 0: HomeView
        │     └── → WeeklyPlanView (NavigationLink)
        │           └── → DayPlanView
        │                 └── → RecipeDetailView
        │                       └── MealSwapView (sheet)
        ├── Tab 1: RecipeListView
        │     ├── RecipeFilterView (sheet)
        │     └── → RecipeDetailView (NavigationLink)
        ├── Tab 2: PlanListView / WeeklyPlanView (active plan)
        │     └── (same sub-nav as Tab 0 WeeklyPlan branch)
        ├── Tab 3: GroceryListView
        └── Tab 4: ProgressView
              ├── WeightLogEntryView (sheet)
              └── → ProfileView (NavigationLink from toolbar)
```

---

### Screen Specifications

#### Screen: Onboarding — `OnboardingContainerView` + Step Views

**Purpose:** Collect all data needed to create a `UserProfile` and compute an initial BMI and calorie target before the user accesses the main app.

**UI Elements:**
- Linear progress bar at top (0–4 steps).
- "Back" and "Continue" buttons; "Continue" disabled until all required fields on current step are valid.
- Step 1 (`Step1_BasicInfoView`): `TextField` for name, `Picker` for biological sex, `Stepper` for age.
- Step 2 (`Step2_BodyMeasurementsView`): Height input (segmented `cm` / `ft & in` toggle), weight input (`kg` / `lbs` toggle), numeric input with validation.
- Step 3 (`Step3_PreferencesView`): Region picker (segmented control: Telangana / Andhra / Tamil Nadu), diet type picker, allergen multi-select grid (checkbox chips).
- Step 4 (`Step4_GoalActivityView`): Goal selection (3 large cards with icon + label), activity level picker.
- Summary (`OnboardingSummaryView`): BMI gauge, BMI label, calorie target, brief explanation, "Get Started" button.

**Main User Actions:** Fill fields → tap Continue → back-navigate to fix → tap "Get Started".

**ViewModel: `OnboardingViewModel`**
- **Inputs:** All field values from step views via `@Binding` or `@Bindable`.
- **Outputs:** `func saveProfile()` → writes `UserProfile` to SwiftData and sets `onboardingCompleted = true`, triggering `ContentView` to show `MainTabView`.
- **Validation:** `var canProceedFromStep: [Int: Bool]` — computed per step.

---

#### Screen: Home — `HomeView`

**Purpose:** Dashboard that shows BMI status, daily calorie target, quick action buttons, and an at-a-glance peek at today's meals if a plan exists.

**UI Elements:**
- Greeting header with user name.
- `BMIGaugeView`: Semicircular gauge, numeric BMI, colored `BMIStatus` label.
- Calorie target card: "Your daily target: 1,850 kcal" with goal label ("Weight Loss").
- "Today's Meals" horizontal scroll if a plan exists; each card shows meal type + recipe name.
- "Generate New Plan" button → `PlannerViewModel.generatePlan()` → navigates to `WeeklyPlanView`.
- "View Progress" link → `ProgressView`.

**ViewModel: `ProfileViewModel`**
- **Inputs:** None (reads persisted `UserProfile`).
- **Outputs:** `bmi: Double`, `bmiStatus: BMIStatus`, `dailyCalorieTarget: Int`, `userName: String`, `todaysMeals: [Meal]?`.

---

#### Screen: Recipe List — `RecipeListView`

**Purpose:** Searchable, filterable browse experience for the full recipe library.

**UI Elements:**
- `SearchBar` (`.searchable` modifier on `NavigationStack`).
- Filter icon button → opens `RecipeFilterView` (bottom sheet).
- `LazyVStack` of `RecipeCardView` items showing: image thumbnail, name, region tag pill, diet type icon, calorie badge, prep time badge.
- "Favorites" toggle in toolbar to show only favorited recipes.
- Section headers for meal type if no search/filter active.

**Main User Actions:** Search by name/ingredient → apply filters → tap card → `RecipeDetailView` → favorite/unfavorite.

**ViewModel: `RecipeListViewModel`**
- **Inputs:** `searchText: String`, `activeFilters: RecipeFilter` struct (region, dietType, prepTimeBand, calorieBand, favoritesOnly).
- **Outputs:** `filteredRecipes: [Recipe]` — computed from `RecipeRepository` + active filters. `favoriteIDs: Set<String>` from SwiftData.
- **Methods:** `toggleFavorite(recipeID: String)`, `clearFilters()`.

---

#### Screen: Recipe Detail — `RecipeDetailView`

**Purpose:** Full recipe display with macro information, adjustable servings, ingredient list, and step-by-step instructions.

**UI Elements:**
- Hero image (full width, 220 pt height).
- Recipe name + local name (if available) as subheader.
- Tag row: region, diet type, prep time, meal type as `TagPillView` chips.
- `MacroBarView`: horizontal proportional bar (protein / carbs / fat) + individual macro chips below (e.g., "🔥 320 kcal · 🥚 14g protein · 🍞 52g carbs · 🫒 5g fat").
- Serving adjuster: `Stepper` (1–10 servings); all quantities and macros update reactively.
- Ingredient list: checkable rows showing quantity × serving multiplier + unit + name.
- Steps list: numbered steps.
- "Add to Plan" button (if presented from `MealSwapView` context).
- Heart icon in toolbar for favorite toggle.

**ViewModel: `RecipeDetailViewModel`**
- **Inputs:** `recipe: Recipe` (passed on init), `servingCount: Double` (observable state).
- **Outputs:** `adjustedCalories: Int`, `adjustedIngredients: [(name: String, adjustedQty: Double, unit: String)]`, `isFavorite: Bool`.
- **Methods:** `toggleFavorite()`, `adjustedQuantity(for ingredient: Ingredient) -> Double`.

---

#### Screen: Weekly Plan — `WeeklyPlanView` + `DayPlanView`

**Purpose:** Display and interact with the 7-day meal plan as a scrollable weekly calendar.

**UI Elements (`WeeklyPlanView`):**
- Horizontal day selector (Mon–Sun) with day abbreviation + date number.
- Selected day expands to show `DayPlanView`.
- Each day chip shows a calorie bar colored green/amber/red relative to target.
- "Re-generate" button in toolbar (full plan).
- Plan name in navigation title; editable via tap.

**UI Elements (`DayPlanView`):**
- Vertical list of `MealSlotView` for Breakfast, Lunch, Dinner, Snack.
- Each `MealSlotView` shows: meal type label, recipe name, calorie count, completion checkbox.
- Tapping a meal → `RecipeDetailView`.
- Long-pressing a meal → context menu: "Swap Meal", "Mark Complete", "Remove".
- "Generate Grocery List for Today" button at bottom.

**Main User Actions:** Select day → view meals → check off meals → swap a meal → navigate to recipe detail.

**ViewModels: `WeeklyPlanViewModel` + `PlannerViewModel`**
- `WeeklyPlanViewModel`: Owns SwiftData queries for `WeeklyPlan`/`DailyPlan`/`Meal`. Handles `toggleMealCompletion(meal: Meal)`, `swapMeal(meal: Meal, newRecipeID: String)`, `saveplan()`.
- `PlannerViewModel`: Stateless computation. `func generateWeeklyPlan(for profile: UserProfile, recipes: [Recipe]) -> WeeklyPlan`. Also `func suggestSwaps(for meal: Meal, recipes: [Recipe]) -> [Recipe]`.
- **Inputs to Views:** `activeWeeklyPlan: WeeklyPlan?`, `selectedDayIndex: Int`.
- **Outputs from Views:** Completion toggles, swap selections.

---

#### Screen: Meal Swap — `MealSwapView` (Sheet)

**Purpose:** Allow the user to pick a replacement recipe for a specific meal slot.

**UI Elements:**
- Sheet title: "Swap [MealType]".
- Brief info: "Target: ~[X] kcal (±20%)".
- Searchable list of compatible recipes filtered by meal type + calorie band + user diet type.
- Each row: recipe name, calorie badge, prep time badge, region tag.
- Tapping a row confirms the swap and dismisses the sheet.

**ViewModel: `PlannerViewModel`**
- **Inputs:** `originalMeal: Meal`, `allRecipes: [Recipe]`, `userProfile: UserProfile`.
- **Outputs:** `compatibleSwaps: [Recipe]` (pre-filtered).

---

#### Screen: Grocery List — `GroceryListView`

**Purpose:** Show the auto-generated, deduplicated shopping list grouped by ingredient category.

**UI Elements:**
- Navigation title: "Grocery List".
- `List` with sections keyed by `IngredientCategory`.
- Each `GroceryItemRowView`: checkbox + ingredient name + quantity + unit.
- Swipe-to-delete to remove an item.
- Toolbar: "Add Item" (text field sheet) + Share icon (iOS share sheet with plain text export).
- "Checked Items" section at the bottom (collapsed by default) for completed items.

**ViewModel: `GroceryListViewModel`**
- **Inputs:** `weeklyPlan: WeeklyPlan` (on generation), or existing persisted `GroceryList`.
- **Outputs:** `groupedItems: [IngredientCategory: [ShoppingItem]]`, `shareableText: String`.
- **Methods:** `generateList(from weeklyPlan: WeeklyPlan)`, `toggleItem(_ item: ShoppingItem)`, `addCustomItem(name: String, quantity: Double, unit: String, category: IngredientCategory)`, `shareList() -> String`.

---

#### Screen: Progress — `ProgressView`

**Purpose:** Weight and BMI trend chart + weekly summary card + weight log entry.

**UI Elements:**
- Segmented control: 30 / 90 / 180 days (controls chart date range).
- Swift Charts `LineChart` with dual Y-axes: weight (kg) on left, BMI on right. Two lines, distinct colors.
- Current stats card: latest weight, current BMI, BMI status badge.
- Weekly summary card: meals completed this week (e.g., "14/21"), completion %, average daily calories.
- "Log Weight" floating action button → `WeightLogEntryView` sheet.
- Scrollable log history below chart: date + weight + BMI rows.

**ViewModel: `ProgressViewModel`**
- **Inputs:** Selected date range.
- **Outputs:** `chartData: [WeightEntry]`, `currentBMI: Double`, `completionRate: Double`, `avgCalories: Int`.
- **Methods:** `logWeight(kg: Double, note: String?)`, `deleteEntry(_ entry: WeightEntry)`.

---

#### Screen: Profile — `ProfileView`

**Purpose:** Display and edit all user profile fields.

**UI Elements:**
- Form with sections: Personal Info (name, age, sex), Body Measurements (height, weight + unit toggle), Preferences (region, diet type, allergens, activity level), Goal.
- Each field is tappable/editable inline.
- "BMI & Target" live preview card at top updates as fields change (debounced by 300 ms).
- "Save Changes" button in toolbar; shows validation errors inline.

**ViewModel: `ProfileViewModel`**
- **Inputs:** `@Bindable var profile: UserProfile` from SwiftData.
- **Outputs:** `bmi`, `bmiStatus`, `dailyCalorieTarget`.
- **Methods:** `save()` — writes changes to SwiftData.

---

## Planning Algorithm

### Step 1: Compute Daily Calorie Target

The daily calorie target is computed using the **Mifflin-St Jeor BMR** equation, then multiplied by an activity factor and adjusted for goal.

```
// BMR (Mifflin-St Jeor)
if male:
    BMR = 10 × weightKg + 6.25 × heightCm − 5 × age + 5
if female:
    BMR = 10 × weightKg + 6.25 × heightCm − 5 × age − 161

// TDEE = BMR × Activity Multiplier
ActivityMultiplier:
    .sedentary        → 1.2
    .lightlyActive    → 1.375
    .moderatelyActive → 1.55
    .veryActive       → 1.725

TDEE = BMR × activityMultiplier

// Goal Adjustment
CalorieTarget:
    .loseWeight    → TDEE − 500   (clamped to min 1200 kcal)
    .maintainWeight → TDEE
    .gainWeight    → TDEE + 300
```

**Swift file:** `BMICalculator.swift` — static functions only; no side effects.

---

### Step 2: Allocate Calories Across Meals

Given `dailyCalorieTarget`, distribute across 4 meal slots using fixed percentage bands:

| Meal Type | % of Daily Target | Example (1800 kcal) |
|---|---|---|
| Breakfast | 25% | 450 kcal |
| Lunch | 35% | 630 kcal |
| Dinner | 30% | 540 kcal |
| Snack | 10% | 180 kcal |

Each meal slot has a **calorie band**: `[targetCalories × 0.85 ... targetCalories × 1.15]` (±15%).

---

### Step 3: Filter Candidates for Each Slot

For each `(dayIndex, mealType)` combination:

1. **Hard filters** (must ALL pass):
   - `recipe.mealType == mealType`
   - `recipe.dietType` is compatible with `userProfile.dietType` (e.g., `.vegan` user must get `.vegan` recipes; `.nonVegetarian` user can get veg OR non-veg).
   - `recipe.allergenTags` has NO intersection with `userProfile.allergenExclusions`.
   - `recipe.region == userProfile.regionPreference` (unless no candidates remain after other filters — see Step 4).
   - `recipe.caloriesPerServing` falls within `[slotCalories × 0.85 ... slotCalories × 1.15]`.

2. **Soft preference** (prefer but not required):
   - Prioritize recipes in `userFavorites.recipeIDs`.

3. **Diversity constraint**:
   - Track `usedRecipeIDs: Set<String>` within the current weekly plan. Avoid reusing a recipe for the same meal type more than once per week. If forced to reuse (fewer than 7 candidates), allow reuse on day 5+.

---

### Step 4: Fallback Strategy

If Step 3 yields zero candidates after hard filters:

1. **Relax calorie band** to ±25% and retry.
2. If still zero: **Relax region filter** (include all South Indian regions regardless of preference) and retry with ±15% band.
3. If still zero: **Insert a placeholder** `Meal` with `recipeID = "manual-selection-required"` and `isCompleted = false`. The UI shows a "Choose Manually" prompt.

---

### Step 5: Select Recipe from Candidates

```swift
func selectRecipe(from candidates: [Recipe], usedIDs: Set<String>, favorites: Set<String>) -> Recipe {
    // 1. Filter out already-used recipes
    let unused = candidates.filter { !usedIDs.contains($0.id) }
    let pool = unused.isEmpty ? candidates : unused

    // 2. Prioritize favorites
    let favored = pool.filter { favorites.contains($0.id) }
    if !favored.isEmpty {
        return favored.randomElement()!
    }

    // 3. Random selection from remaining pool
    return pool.randomElement()!
}
```

---

### Step 6: Full Planner Pseudocode

```swift
func generateWeeklyPlan(
    profile: UserProfile,
    recipes: [Recipe],
    favorites: Set<String>
) -> WeeklyPlan {

    let dailyTarget = CalorieCalculator.dailyTarget(for: profile)
    let mealSlots: [(MealType, Double)] = [
        (.breakfast, 0.25),
        (.lunch, 0.35),
        (.dinner, 0.30),
        (.snack, 0.10)
    ]

    var weeklyDays: [DailyPlan] = []
    var usedRecipeIDs: Set<String> = []

    for dayIndex in 0..<7 {
        var meals: [Meal] = []

        for (mealType, fraction) in mealSlots {
            let slotCalories = Int(Double(dailyTarget) * fraction)
            let low = Int(Double(slotCalories) * 0.85)
            let high = Int(Double(slotCalories) * 1.15)

            // Step 3 hard filters
            var candidates = recipes.filter { recipe in
                recipe.mealType == mealType &&
                isCompatibleDiet(recipe: recipe, profile: profile) &&
                hasNoExcludedAllergens(recipe: recipe, profile: profile) &&
                recipe.region == profile.regionPreference &&
                (low...high).contains(recipe.caloriesPerServing)
            }

            // Step 4 fallbacks
            if candidates.isEmpty {
                candidates = relaxCalorieBand(recipes, mealType, profile, slotCalories, band: 0.25)
            }
            if candidates.isEmpty {
                candidates = relaxRegion(recipes, mealType, profile, slotCalories, band: 0.25)
            }

            if candidates.isEmpty {
                // Insert placeholder
                meals.append(Meal(mealType: mealType, recipeID: "manual-selection-required",
                                  targetCalories: slotCalories, isCompleted: false))
            } else {
                let chosen = selectRecipe(from: candidates, usedIDs: usedRecipeIDs, favorites: favorites)
                usedRecipeIDs.insert(chosen.id)
                meals.append(Meal(
                    mealType: mealType,
                    recipeID: chosen.id,
                    servingCount: computeServingCount(recipe: chosen, targetCalories: slotCalories),
                    targetCalories: slotCalories,
                    actualCalories: chosen.caloriesPerServing,
                    isCompleted: false
                ))
            }
        }

        weeklyDays.append(DailyPlan(
            dayIndex: dayIndex,
            date: Calendar.current.date(byAdding: .day, value: dayIndex, to: weekStart)!,
            meals: meals,
            totalCalories: meals.map(\.targetCalories).reduce(0, +)
        ))
    }

    return WeeklyPlan(
        name: "Week of \(weekStart.formatted(.dateTime.month().day()))",
        startDate: weekStart,
        days: weeklyDays,
        dailyCalorieTarget: dailyTarget
    )
}

// Serving count: scale recipe servings so actualCalories ≈ targetCalories
func computeServingCount(recipe: Recipe, targetCalories: Int) -> Double {
    let ratio = Double(targetCalories) / Double(recipe.caloriesPerServing)
    // Round to nearest 0.5 for practicality
    return (ratio * 2.0).rounded() / 2.0
}
```

---

### Step 7: Grocery List Generation

```swift
func generateGroceryList(from weeklyPlan: WeeklyPlan, recipes: RecipeRepository) -> GroceryList {
    // 1. Collect all (ingredient, quantity × servingCount) tuples from all meals
    // 2. Normalize units (e.g., "tbsp" and "tablespoon" → "tbsp"; "g" and "gram" → "g")
    // 3. Group by ingredient name (case-insensitive, trimmed)
    // 4. Sum quantities within each group (only if units match; flag mismatches)
    // 5. Map each group to ShoppingItem with category from Ingredient.category
    // 6. Sort within each IngredientCategory alphabetically
    // 7. Return GroceryList with all ShoppingItems
}
```

Unit normalization map (in `GroceryAggregator.swift`):
```
"tablespoon", "tbsp"   → "tbsp"
"teaspoon", "tsp"      → "tsp"
"gram", "grams", "g"   → "g"
"kilogram", "kg"       → "kg"
"milliliter", "ml"     → "ml"
"liter", "litre", "l"  → "l"
"cup", "cups"          → "cup"
"whole", "nos", "no."  → "whole"
```

---

## Future Extensions

### AI Food Logging (Camera)
- Integrate Vision framework for real-time food item detection from camera feed.
- Map detected items to recipes or custom food entries in the nutritional database.
- Allow users to photograph a home-cooked meal and have AI estimate macros.
- Requires a server-side model endpoint or on-device Core ML model.

### AI Nutrition Assistant (Chat)
- A conversational in-app assistant (powered by a language model API) that can answer questions like "Is pesarattu a good breakfast for weight loss?" or "Suggest a high-protein South Indian dinner under 500 kcal."
- The assistant has access to the user's active weekly plan and weight log to give contextual answers.

### More Indian Regions
- Phase 2: North Indian (Punjabi, UP), Maharashtrian, Bengali.
- Phase 3: Rajasthani, Gujarati, Kerala, Karnataka.
- Each region ships as an independently downloadable recipe pack to manage app bundle size.

### Multi-language Support
- Telugu, Tamil, Hindi UI localizations.
- Recipe ingredient names in regional languages.
- Use `String(localized:)` with `Localizable.xcstrings` (Xcode 15+).

### iCloud Sync
- Sync `UserProfile`, `WeeklyPlan`, and `WeightEntry` across devices via CloudKit + SwiftData `ModelConfiguration` with `.cloudKit` option.
- Requires Apple Developer Team provisioning with iCloud entitlement.

### Meal Logging from Plan
- Allow users to log actual food eaten (not just "completed") with calorie deviation tracking.
- Show "planned vs. actual" calorie chart in Progress tab.

### Apple Health Integration
- Read body weight and height from HealthKit to pre-fill and sync profile.
- Write completed meal nutritional data to HealthKit Dietary records.
- Requires `NSHealthShareUsageDescription` and `NSHealthUpdateUsageDescription` plist keys.

### Social Sharing & Challenges
- Allow users to share their weekly meal plan as a styled image card via the iOS share sheet.
- Weekly challenges (e.g., "Complete 14 of 21 planned meals this week") with in-app badges.

### Subscription / Monetization (Post-MVP)
- Free tier: 1 active plan, basic recipe library (first 100 recipes).
- Premium (StoreKit 2 subscription): Unlimited plans, full recipe library, AI assistant, HealthKit sync.
