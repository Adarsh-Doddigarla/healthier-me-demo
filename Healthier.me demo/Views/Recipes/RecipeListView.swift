import SwiftUI
import SwiftData

struct RecipeListView: View {
    @Environment(RecipeListViewModel.self) private var viewModel
    @Environment(UserFavorites.self) private var userFavorites
    @Environment(\.modelContext) private var modelContext
    @State private var showingFilters = false

    var body: some View {
        let bindableViewModel = Bindable(viewModel)

        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(viewModel.filteredRecipes) { recipe in
                    NavigationLink {
                        RecipeDetailView()
                            .environment(
                                RecipeDetailViewModel(
                                    modelContext: modelContext,
                                    recipe: recipe,
                                    userFavorites: userFavorites
                                )
                            )
                    } label: {
                        RecipeCardView(recipe: recipe)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
        .navigationTitle("Recipes")
        .searchable(text: bindableViewModel.searchText, prompt: "Search by recipe or ingredient")
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button {
                    showingFilters = true
                } label: {
                    Image(systemName: "line.3.horizontal.decrease.circle")
                }

                Button {
                    viewModel.activeFilter.favoritesOnly.toggle()
                } label: {
                    Image(systemName: viewModel.activeFilter.favoritesOnly ? "heart.fill" : "heart")
                }
            }
        }
        .sheet(isPresented: $showingFilters) {
            RecipeFilterView()
        }
    }
}
