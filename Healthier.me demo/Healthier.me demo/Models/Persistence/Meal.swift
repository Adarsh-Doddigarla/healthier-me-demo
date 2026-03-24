import Foundation
import SwiftData

@Model
final class Meal {
    var id: UUID
    var mealType: MealType
    var recipeID: String
    var servingCount: Double
    var targetCalories: Int
    var actualCalories: Int
    var isCompleted: Bool
    var dailyPlan: DailyPlan?

    init(
        id: UUID = UUID(),
        mealType: MealType,
        recipeID: String,
        servingCount: Double = 1,
        targetCalories: Int,
        actualCalories: Int,
        isCompleted: Bool = false,
        dailyPlan: DailyPlan? = nil
    ) {
        self.id = id
        self.mealType = mealType
        self.recipeID = recipeID
        self.servingCount = servingCount
        self.targetCalories = targetCalories
        self.actualCalories = actualCalories
        self.isCompleted = isCompleted
        self.dailyPlan = dailyPlan
    }
}
