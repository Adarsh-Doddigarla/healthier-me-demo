import SwiftUI

struct ProfileView: View {
    @Environment(ProfileViewModel.self) private var viewModel

    var body: some View {
        Form {
            Section {
                BMIGaugeView(bmi: viewModel.bmi, status: viewModel.bmiStatus)
                    .frame(maxWidth: .infinity)
            }

            Section("Basic") {
                TextField("Name", text: profileBinding(\.name))
                Stepper(value: profileBinding(\.age), in: 1...120) {
                    Text("Age: \(viewModel.profile.age)")
                }

                Picker("Biological Sex", selection: profileBinding(\.biologicalSex)) {
                    ForEach(BiologicalSex.allCases) { sex in
                        Text(sex.displayName).tag(sex)
                    }
                }
            }

            Section("Body") {
                VStack(alignment: .leading) {
                    Text(viewModel.heightDisplay)
                    Slider(value: profileBinding(\.heightCm), in: 120...220, step: 1)
                }

                VStack(alignment: .leading) {
                    Text(viewModel.weightDisplay)
                    Slider(value: profileBinding(\.weightKg), in: 35...180, step: 0.5)
                }

                Toggle("Prefer Metric Units", isOn: profileBinding(\.preferMetricUnits))
            }

            Section("Preferences") {
                Picker("Region", selection: profileBinding(\.regionPreference)) {
                    ForEach(IndianRegion.allCases) { region in
                        Text(region.displayName).tag(region)
                    }
                }

                Picker("Diet Type", selection: profileBinding(\.dietType)) {
                    ForEach(DietType.allCases) { diet in
                        Text(diet.displayName).tag(diet)
                    }
                }

                Picker("Goal", selection: profileBinding(\.goal)) {
                    ForEach(HealthGoal.allCases) { goal in
                        Text(goal.displayName).tag(goal)
                    }
                }

                Picker("Activity", selection: profileBinding(\.activityLevel)) {
                    ForEach(ActivityLevel.allCases) { level in
                        Text(level.displayName).tag(level)
                    }
                }
            }
        }
        .navigationTitle("Profile")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    viewModel.save()
                }
            }
        }
    }

    private func profileBinding<Value>(_ keyPath: ReferenceWritableKeyPath<UserProfile, Value>) -> Binding<Value> {
        Binding(
            get: { viewModel.profile[keyPath: keyPath] },
            set: { viewModel.profile[keyPath: keyPath] = $0 }
        )
    }
}
