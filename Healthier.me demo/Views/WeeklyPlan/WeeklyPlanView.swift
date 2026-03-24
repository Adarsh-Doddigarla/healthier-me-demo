import SwiftUI

struct WeeklyPlanView: View {
    @Environment(WeeklyPlanViewModel.self) private var viewModel
    @State private var selectedDayIndex = 0

    var body: some View {
        ScrollView {
            if let activePlan = viewModel.activePlan {
                VStack(alignment: .leading, spacing: 20) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(activePlan.days) { day in
                                Button {
                                    selectedDayIndex = day.dayIndex
                                } label: {
                                    VStack(spacing: 8) {
                                        Text(day.date.formatted(.dateTime.weekday(.abbreviated)))
                                            .font(.subheadline.weight(.semibold))
                                        Text(day.date.formatted(.dateTime.day()))
                                            .font(.headline)
                                        Rectangle()
                                            .fill(calorieColor(for: day, target: activePlan.dailyCalorieTarget))
                                            .frame(width: 44, height: 6)
                                            .clipShape(Capsule())
                                    }
                                    .padding()
                                    .background(selectedDayIndex == day.dayIndex ? Color.green.opacity(0.14) : Color.gray.opacity(0.08))
                                    .clipShape(RoundedRectangle(cornerRadius: 16))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    if let selectedDay = activePlan.days.first(where: { $0.dayIndex == selectedDayIndex }) {
                        DayPlanView(dayPlan: selectedDay)
                    }
                }
                .padding()
            } else {
                ContentUnavailableView("No Plan Yet", systemImage: "calendar", description: Text("Generate a weekly plan from Home to get started."))
                    .padding(.top, 80)
            }
        }
        .navigationTitle("Weekly Plan")
        .onAppear {
            selectedDayIndex = viewModel.activePlan?.days.first?.dayIndex ?? 0
        }
    }

    private func calorieColor(for day: DailyPlan, target: Int) -> Color {
        guard target > 0 else { return .gray }
        let delta = abs(day.totalCalories - target)
        let ratio = Double(delta) / Double(target)

        return switch ratio {
        case ..<0.1:
            Color.green
        case ..<0.2:
            Color.orange
        default:
            Color.red
        }
    }
}
