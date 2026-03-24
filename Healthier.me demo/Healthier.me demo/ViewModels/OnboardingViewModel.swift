import Foundation
import Observation
import SwiftData

@MainActor
@Observable
final class OnboardingViewModel {
    let modelContext: ModelContext

    var currentStep = 0
    var name = ""
    var age = 25
    var biologicalSex: BiologicalSex = .preferNotToSay
    var heightCm = 170.0
    var weightKg = 70.0
    var regionPreference: IndianRegion = .telangana
    var dietType: DietType = .vegetarian
    var activityLevel: ActivityLevel = .sedentary
    var goal: HealthGoal = .maintainWeight
    var allergenExclusions: [AllergenTag] = []
    var preferMetricUnits = true

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func canProceed(from step: Int) -> Bool {
        switch step {
        case 0:
            !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && (1...120).contains(age)
        case 1:
            heightCm > 0 && weightKg > 0
        case 2:
            true
        case 3:
            true
        case 4:
            true
        default:
            false
        }
    }

    func completeOnboarding() {
        guard canProceed(from: 0), canProceed(from: 1) else { return }

        let profile = fetchOrCreateProfile()
        profile.name = name.trimmingCharacters(in: .whitespacesAndNewlines)
        profile.age = age
        profile.biologicalSex = biologicalSex
        profile.heightCm = heightCm
        profile.weightKg = weightKg
        profile.regionPreference = regionPreference
        profile.dietType = dietType
        profile.activityLevel = activityLevel
        profile.goal = goal
        profile.allergenExclusions = allergenExclusions
        profile.preferMetricUnits = preferMetricUnits
        profile.onboardingCompleted = true

        do {
            try modelContext.save()
        } catch {
            print("OnboardingViewModel.completeOnboarding error: \(error)")
        }
    }

    private func fetchOrCreateProfile() -> UserProfile {
        let profileID = UserProfile.defaultID
        let descriptor = FetchDescriptor<UserProfile>(
            predicate: #Predicate { $0.id == profileID }
        )

        if let existingProfile = try? modelContext.fetch(descriptor).first {
            return existingProfile
        }

        let profile = UserProfile()
        modelContext.insert(profile)
        return profile
    }
}
