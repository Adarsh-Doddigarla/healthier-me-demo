import SwiftUI

struct OnboardingContainerView: View {
    @Environment(OnboardingViewModel.self) private var viewModel

    var body: some View {
        VStack(spacing: 24) {
            SwiftUI.ProgressView(value: Double(viewModel.currentStep + 1), total: 5)
                .tint(.green)
                .accessibilityLabel("Onboarding progress")

            Group {
                switch viewModel.currentStep {
                case 0:
                    Step1_BasicInfoView()
                case 1:
                    Step2_BodyMeasurementsView()
                case 2:
                    Step3_PreferencesView()
                case 3:
                    Step4_GoalActivityView()
                default:
                    OnboardingSummaryView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)

            if viewModel.currentStep < 4 {
                HStack {
                    Button("Back") {
                        viewModel.currentStep = max(0, viewModel.currentStep - 1)
                    }
                    .buttonStyle(.bordered)
                    .disabled(viewModel.currentStep == 0)

                    Spacer()

                    Button("Continue") {
                        viewModel.currentStep = min(4, viewModel.currentStep + 1)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(!viewModel.canProceed(from: viewModel.currentStep))
                }
            }
        }
        .padding()
        .navigationTitle("Welcome")
        .navigationBarTitleDisplayMode(.inline)
    }
}
