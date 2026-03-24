import Foundation
import Observation
import SwiftData

@MainActor
@Observable
final class WeeklyPlanViewModel {
    let modelContext: ModelContext

    var plans: [WeeklyPlan] = []
    var activePlan: WeeklyPlan?

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        fetchPlans()
    }

    func fetchPlans() {
        let descriptor = FetchDescriptor<WeeklyPlan>(
            sortBy: [SortDescriptor(\.startDate, order: .reverse)]
        )

        do {
            plans = try modelContext.fetch(descriptor)
            activePlan = plans.first
        } catch {
            print("WeeklyPlanViewModel.fetchPlans error: \(error)")
            plans = []
            activePlan = nil
        }
    }

    func toggleMealCompletion(meal: Meal) {
        meal.isCompleted.toggle()
        do {
            try modelContext.save()
            fetchPlans()
        } catch {
            print("WeeklyPlanViewModel.toggleMealCompletion error: \(error)")
        }
    }

    func swapMeal(meal: Meal, newRecipeID: String, newCalories: Int) {
        meal.recipeID = newRecipeID
        meal.actualCalories = newCalories

        if meal.targetCalories == 0 {
            meal.targetCalories = newCalories
        }

        do {
            try modelContext.save()
            fetchPlans()
        } catch {
            print("WeeklyPlanViewModel.swapMeal error: \(error)")
        }
    }

    func deletePlan(_ plan: WeeklyPlan) {
        modelContext.delete(plan)

        do {
            try modelContext.save()
            fetchPlans()
        } catch {
            print("WeeklyPlanViewModel.deletePlan error: \(error)")
        }
    }

    func savePlan(_ plan: WeeklyPlan) {
        modelContext.insert(plan)

        do {
            try modelContext.save()
            fetchPlans()
            activePlan = plan
        } catch {
            print("WeeklyPlanViewModel.savePlan error: \(error)")
        }
    }
}
