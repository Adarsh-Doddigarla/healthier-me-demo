import SwiftUI

struct GroceryListView: View {
    @Environment(GroceryListViewModel.self) private var viewModel
    @Environment(WeeklyPlanViewModel.self) private var weeklyPlanViewModel
    @Environment(RecipeRepository.self) private var recipeRepository

    var body: some View {
        List {
            if let activePlan = weeklyPlanViewModel.activePlan, viewModel.groceryList == nil {
                Button("Generate Grocery List") {
                    _ = viewModel.generateList(from: activePlan, repository: recipeRepository)
                }
            }

            ForEach(IngredientCategory.allCases) { category in
                if let items = viewModel.groupedItems[category], !items.isEmpty {
                    Section(category.displayName) {
                        ForEach(items) { item in
                            GroceryItemRowView(item: item)
                        }
                    }
                }
            }
        }
        .navigationTitle("Grocery")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                if !viewModel.shareableText.isEmpty {
                    ShareLink(item: viewModel.shareableText) {
                        Image(systemName: "square.and.arrow.up")
                    }
                }
            }
        }
    }
}
