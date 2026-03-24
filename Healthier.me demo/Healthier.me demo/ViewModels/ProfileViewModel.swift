import Foundation
import Observation
import SwiftData

@MainActor
@Observable
final class ProfileViewModel {
    let modelContext: ModelContext
    var profile: UserProfile

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        self.profile = ProfileViewModel.fetchOrCreateProfile(in: modelContext)
    }

    var bmi: Double {
        profile.bmi
    }

    var bmiStatus: BMIStatus {
        profile.bmiStatus
    }

    var dailyCalorieTarget: Int {
        profile.dailyCalorieTarget
    }

    var heightDisplay: String {
        if profile.preferMetricUnits {
            return String(format: "%.0f cm", profile.heightCm)
        }

        let totalInches = profile.heightCm / 2.54
        let feet = Int(totalInches / 12)
        let inches = Int((totalInches.truncatingRemainder(dividingBy: 12)).rounded())
        return "\(feet) ft \(inches) in"
    }

    var weightDisplay: String {
        if profile.preferMetricUnits {
            return String(format: "%.1f kg", profile.weightKg)
        }

        let pounds = profile.weightKg * 2.20462
        return String(format: "%.1f lbs", pounds)
    }

    func save() {
        do {
            try modelContext.save()
        } catch {
            print("ProfileViewModel.save error: \(error)")
        }
    }

    func updateWeight(kg: Double) {
        guard kg > 0 else { return }
        profile.weightKg = kg
        save()
    }

    private static func fetchOrCreateProfile(in modelContext: ModelContext) -> UserProfile {
        let profileID = UserProfile.defaultID
        let descriptor = FetchDescriptor<UserProfile>(
            predicate: #Predicate { $0.id == profileID }
        )

        if let existingProfile = try? modelContext.fetch(descriptor).first {
            return existingProfile
        }

        let newProfile = UserProfile()
        modelContext.insert(newProfile)

        do {
            try modelContext.save()
        } catch {
            print("ProfileViewModel.createProfile error: \(error)")
        }

        return newProfile
    }
}
