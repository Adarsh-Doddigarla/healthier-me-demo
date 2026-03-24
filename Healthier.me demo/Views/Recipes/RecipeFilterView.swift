import SwiftUI

struct RecipeFilterView: View {
    @Environment(RecipeListViewModel.self) private var viewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                let bindableViewModel = Bindable(viewModel)

                Picker("Region", selection: bindableViewModel.activeFilter.region) {
                    Text("Any").tag(IndianRegion?.none)
                    ForEach(IndianRegion.allCases) { region in
                        Text(region.displayName).tag(IndianRegion?.some(region))
                    }
                }

                Picker("Diet", selection: bindableViewModel.activeFilter.dietType) {
                    Text("Any").tag(DietType?.none)
                    ForEach(DietType.allCases) { diet in
                        Text(diet.displayName).tag(DietType?.some(diet))
                    }
                }

                Picker("Prep Time", selection: bindableViewModel.activeFilter.prepTimeBand) {
                    Text("Any").tag(RecipePrepTimeBand?.none)
                    ForEach(RecipePrepTimeBand.allCases) { band in
                        Text(band.rawValue).tag(RecipePrepTimeBand?.some(band))
                    }
                }

                Picker("Calories", selection: bindableViewModel.activeFilter.calorieBand) {
                    Text("Any").tag(RecipeCalorieBand?.none)
                    ForEach(RecipeCalorieBand.allCases) { band in
                        Text(band.rawValue).tag(RecipeCalorieBand?.some(band))
                    }
                }

                Toggle("Favorites Only", isOn: bindableViewModel.activeFilter.favoritesOnly)
            }
            .navigationTitle("Filters")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}
