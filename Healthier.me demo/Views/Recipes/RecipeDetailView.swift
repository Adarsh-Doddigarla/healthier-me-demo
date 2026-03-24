import SwiftUI
import SwiftData

struct RecipeDetailView: View {
    @Environment(RecipeDetailViewModel.self) private var viewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.gray.opacity(0.12))
                    .frame(height: 220)
                    .overlay {
                        Image(systemName: "photo")
                            .font(.system(size: 42))
                            .foregroundStyle(.secondary)
                    }

                VStack(alignment: .leading, spacing: 8) {
                    Text(viewModel.recipe.name)
                        .font(.largeTitle.bold())
                    if let localName = viewModel.recipe.localName {
                        Text(localName)
                            .font(.title3)
                            .foregroundStyle(.secondary)
                    }
                }

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        TagPillView(text: viewModel.recipe.region.displayName)
                        TagPillView(text: viewModel.recipe.dietType.displayName, color: .orange)
                        TagPillView(text: viewModel.recipe.mealType.displayName, color: .blue)
                        TagPillView(text: "\(viewModel.recipe.prepTimeMinutes) min", color: .purple)
                    }
                }

                MacroBarView(
                    protein: viewModel.adjustedProtein,
                    carbs: viewModel.adjustedCarbs,
                    fat: viewModel.adjustedFat
                )

                Text("Calories \(viewModel.adjustedCalories) • Protein \(Int(viewModel.adjustedProtein))g • Carbs \(Int(viewModel.adjustedCarbs))g • Fat \(Int(viewModel.adjustedFat))g")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Stepper("Servings: \(String(format: "%.1f", viewModel.servingCount))", value: Bindable(viewModel).servingCount, in: 1...10, step: 0.5)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Ingredients")
                        .font(.headline)

                    ForEach(Array(viewModel.adjustedIngredients.enumerated()), id: \.offset) { _, ingredient in
                        Text("\(String(format: "%.1f", ingredient.adjustedQty)) \(ingredient.unit) \(ingredient.name)")
                            .font(.body)
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("Steps")
                        .font(.headline)

                    ForEach(Array(viewModel.recipe.steps.enumerated()), id: \.offset) { index, step in
                        Text("\(index + 1). \(step)")
                            .font(.body)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Recipe")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    viewModel.toggleFavorite()
                } label: {
                    Image(systemName: viewModel.isFavorite ? "heart.fill" : "heart")
                }
                .accessibilityLabel(viewModel.isFavorite ? "Remove favorite" : "Add favorite")
            }
        }
    }
}
