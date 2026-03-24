import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            NavigationStack {
                HomeView()
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }

            NavigationStack {
                RecipeListView()
            }
            .tabItem {
                Label("Recipes", systemImage: "book")
            }

            NavigationStack {
                WeeklyPlanView()
            }
            .tabItem {
                Label("Plan", systemImage: "calendar")
            }

            NavigationStack {
                GroceryListView()
            }
            .tabItem {
                Label("Grocery", systemImage: "cart")
            }

            NavigationStack {
                ProgressView()
            }
            .tabItem {
                Label("Progress", systemImage: "chart.line.uptrend.xyaxis")
            }
        }
    }
}

#Preview {
    MainTabView()
}
