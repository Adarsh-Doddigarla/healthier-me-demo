import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var appDependencies: AppDependencies?
    @State private var isShowingSplash = true
    @State private var isShowingAnimatedLogo = false
    @Namespace private var splashNamespace

    var body: some View {
        Group {
            if let appDependencies {
                ZStack(alignment: .topLeading) {
                    RootRouterView()
                        .environment(appDependencies.profileViewModel)
                        .environment(appDependencies.onboardingViewModel)
                        .environment(appDependencies.recipeListViewModel)
                        .environment(appDependencies.weeklyPlanViewModel)
                        .environment(appDependencies.groceryListViewModel)
                        .environment(appDependencies.progressViewModel)
                        .environment(appDependencies.plannerViewModel)
                        .environment(appDependencies.recipeRepository)
                        .environment(appDependencies.userFavorites)
                        .opacity(isShowingSplash ? 0 : 1)

                    if isShowingSplash {
                        SplashScreenView(namespace: splashNamespace) {
                            handleSplashFinished()
                        }
                        .transition(.opacity)
                    }

                    if isShowingAnimatedLogo {
                        Image("appLogo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 36, height: 36)
                            .matchedGeometryEffect(id: "appLogoHero", in: splashNamespace)
                            .padding(.top, 18)
                            .padding(.leading, 16)
                            .allowsHitTesting(false)
                    }
                }
            } else {
                SwiftUI.ProgressView("Loading")
                    .task {
                        if appDependencies == nil {
                            appDependencies = AppDependencies(modelContext: modelContext)
                        }
                    }
            }
        }
    }

    private func handleSplashFinished() {
        isShowingAnimatedLogo = true

        withAnimation(.spring(response: 0.8, dampingFraction: 0.86)) {
            isShowingSplash = false
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
            withAnimation(.easeOut(duration: 0.2)) {
                isShowingAnimatedLogo = false
            }
        }
    }
}

private struct RootRouterView: View {
    @Environment(ProfileViewModel.self) private var profileViewModel

    var body: some View {
        MainTabView()
            .fullScreenCover(isPresented: onboardingBinding) {
                NavigationStack {
                    OnboardingContainerView()
                }
                    .interactiveDismissDisabled()
            }
    }

    private var onboardingBinding: Binding<Bool> {
        Binding(
            get: { !profileViewModel.profile.onboardingCompleted },
            set: { isPresented in
                if !isPresented {
                    profileViewModel.profile.onboardingCompleted = true
                    profileViewModel.save()
                }
            }
        )
    }
}

@MainActor
private final class AppDependencies {
    let recipeRepository: RecipeRepository
    let userFavorites: UserFavorites
    let profileViewModel: ProfileViewModel
    let onboardingViewModel: OnboardingViewModel
    let recipeListViewModel: RecipeListViewModel
    let weeklyPlanViewModel: WeeklyPlanViewModel
    let groceryListViewModel: GroceryListViewModel
    let progressViewModel: ProgressViewModel
    let plannerViewModel: PlannerViewModel

    init(modelContext: ModelContext) {
        let favorites = Self.fetchOrCreateFavorites(in: modelContext)
        let recipeRepository = RecipeRepository()

        self.recipeRepository = recipeRepository
        self.userFavorites = favorites
        self.profileViewModel = ProfileViewModel(modelContext: modelContext)
        self.onboardingViewModel = OnboardingViewModel(modelContext: modelContext)
        self.recipeListViewModel = RecipeListViewModel(
            modelContext: modelContext,
            recipeRepository: recipeRepository,
            userFavorites: favorites
        )
        self.weeklyPlanViewModel = WeeklyPlanViewModel(modelContext: modelContext)
        self.groceryListViewModel = GroceryListViewModel(modelContext: modelContext)
        self.progressViewModel = ProgressViewModel(modelContext: modelContext)
        self.plannerViewModel = PlannerViewModel(modelContext: modelContext)
    }

    private static func fetchOrCreateFavorites(in modelContext: ModelContext) -> UserFavorites {
        let favoritesID = UserFavorites.defaultID
        let descriptor = FetchDescriptor<UserFavorites>(
            predicate: #Predicate { $0.id == favoritesID }
        )

        if let favorites = try? modelContext.fetch(descriptor).first {
            return favorites
        }

        let favorites = UserFavorites()
        modelContext.insert(favorites)

        do {
            try modelContext.save()
        } catch {
            print("AppDependencies.fetchOrCreateFavorites error: \(error)")
        }

        return favorites
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [
            UserProfile.self,
            Meal.self,
            DailyPlan.self,
            WeeklyPlan.self,
            ShoppingItem.self,
            GroceryList.self,
            WeightEntry.self,
            UserFavorites.self
        ], inMemory: true)
}
