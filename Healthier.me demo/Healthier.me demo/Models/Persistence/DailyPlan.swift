import Foundation
import SwiftData

@Model
final class DailyPlan {
    var id: UUID
    var dayIndex: Int
    var date: Date
    @Relationship(deleteRule: .cascade, inverse: \Meal.dailyPlan)
    var meals: [Meal]
    var totalCalories: Int
    var weeklyPlan: WeeklyPlan?

    init(
        id: UUID = UUID(),
        dayIndex: Int,
        date: Date,
        meals: [Meal] = [],
        totalCalories: Int = 0,
        weeklyPlan: WeeklyPlan? = nil
    ) {
        self.id = id
        self.dayIndex = dayIndex
        self.date = date
        self.meals = meals
        self.totalCalories = totalCalories
        self.weeklyPlan = weeklyPlan
    }

    var completedMealsCount: Int {
        meals.filter(\.isCompleted).count
    }
}
