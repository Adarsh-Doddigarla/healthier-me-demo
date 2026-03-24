//
//  Healthier_me_demoApp.swift
//  Healthier.me demo
//
//  Created by Vedanth Karre on 22/03/26.
//

import SwiftUI
import SwiftData

@main
struct Healthier_me_demoApp: App {
    private let modelContainer: ModelContainer = {
        let schema = Schema([
            UserProfile.self,
            Meal.self,
            DailyPlan.self,
            WeeklyPlan.self,
            ShoppingItem.self,
            GroceryList.self,
            WeightEntry.self,
            UserFavorites.self
        ])

        do {
            return try ModelContainer(for: schema)
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(modelContainer)
    }
}
