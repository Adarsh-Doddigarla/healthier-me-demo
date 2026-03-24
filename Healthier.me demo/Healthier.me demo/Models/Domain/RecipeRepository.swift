import Foundation
import Observation

enum RecipePrepTimeBand: String, Codable, CaseIterable, Identifiable {
    case under15Minutes
    case from15To30Minutes
    case from30To60Minutes
    case over60Minutes

    var id: String { rawValue }

    func contains(_ prepTimeMinutes: Int) -> Bool {
        switch self {
        case .under15Minutes:
            prepTimeMinutes <= 15
        case .from15To30Minutes:
            (15...30).contains(prepTimeMinutes)
        case .from30To60Minutes:
            (30...60).contains(prepTimeMinutes)
        case .over60Minutes:
            prepTimeMinutes > 60
        }
    }
}

enum RecipeCalorieBand: String, Codable, CaseIterable, Identifiable {
    case under200
    case from200To400
    case from400To600
    case over600

    var id: String { rawValue }

    func contains(_ caloriesPerServing: Int) -> Bool {
        switch self {
        case .under200:
            caloriesPerServing < 200
        case .from200To400:
            (200...400).contains(caloriesPerServing)
        case .from400To600:
            (400...600).contains(caloriesPerServing)
        case .over600:
            caloriesPerServing > 600
        }
    }
}

struct RecipeFilter {
    var searchText = ""
    var mealType: MealType?
    var region: IndianRegion?
    var dietType: DietType?
    var prepTimeBand: RecipePrepTimeBand?
    var calorieBand: RecipeCalorieBand?
    var allergenExclusions: Set<AllergenTag> = []
    var favoritesOnly = false
    var favoriteIDs: Set<String> = []
}

@Observable
final class RecipeRepository {
    private(set) var recipes: [Recipe] = []

    init(bundle: Bundle = .main) {
        loadRecipes(from: bundle)
    }

    func recipe(id: String) -> Recipe? {
        recipes.first { $0.id == id }
    }

    func recipes(for mealType: MealType) -> [Recipe] {
        recipes.filter { $0.mealType == mealType }
    }

    func recipes(matching filter: RecipeFilter) -> [Recipe] {
        recipes.filter { recipe in
            if let mealType = filter.mealType, recipe.mealType != mealType {
                return false
            }

            if let region = filter.region, recipe.region != region {
                return false
            }

            if let dietType = filter.dietType, recipe.dietType != dietType {
                return false
            }

            if let prepTimeBand = filter.prepTimeBand, !prepTimeBand.contains(recipe.prepTimeMinutes) {
                return false
            }

            if let calorieBand = filter.calorieBand, !calorieBand.contains(recipe.caloriesPerServing) {
                return false
            }

            if !filter.allergenExclusions.isDisjoint(with: recipe.allergenTags) {
                return false
            }

            if filter.favoritesOnly, !filter.favoriteIDs.contains(recipe.id) {
                return false
            }

            let normalizedSearch = filter.searchText.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !normalizedSearch.isEmpty else { return true }

            let searchToken = normalizedSearch.localizedLowercase
            let ingredientMatch = recipe.ingredients.contains { ingredient in
                ingredient.name.localizedLowercase.contains(searchToken)
            }

            return recipe.name.localizedLowercase.contains(searchToken)
                || recipe.description.localizedLowercase.contains(searchToken)
                || recipe.tags.contains { $0.localizedLowercase.contains(searchToken) }
                || ingredientMatch
        }
    }

    private func loadRecipes(from bundle: Bundle) {
        guard let url = bundle.url(forResource: "recipes", withExtension: "json") else {
            print("RecipeRepository: recipes.json not found in bundle.")
            recipes = []
            return
        }

        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            recipes = try decoder.decode([Recipe].self, from: data)
        } catch {
            print("RecipeRepository: failed to decode recipes.json - \(error)")
            recipes = []
        }
    }
}
