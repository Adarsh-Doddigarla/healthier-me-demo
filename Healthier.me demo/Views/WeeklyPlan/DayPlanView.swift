import SwiftUI

struct DayPlanView: View {
    let dayPlan: DailyPlan

    @Environment(RecipeRepository.self) private var recipeRepository
    @State private var selectedMealForSwap: Meal?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            ForEach(dayPlan.meals) { meal in
                MealSlotView(
                    meal: meal,
                    recipeName: recipeRepository.recipe(id: meal.recipeID)?.name ?? "Choose Manually",
                    onSwap: { selectedMealForSwap = meal }
                )
            }
        }
        .sheet(item: $selectedMealForSwap) { meal in
            NavigationStack {
                MealSwapView(meal: meal)
            }
        }
    }
}
