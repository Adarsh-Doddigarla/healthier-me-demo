import Foundation
import SwiftData

@Model
final class GroceryList {
    var id: UUID
    var weeklyPlanID: UUID?
    var generatedAt: Date
    @Relationship(deleteRule: .cascade, inverse: \ShoppingItem.groceryList)
    var items: [ShoppingItem]

    init(
        id: UUID = UUID(),
        weeklyPlanID: UUID? = nil,
        generatedAt: Date = .now,
        items: [ShoppingItem] = []
    ) {
        self.id = id
        self.weeklyPlanID = weeklyPlanID
        self.generatedAt = generatedAt
        self.items = items
    }
}
