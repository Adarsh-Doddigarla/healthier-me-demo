import SwiftUI

struct MealSlotView: View {
    let meal: Meal
    let recipeName: String
    let onSwap: () -> Void

    @Environment(WeeklyPlanViewModel.self) private var weeklyPlanViewModel

    var body: some View {
        HStack(spacing: 12) {
            Button {
                weeklyPlanViewModel.toggleMealCompletion(meal: meal)
            } label: {
                Image(systemName: meal.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(meal.isCompleted ? .green : .secondary)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(meal.isCompleted ? "Mark meal incomplete" : "Mark meal complete")

            VStack(alignment: .leading, spacing: 4) {
                Text(meal.mealType.displayName)
                    .font(.subheadline.weight(.semibold))
                Text(recipeName)
                    .font(.body)
                Text("\(meal.targetCalories) kcal")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .contextMenu {
            Button("Swap Meal") {
                onSwap()
            }

            Button(meal.isCompleted ? "Mark Incomplete" : "Mark Complete") {
                weeklyPlanViewModel.toggleMealCompletion(meal: meal)
            }
        }
    }
}
