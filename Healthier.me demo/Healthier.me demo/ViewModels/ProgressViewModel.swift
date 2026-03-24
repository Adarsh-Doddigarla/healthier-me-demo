import Foundation
import Observation
import SwiftData

@MainActor
@Observable
final class ProgressViewModel {
    let modelContext: ModelContext

    var weightEntries: [WeightEntry] = []

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        fetchWeightEntries()
    }

    func fetchWeightEntries() {
        let descriptor = FetchDescriptor<WeightEntry>(
            sortBy: [SortDescriptor(\.loggedAt, order: .reverse)]
        )

        do {
            weightEntries = try modelContext.fetch(descriptor)
        } catch {
            print("ProgressViewModel.fetchWeightEntries error: \(error)")
            weightEntries = []
        }
    }

    func logWeight(kg: Double, note: String?) {
        guard kg > 0 else { return }

        let profile = fetchOrCreateProfile()
        profile.weightKg = kg

        let entry = WeightEntry(
            weightKg: kg,
            bmi: CalorieCalculator.bmi(weightKg: kg, heightCm: profile.heightCm),
            loggedAt: .now,
            note: note?.trimmingCharacters(in: .whitespacesAndNewlines),
            userProfile: profile
        )

        modelContext.insert(entry)

        do {
            try modelContext.save()
            fetchWeightEntries()
        } catch {
            print("ProgressViewModel.logWeight error: \(error)")
        }
    }

    func chartData(for range: Int) -> [WeightEntry] {
        let cutoff = Calendar.current.date(byAdding: .day, value: -range, to: .now) ?? .distantPast
        return weightEntries
            .filter { $0.loggedAt >= cutoff }
            .sorted { $0.loggedAt < $1.loggedAt }
    }

    var completionRate: Double {
        let plans = fetchWeeklyPlans()
        guard let currentWeekPlan = plans.first(where: { Calendar.current.isDate($0.startDate, equalTo: startOfWeek(for: .now), toGranularity: .day) }) ?? plans.first else {
            return 0
        }

        let meals = currentWeekPlan.days.flatMap(\.meals)
        guard !meals.isEmpty else { return 0 }

        let completedMeals = meals.filter(\.isCompleted).count
        return Double(completedMeals) / Double(meals.count)
    }

    private func fetchWeeklyPlans() -> [WeeklyPlan] {
        let descriptor = FetchDescriptor<WeeklyPlan>(
            sortBy: [SortDescriptor(\.startDate, order: .reverse)]
        )

        return (try? modelContext.fetch(descriptor)) ?? []
    }

    private func fetchOrCreateProfile() -> UserProfile {
        let profileID = UserProfile.defaultID
        let descriptor = FetchDescriptor<UserProfile>(
            predicate: #Predicate { $0.id == profileID }
        )

        if let profile = try? modelContext.fetch(descriptor).first {
            return profile
        }

        let profile = UserProfile()
        modelContext.insert(profile)
        return profile
    }

    private func startOfWeek(for date: Date) -> Date {
        var calendar = Calendar.current
        calendar.firstWeekday = 2
        let components = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: date)
        return calendar.date(from: components) ?? date
    }
}
