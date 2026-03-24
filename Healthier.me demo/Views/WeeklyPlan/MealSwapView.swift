import SwiftUI

struct MealSwapView: View {
    let meal: Meal

    @Environment(PlannerViewModel.self) private var plannerViewModel
    @Environment(ProfileViewModel.self) private var profileViewModel
    @Environment(WeeklyPlanViewModel.self) private var weeklyPlanViewModel
    @Environment(RecipeRepository.self) private var recipeRepository
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        List {
            ForEach(plannerViewModel.suggestSwaps(for: meal, recipes: recipeRepository.recipes, profile: profileViewModel.profile)) { recipe in
                Button {
                    weeklyPlanViewModel.swapMeal(
                        meal: meal,
                        newRecipeID: recipe.id,
                        newCalories: recipe.caloriesPerServing
                    )
                    dismiss()
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(recipe.name)
                            Text(recipe.region.displayName)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        CalorieBadgeView(calories: recipe.caloriesPerServing)
                    }
                }
                .buttonStyle(.plain)
            }
        }
        .navigationTitle("Swap \(meal.mealType.displayName)")
    }
}
