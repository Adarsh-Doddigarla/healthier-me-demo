import SwiftUI

struct RecipeCardView: View {
    let recipe: Recipe

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.gray.opacity(0.14))
                .frame(height: 140)
                .overlay {
                    Image(systemName: "fork.knife.circle")
                        .font(.system(size: 36))
                        .foregroundStyle(.secondary)
                }

            Text(recipe.name)
                .font(.headline)

            HStack {
                TagPillView(text: recipe.region.displayName, color: .green)
                Spacer()
                CalorieBadgeView(calories: recipe.caloriesPerServing)
            }

            Text("\(recipe.prepTimeMinutes) min prep")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(recipe.name), \(recipe.region.displayName), \(recipe.caloriesPerServing) calories")
    }
}
