import Foundation
import Observation
import SwiftData

@MainActor
@Observable
final class RecipeListViewModel {
    let modelContext: ModelContext
    let recipeRepository: RecipeRepository
    let userFavorites: UserFavorites

    var searchText = ""
    var activeFilter = RecipeFilter()

    init(modelContext: ModelContext, recipeRepository: RecipeRepository, userFavorites: UserFavorites) {
        self.modelContext = modelContext
        self.recipeRepository = recipeRepository
        self.userFavorites = userFavorites
    }

    var filteredRecipes: [Recipe] {
        var filter = activeFilter
        filter.searchText = searchText
        filter.favoriteIDs = Set(userFavorites.recipeIDs)
        return recipeRepository.recipes(matching: filter)
    }

    func toggleFavorite(recipeID: String) {
        if let index = userFavorites.recipeIDs.firstIndex(of: recipeID) {
            userFavorites.recipeIDs.remove(at: index)
        } else {
            userFavorites.recipeIDs.append(recipeID)
        }

        do {
            try modelContext.save()
        } catch {
            print("RecipeListViewModel.toggleFavorite error: \(error)")
        }
    }
}
