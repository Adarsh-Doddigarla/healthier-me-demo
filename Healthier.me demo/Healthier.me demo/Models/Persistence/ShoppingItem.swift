import Foundation
import SwiftData

@Model
final class ShoppingItem {
    var id: UUID
    var ingredientName: String
    var totalQuantity: Double
    var unit: String
    var category: IngredientCategory
    var isChecked: Bool
    var isCustom: Bool
    var groceryList: GroceryList?

    init(
        id: UUID = UUID(),
        ingredientName: String,
        totalQuantity: Double,
        unit: String,
        category: IngredientCategory,
        isChecked: Bool = false,
        isCustom: Bool = false,
        groceryList: GroceryList? = nil
    ) {
        self.id = id
        self.ingredientName = ingredientName
        self.totalQuantity = totalQuantity
        self.unit = unit
        self.category = category
        self.isChecked = isChecked
        self.isCustom = isCustom
        self.groceryList = groceryList
    }
}
