import Foundation
import SwiftData

@Model
final class UserProfile {
    static let defaultID = UUID(uuidString: "11111111-1111-1111-1111-111111111111")!

    var id: UUID
    var name: String
    var age: Int
    var biologicalSex: BiologicalSex
    var heightCm: Double
    var weightKg: Double
    var regionPreference: IndianRegion
    var dietType: DietType
    var activityLevel: ActivityLevel
    var goal: HealthGoal
    var allergenExclusions: [AllergenTag]
    var preferMetricUnits: Bool
    var onboardingCompleted: Bool
    var createdAt: Date
    @Relationship(deleteRule: .cascade, inverse: \WeightEntry.userProfile)
    var weightEntries: [WeightEntry]

    init(
        id: UUID = UserProfile.defaultID,
        name: String = "",
        age: Int = 18,
        biologicalSex: BiologicalSex = .preferNotToSay,
        heightCm: Double = 170,
        weightKg: Double = 70,
        regionPreference: IndianRegion = .telangana,
        dietType: DietType = .vegetarian,
        activityLevel: ActivityLevel = .sedentary,
        goal: HealthGoal = .maintainWeight,
        allergenExclusions: [AllergenTag] = [],
        preferMetricUnits: Bool = true,
        onboardingCompleted: Bool = false,
        createdAt: Date = .now,
        weightEntries: [WeightEntry] = []
    ) {
        self.id = id
        self.name = name
        self.age = age
        self.biologicalSex = biologicalSex
        self.heightCm = heightCm
        self.weightKg = weightKg
        self.regionPreference = regionPreference
        self.dietType = dietType
        self.activityLevel = activityLevel
        self.goal = goal
        self.allergenExclusions = allergenExclusions
        self.preferMetricUnits = preferMetricUnits
        self.onboardingCompleted = onboardingCompleted
        self.createdAt = createdAt
        self.weightEntries = weightEntries
    }

    var bmi: Double {
        CalorieCalculator.bmi(weightKg: weightKg, heightCm: heightCm)
    }

    var bmiStatus: BMIStatus {
        CalorieCalculator.bmiStatus(bmi: bmi)
    }

    var dailyCalorieTarget: Int {
        let baseBMR = CalorieCalculator.bmr(
            weightKg: weightKg,
            heightCm: heightCm,
            age: age,
            sex: biologicalSex
        )
        let totalDailyEnergy = CalorieCalculator.tdee(bmr: baseBMR, activityLevel: activityLevel)
        return CalorieCalculator.dailyCalorieTarget(tdee: totalDailyEnergy, goal: goal)
    }
}
