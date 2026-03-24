import Foundation
import Observation
import SwiftData

@MainActor
@Observable
final class PlannerViewModel {
    let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func generateWeeklyPlan(profile: UserProfile, recipes: [Recipe], favorites: Set<String>) -> WeeklyPlan {
        let dailyTarget = profile.dailyCalorieTarget
        let weekStart = startOfWeek(for: .now)
        let mealSlots: [(MealType, Double)] = [
            (.breakfast, 0.25),
            (.lunch, 0.35),
            (.dinner, 0.30),
            (.snack, 0.10)
        ]

        var dayPlans: [DailyPlan] = []
        var usedRecipeIDsByMealType: [MealType: Set<String>] = [:]

        for dayIndex in 0..<7 {
            var meals: [Meal] = []

            for (mealType, fraction) in mealSlots {
                let slotCalories = Int((Double(dailyTarget) * fraction).rounded())
                let selectedRecipe = selectRecipe(
                    for: mealType,
                    targetCalories: slotCalories,
                    profile: profile,
                    recipes: recipes,
                    favorites: favorites,
                    usedIDs: usedRecipeIDsByMealType[mealType, default: []],
                    allowReuse: dayIndex >= 4
                )

                let meal: Meal
                if let recipe = selectedRecipe {
                    let servingCount = computeServingCount(recipe: recipe, targetCalories: slotCalories)
                    let actualCalories = Int((Double(recipe.caloriesPerServing) * servingCount).rounded())
                    meal = Meal(
                        mealType: mealType,
                        recipeID: recipe.id,
                        servingCount: servingCount,
                        targetCalories: slotCalories,
                        actualCalories: actualCalories,
                        isCompleted: false
                    )
                    usedRecipeIDsByMealType[mealType, default: []].insert(recipe.id)
                } else {
                    meal = Meal(
                        mealType: mealType,
                        recipeID: "manual-selection-required",
                        servingCount: 1.0,
                        targetCalories: slotCalories,
                        actualCalories: 0,
                        isCompleted: false
                    )
                }

                meals.append(meal)
            }

            let date = Calendar.current.date(byAdding: .day, value: dayIndex, to: weekStart) ?? weekStart
            let dailyPlan = DailyPlan(
                dayIndex: dayIndex,
                date: date,
                meals: meals,
                totalCalories: meals.reduce(0) { $0 + $1.targetCalories }
            )
            dayPlans.append(dailyPlan)
        }

        let titleDate = weekStart.formatted(.dateTime.month(.abbreviated).day())
        return WeeklyPlan(
            name: "Week of \(titleDate)",
            startDate: weekStart,
            days: dayPlans,
            dailyCalorieTarget: dailyTarget
        )
    }

    func suggestSwaps(for meal: Meal, recipes: [Recipe], profile: UserProfile) -> [Recipe] {
        let low = Int((Double(meal.targetCalories) * 0.8).rounded())
        let high = Int((Double(meal.targetCalories) * 1.2).rounded())

        return recipes
            .filter { recipe in
                recipe.mealType == meal.mealType
                    && isDietCompatible(recipeDiet: recipe.dietType, with: profile.dietType)
                    && Set(recipe.allergenTags).isDisjoint(with: Set(profile.allergenExclusions))
                    && recipe.region == profile.regionPreference
                    && (low...high).contains(recipe.caloriesPerServing)
            }
            .sorted { lhs, rhs in
                lhs.caloriesPerServing < rhs.caloriesPerServing
            }
    }

    private func selectRecipe(
        for mealType: MealType,
        targetCalories: Int,
        profile: UserProfile,
        recipes: [Recipe],
        favorites: Set<String>,
        usedIDs: Set<String>,
        allowReuse: Bool
    ) -> Recipe? {
        var candidates = candidateRecipes(
            from: recipes,
            mealType: mealType,
            targetCalories: targetCalories,
            calorieBand: 0.15,
            region: profile.regionPreference,
            profile: profile
        )

        if candidates.isEmpty {
            candidates = candidateRecipes(
                from: recipes,
                mealType: mealType,
                targetCalories: targetCalories,
                calorieBand: 0.25,
                region: profile.regionPreference,
                profile: profile
            )
        }

        if candidates.isEmpty {
            candidates = candidateRecipes(
                from: recipes,
                mealType: mealType,
                targetCalories: targetCalories,
                calorieBand: 0.15,
                region: nil,
                profile: profile
            )
        }

        guard !candidates.isEmpty else {
            return nil
        }

        let pool: [Recipe]
        if allowReuse {
            pool = candidates
        } else {
            let unused = candidates.filter { !usedIDs.contains($0.id) }
            pool = unused.isEmpty ? candidates : unused
        }

        let favoritePool = pool.filter { favorites.contains($0.id) }
        return (favoritePool.isEmpty ? pool : favoritePool)
            .sorted { lhs, rhs in lhs.name < rhs.name }
            .first
    }

    private func candidateRecipes(
        from recipes: [Recipe],
        mealType: MealType,
        targetCalories: Int,
        calorieBand: Double,
        region: IndianRegion?,
        profile: UserProfile
    ) -> [Recipe] {
        let low = Int((Double(targetCalories) * (1 - calorieBand)).rounded())
        let high = Int((Double(targetCalories) * (1 + calorieBand)).rounded())

        return recipes.filter { recipe in
            recipe.mealType == mealType
                && isDietCompatible(recipeDiet: recipe.dietType, with: profile.dietType)
                && Set(recipe.allergenTags).isDisjoint(with: Set(profile.allergenExclusions))
                && (region == nil || recipe.region == region)
                && (low...high).contains(recipe.caloriesPerServing)
        }
    }

    private func isDietCompatible(recipeDiet: DietType, with userDiet: DietType) -> Bool {
        switch userDiet {
        case .vegan:
            return recipeDiet == .vegan
        case .vegetarian:
            return recipeDiet == .vegetarian || recipeDiet == .vegan
        case .eggVegetarian:
            return recipeDiet == .eggVegetarian || recipeDiet == .vegetarian || recipeDiet == .vegan
        case .nonVegetarian:
            return true
        }
    }

    private func computeServingCount(recipe: Recipe, targetCalories: Int) -> Double {
        guard recipe.caloriesPerServing > 0 else { return 1.0 }
        let ratio = Double(targetCalories) / Double(recipe.caloriesPerServing)
        return max(0.5, (ratio * 2).rounded() / 2)
    }

    private func startOfWeek(for date: Date) -> Date {
        var calendar = Calendar.current
        calendar.firstWeekday = 2
        let components = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: date)
        return calendar.date(from: components) ?? date
    }
}
