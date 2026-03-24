import Foundation
import Observation
import SwiftData

@MainActor
@Observable
final class RecipeDetailViewModel {
    let modelContext: ModelContext
    let recipe: Recipe
    let userFavorites: UserFavorites

    var servingCount: Double = 1.0

    init(modelContext: ModelContext, recipe: Recipe, userFavorites: UserFavorites) {
        self.modelContext = modelContext
        self.recipe = recipe
        self.userFavorites = userFavorites
    }

    var isFavorite: Bool {
        userFavorites.recipeIDs.contains(recipe.id)
    }

    var adjustedCalories: Int {
        Int((Double(recipe.caloriesPerServing) * servingCount).rounded())
    }

    var adjustedProtein: Double {
        recipe.proteinPerServing * servingCount
    }

    var adjustedCarbs: Double {
        recipe.carbsPerServing * servingCount
    }

    var adjustedFat: Double {
        recipe.fatPerServing * servingCount
    }

    var adjustedFiber: Double {
        recipe.fiberPerServing * servingCount
    }

    var adjustedIngredients: [(name: String, adjustedQty: Double, unit: String)] {
        recipe.ingredients.map { ingredient in
            (
                name: ingredient.name,
                adjustedQty: adjustedQuantity(for: ingredient),
                unit: ingredient.unit
            )
        }
    }

    func adjustedQuantity(for ingredient: Ingredient) -> Double {
        ingredient.quantity * servingCount
    }

    func toggleFavorite() {
        if let index = userFavorites.recipeIDs.firstIndex(of: recipe.id) {
            userFavorites.recipeIDs.remove(at: index)
        } else {
            userFavorites.recipeIDs.append(recipe.id)
        }

        do {
            try modelContext.save()
        } catch {
            print("RecipeDetailViewModel.toggleFavorite error: \(error)")
        }
    }
}
