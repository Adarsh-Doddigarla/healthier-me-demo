import Foundation

enum CalorieCalculator {
    static func bmi(weightKg: Double, heightCm: Double) -> Double {
        guard weightKg > 0, heightCm > 0 else { return 0 }

        let heightMeters = heightCm / 100
        return weightKg / (heightMeters * heightMeters)
    }

    static func bmiStatus(bmi: Double) -> BMIStatus {
        switch bmi {
        case ..<18.5:
            .underweight
        case ..<25:
            .normal
        case ..<30:
            .overweight
        default:
            .obese
        }
    }

    static func bmr(weightKg: Double, heightCm: Double, age: Int, sex: BiologicalSex) -> Double {
        let base = (10 * weightKg) + (6.25 * heightCm) - (5 * Double(age))

        switch sex {
        case .male:
            return base + 5
        case .female:
            return base - 161
        case .preferNotToSay:
            return base - 78
        }
    }

    static func tdee(bmr: Double, activityLevel: ActivityLevel) -> Double {
        let multiplier: Double

        switch activityLevel {
        case .sedentary:
            multiplier = 1.2
        case .lightlyActive:
            multiplier = 1.375
        case .moderatelyActive:
            multiplier = 1.55
        case .veryActive:
            multiplier = 1.725
        }

        return bmr * multiplier
    }

    static func dailyCalorieTarget(tdee: Double, goal: HealthGoal) -> Int {
        let adjustedCalories: Double

        switch goal {
        case .loseWeight:
            adjustedCalories = max(1200, tdee - 500)
        case .maintainWeight:
            adjustedCalories = tdee
        case .gainWeight:
            adjustedCalories = tdee + 300
        }

        return Int(adjustedCalories.rounded())
    }
}
