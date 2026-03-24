import Foundation
import SwiftData

@Model
final class WeightEntry {
    var id: UUID
    var weightKg: Double
    var bmi: Double
    var loggedAt: Date
    var note: String?
    var userProfile: UserProfile?

    init(
        id: UUID = UUID(),
        weightKg: Double,
        bmi: Double,
        loggedAt: Date = .now,
        note: String? = nil,
        userProfile: UserProfile? = nil
    ) {
        self.id = id
        self.weightKg = weightKg
        self.bmi = bmi
        self.loggedAt = loggedAt
        self.note = note
        self.userProfile = userProfile
    }
}
