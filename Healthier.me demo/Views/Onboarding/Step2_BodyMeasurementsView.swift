import SwiftUI

struct Step2_BodyMeasurementsView: View {
    @Environment(OnboardingViewModel.self) private var viewModel
    @State private var useImperialHeight = false
    @State private var useImperialWeight = false

    var body: some View {
        Form {
            Section("Height") {
                Picker("Height Unit", selection: $useImperialHeight) {
                    Text("cm").tag(false)
                    Text("ft/in").tag(true)
                }
                .pickerStyle(.segmented)

                if useImperialHeight {
                    VStack(alignment: .leading) {
                        Text(imperialHeightText)
                            .font(.headline)
                        Slider(value: imperialHeightBinding, in: 48...84, step: 1)
                    }
                } else {
                    VStack(alignment: .leading) {
                        Text("\(Int(viewModel.heightCm)) cm")
                            .font(.headline)
                        Slider(value: Bindable(viewModel).heightCm, in: 120...220, step: 1)
                    }
                }
            }

            Section("Weight") {
                Picker("Weight Unit", selection: $useImperialWeight) {
                    Text("kg").tag(false)
                    Text("lbs").tag(true)
                }
                .pickerStyle(.segmented)

                if useImperialWeight {
                    VStack(alignment: .leading) {
                        Text("\(Int((viewModel.weightKg * 2.20462).rounded())) lbs")
                            .font(.headline)
                        Slider(value: imperialWeightBinding, in: 80...330, step: 1)
                    }
                } else {
                    VStack(alignment: .leading) {
                        Text(String(format: "%.1f kg", viewModel.weightKg))
                            .font(.headline)
                        Slider(value: Bindable(viewModel).weightKg, in: 35...180, step: 0.5)
                    }
                }
            }
        }
    }

    private var imperialHeightBinding: Binding<Double> {
        Binding(
            get: { viewModel.heightCm / 2.54 },
            set: { viewModel.heightCm = $0 * 2.54 }
        )
    }

    private var imperialWeightBinding: Binding<Double> {
        Binding(
            get: { viewModel.weightKg * 2.20462 },
            set: { viewModel.weightKg = $0 / 2.20462 }
        )
    }

    private var imperialHeightText: String {
        let totalInches = Int((viewModel.heightCm / 2.54).rounded())
        return "\(totalInches / 12) ft \(totalInches % 12) in"
    }
}
