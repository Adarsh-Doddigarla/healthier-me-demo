import SwiftUI

struct OnboardingSummaryView: View {
    @Environment(OnboardingViewModel.self) private var onboardingViewModel

    private var bmi: Double {
        CalorieCalculator.bmi(weightKg: onboardingViewModel.weightKg, heightCm: onboardingViewModel.heightCm)
    }

    private var bmiStatus: BMIStatus {
        CalorieCalculator.bmiStatus(bmi: bmi)
    }

    private var calorieTarget: Int {
        let bmr = CalorieCalculator.bmr(
            weightKg: onboardingViewModel.weightKg,
            heightCm: onboardingViewModel.heightCm,
            age: onboardingViewModel.age,
            sex: onboardingViewModel.biologicalSex
        )
        let tdee = CalorieCalculator.tdee(bmr: bmr, activityLevel: onboardingViewModel.activityLevel)
        return CalorieCalculator.dailyCalorieTarget(tdee: tdee, goal: onboardingViewModel.goal)
    }

    var body: some View {
        VStack(spacing: 24) {
            BMIGaugeView(bmi: bmi, status: bmiStatus)

            VStack(spacing: 8) {
                Text("Daily Calorie Target")
                    .font(.headline)
                Text("\(calorieTarget) kcal")
                    .font(.largeTitle.bold())
            }

            Text("Everything stays on-device. You can edit your profile later at any time.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button("Get Started") {
                onboardingViewModel.completeOnboarding()
            }
            .buttonStyle(.borderedProminent)
            .font(.headline)
            .accessibilityLabel("Get started")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}
