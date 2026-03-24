import SwiftUI

struct HomeView: View {
    @Environment(ProfileViewModel.self) private var profileViewModel
    @Environment(WeeklyPlanViewModel.self) private var weeklyPlanViewModel
    @Environment(PlannerViewModel.self) private var plannerViewModel
    @Environment(RecipeRepository.self) private var recipeRepository

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Hello, \(displayName)")
                    .font(.largeTitle.bold())
                    .accessibilityLabel("Greeting for \(displayName)")

                VStack(alignment: .leading, spacing: 16) {
                    Text("BMI Summary")
                        .font(.headline)
                    BMIGaugeView(bmi: profileViewModel.bmi, status: profileViewModel.bmiStatus)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color.gray.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 20))

                VStack(alignment: .leading, spacing: 8) {
                    Text("Daily target")
                        .font(.headline)
                    Text("\(profileViewModel.dailyCalorieTarget) kcal")
                        .font(.title.bold())
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.green.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 18))

                if let todaysMeals = todaysMeals, !todaysMeals.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Today's Meals")
                            .font(.headline)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(todaysMeals) { meal in
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(meal.mealType.displayName)
                                            .font(.subheadline.weight(.semibold))
                                        Text(recipeRepository.recipe(id: meal.recipeID)?.name ?? "Choose Manually")
                                            .font(.body)
                                            .foregroundStyle(.secondary)
                                        Text("\(meal.targetCalories) kcal")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    .padding()
                                    .frame(width: 180, alignment: .leading)
                                    .background(Color.gray.opacity(0.08))
                                    .clipShape(RoundedRectangle(cornerRadius: 16))
                                }
                            }
                        }
                    }
                }

                Button("Generate Plan") {
                    let plan = plannerViewModel.generateWeeklyPlan(
                        profile: profileViewModel.profile,
                        recipes: recipeRepository.recipes,
                        favorites: []
                    )
                    weeklyPlanViewModel.savePlan(plan)
                }
                .buttonStyle(.borderedProminent)
                .font(.headline)
                .accessibilityLabel("Generate plan")
            }
            .padding()
        }
        .navigationTitle("Home")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Image("appLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 36, height: 36)
                    .accessibilityLabel("Healthier Me logo")
            }
        }
    }

    private var displayName: String {
        let trimmed = profileViewModel.profile.name.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? "there" : trimmed
    }

    private var todaysMeals: [Meal]? {
        weeklyPlanViewModel.activePlan?.days.first(where: {
            Calendar.current.isDateInToday($0.date)
        })?.meals
    }
}
