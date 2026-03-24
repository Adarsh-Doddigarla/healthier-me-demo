import SwiftUI

struct Step3_PreferencesView: View {
    @Environment(OnboardingViewModel.self) private var viewModel

    private let columns = [GridItem(.adaptive(minimum: 120), spacing: 12)]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Picker("Region", selection: Bindable(viewModel).regionPreference) {
                    ForEach(IndianRegion.allCases) { region in
                        Text(region.displayName).tag(region)
                    }
                }
                .pickerStyle(.segmented)
                .accessibilityLabel("Region preference")

                Picker("Diet Type", selection: Bindable(viewModel).dietType) {
                    ForEach(DietType.allCases) { diet in
                        Text(diet.displayName).tag(diet)
                    }
                }
                .accessibilityLabel("Diet type")

                VStack(alignment: .leading, spacing: 12) {
                    Text("Allergen Exclusions")
                        .font(.headline)

                    LazyVGrid(columns: columns, spacing: 12) {
                        ForEach(AllergenTag.allCases) { allergen in
                            let isSelected = viewModel.allergenExclusions.contains(allergen)

                            Button {
                                toggle(allergen)
                            } label: {
                                Text(allergen.displayName)
                                    .font(.subheadline.weight(.medium))
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .background(isSelected ? Color.green.opacity(0.2) : Color.gray.opacity(0.12))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(allergen.displayName)
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private func toggle(_ allergen: AllergenTag) {
        if let index = viewModel.allergenExclusions.firstIndex(of: allergen) {
            viewModel.allergenExclusions.remove(at: index)
        } else {
            viewModel.allergenExclusions.append(allergen)
        }
    }
}
