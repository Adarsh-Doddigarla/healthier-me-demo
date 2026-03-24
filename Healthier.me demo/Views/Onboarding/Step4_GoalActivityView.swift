import SwiftUI

struct Step4_GoalActivityView: View {
    @Environment(OnboardingViewModel.self) private var viewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Choose your goal")
                    .font(.title2.bold())

                ForEach(HealthGoal.allCases) { goal in
                    Button {
                        viewModel.goal = goal
                    } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(goal.displayName)
                                    .font(.headline)
                                Text(goalDescription(goal))
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            Image(systemName: viewModel.goal == goal ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(viewModel.goal == goal ? .green : .secondary)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .buttonStyle(.plain)
                }

                Picker("Activity Level", selection: Bindable(viewModel).activityLevel) {
                    ForEach(ActivityLevel.allCases) { level in
                        Text(level.displayName).tag(level)
                    }
                }
                .accessibilityLabel("Activity level")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private func goalDescription(_ goal: HealthGoal) -> String {
        switch goal {
        case .loseWeight:
            "Create a calorie deficit while keeping meals balanced."
        case .maintainWeight:
            "Match intake to your current energy needs."
        case .gainWeight:
            "Add extra calories for steady weight gain."
        }
    }
}
