import Foundation
import Observation
import SwiftData

@MainActor
@Observable
final class GroceryListViewModel {
    let modelContext: ModelContext

    var groceryList: GroceryList?

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    var groupedItems: [IngredientCategory: [ShoppingItem]] {
        Dictionary(grouping: groceryList?.items ?? [], by: \.category)
            .mapValues { items in
                items.sorted { $0.ingredientName.localizedCaseInsensitiveCompare($1.ingredientName) == .orderedAscending }
            }
    }

    var shareableText: String {
        let categories = IngredientCategory.allCases
        let sections = categories.compactMap { category -> String? in
            guard let items = groupedItems[category], !items.isEmpty else { return nil }

            let lines = items.map { item in
                "- \(item.ingredientName): \(formattedQuantity(item.totalQuantity)) \(item.unit)"
            }

            return ([category.displayName] + lines).joined(separator: "\n")
        }

        return sections.joined(separator: "\n\n")
    }

    func generateList(from plan: WeeklyPlan, repository: RecipeRepository) -> GroceryList {
        struct AggregateKey: Hashable {
            let normalizedName: String
            let normalizedUnit: String
        }

        struct AggregateValue {
            var displayName: String
            var quantity: Double
            var unit: String
            var category: IngredientCategory
        }

        var aggregates: [AggregateKey: AggregateValue] = [:]

        for day in plan.days {
            for meal in day.meals {
                guard let recipe = repository.recipe(id: meal.recipeID) else { continue }

                for ingredient in recipe.ingredients {
                    let normalizedName = ingredient.name.trimmingCharacters(in: .whitespacesAndNewlines).localizedLowercase
                    let normalizedUnit = normalizeUnit(ingredient.unit)
                    let quantity = ingredient.quantity * meal.servingCount
                    let key = AggregateKey(normalizedName: normalizedName, normalizedUnit: normalizedUnit)

                    if var existing = aggregates[key] {
                        existing.quantity += quantity
                        aggregates[key] = existing
                    } else {
                        aggregates[key] = AggregateValue(
                            displayName: ingredient.name,
                            quantity: quantity,
                            unit: normalizedUnit,
                            category: ingredient.category
                        )
                    }
                }
            }
        }

        let items = aggregates.values
            .map { value in
                ShoppingItem(
                    ingredientName: value.displayName,
                    totalQuantity: value.quantity,
                    unit: value.unit,
                    category: value.category
                )
            }
            .sorted { $0.ingredientName.localizedCaseInsensitiveCompare($1.ingredientName) == .orderedAscending }

        let list = GroceryList(weeklyPlanID: plan.id, items: items)
        modelContext.insert(list)
        groceryList = list

        do {
            try modelContext.save()
        } catch {
            print("GroceryListViewModel.generateList error: \(error)")
        }

        return list
    }

    func toggleItem(_ item: ShoppingItem) {
        item.isChecked.toggle()

        do {
            try modelContext.save()
        } catch {
            print("GroceryListViewModel.toggleItem error: \(error)")
        }
    }

    func addCustomItem(name: String, quantity: Double, unit: String, category: IngredientCategory) {
        guard let groceryList else { return }

        let item = ShoppingItem(
            ingredientName: name.trimmingCharacters(in: .whitespacesAndNewlines),
            totalQuantity: quantity,
            unit: normalizeUnit(unit),
            category: category,
            isCustom: true
        )

        groceryList.items.append(item)

        do {
            try modelContext.save()
        } catch {
            print("GroceryListViewModel.addCustomItem error: \(error)")
        }
    }

    private func normalizeUnit(_ unit: String) -> String {
        switch unit.trimmingCharacters(in: .whitespacesAndNewlines).localizedLowercase {
        case "tablespoon", "tablespoons", "tbsp":
            return "tbsp"
        case "teaspoon", "teaspoons", "tsp":
            return "tsp"
        case "gram", "grams", "g":
            return "g"
        case "kilogram", "kilograms", "kg":
            return "kg"
        case "milliliter", "milliliters", "ml":
            return "ml"
        case "liter", "liters", "litre", "litres", "l":
            return "l"
        case "cup", "cups":
            return "cup"
        default:
            return unit
        }
    }

    private func formattedQuantity(_ quantity: Double) -> String {
        if quantity.rounded() == quantity {
            return String(format: "%.0f", quantity)
        }

        return String(format: "%.1f", quantity)
    }
}
