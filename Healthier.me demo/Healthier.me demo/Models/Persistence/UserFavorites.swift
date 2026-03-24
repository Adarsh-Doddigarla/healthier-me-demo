import Foundation
import SwiftData

@Model
final class UserFavorites {
    static let defaultID = UUID(uuidString: "22222222-2222-2222-2222-222222222222")!

    var id: UUID
    var recipeIDs: [String]

    init(id: UUID = UserFavorites.defaultID, recipeIDs: [String] = []) {
        self.id = id
        self.recipeIDs = recipeIDs
    }
}
