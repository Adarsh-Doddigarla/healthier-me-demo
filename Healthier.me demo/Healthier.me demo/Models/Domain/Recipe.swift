import Foundation

struct Ingredient: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let quantity: Double
    let unit: String
    let category: IngredientCategory
}

struct Recipe: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let localName: String?
    let region: IndianRegion
    let mealType: MealType
    let dietType: DietType
    let prepTimeMinutes: Int
    let servings: Int
    let calories: Int
    let protein: Double
    let carbs: Double
    let fat: Double
    let fiber: Double
    let ingredients: [Ingredient]
    let steps: [String]
    let tags: [String]
    let allergenTags: [AllergenTag]
    let imageName: String
    let description: String

    var caloriesPerServing: Int {
        guard servings > 0 else { return 0 }
        return Int((Double(calories) / Double(servings)).rounded())
    }

    var proteinPerServing: Double {
        perServing(protein)
    }

    var carbsPerServing: Double {
        perServing(carbs)
    }

    var fatPerServing: Double {
        perServing(fat)
    }

    var fiberPerServing: Double {
        perServing(fiber)
    }

    private func perServing(_ value: Double) -> Double {
        guard servings > 0 else { return 0 }
        return value / Double(servings)
    }
}
