import SwiftUI

struct Step1_BasicInfoView: View {
    @Environment(OnboardingViewModel.self) private var viewModel

    var body: some View {
        Form {
            TextField("Name", text: Bindable(viewModel).name)
                .textInputAutocapitalization(.words)
                .accessibilityLabel("Name")

            Stepper(value: Bindable(viewModel).age, in: 1...120) {
                Text("Age: \(viewModel.age)")
            }
            .accessibilityLabel("Age")

            Picker("Biological Sex", selection: Bindable(viewModel).biologicalSex) {
                ForEach(BiologicalSex.allCases) { sex in
                    Text(sex.displayName).tag(sex)
                }
            }
            .accessibilityLabel("Biological sex")
        }
    }
}
