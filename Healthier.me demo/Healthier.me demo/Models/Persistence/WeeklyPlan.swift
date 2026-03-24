import Foundation
import SwiftData

@Model
final class WeeklyPlan {
    var id: UUID
    var name: String
    var startDate: Date
    @Relationship(deleteRule: .cascade, inverse: \DailyPlan.weeklyPlan)
    var days: [DailyPlan]
    var createdAt: Date
    var dailyCalorieTarget: Int

    init(
        id: UUID = UUID(),
        name: String,
        startDate: Date,
        days: [DailyPlan] = [],
        createdAt: Date = .now,
        dailyCalorieTarget: Int
    ) {
        self.id = id
        self.name = name
        self.startDate = startDate
        self.days = days
        self.createdAt = createdAt
        self.dailyCalorieTarget = dailyCalorieTarget
    }
}
