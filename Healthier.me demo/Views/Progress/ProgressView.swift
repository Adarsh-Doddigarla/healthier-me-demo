import SwiftUI
import Charts

struct ProgressView: View {
    @Environment(ProgressViewModel.self) private var progressViewModel
    @Environment(ProfileViewModel.self) private var profileViewModel
    @Environment(WeeklyPlanViewModel.self) private var weeklyPlanViewModel

    @State private var selectedRange = 30
    @State private var showingWeightEntry = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Picker("Range", selection: $selectedRange) {
                    Text("30D").tag(30)
                    Text("90D").tag(90)
                    Text("180D").tag(180)
                }
                .pickerStyle(.segmented)

                Chart(progressViewModel.chartData(for: selectedRange)) { entry in
                    LineMark(
                        x: .value("Date", entry.loggedAt),
                        y: .value("Weight", entry.weightKg)
                    )
                    .foregroundStyle(.green)

                    LineMark(
                        x: .value("Date", entry.loggedAt),
                        y: .value("BMI", entry.bmi)
                    )
                    .foregroundStyle(.orange)
                }
                .frame(height: 220)

                VStack(alignment: .leading, spacing: 12) {
                    Text("Weekly Summary")
                        .font(.headline)
                    Text("Completion: \(Int(progressViewModel.completionRate * 100))%")
                    Text("Average completed calories: \(averageCompletedCalories) kcal")
                    Text("Latest BMI: \(String(format: "%.1f", profileViewModel.bmi))")
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.gray.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 18))

                Button("Log Current Weight") {
                    showingWeightEntry = true
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
        .navigationTitle("Progress")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    ProfileView()
                } label: {
                    Image(systemName: "person.circle")
                }
            }
        }
        .sheet(isPresented: $showingWeightEntry) {
            WeightLogEntryView()
        }
    }

    private var averageCompletedCalories: Int {
        guard let plan = weeklyPlanViewModel.activePlan else { return 0 }
        let completedMeals = plan.days.flatMap(\.meals).filter(\.isCompleted)
        guard !completedMeals.isEmpty else { return 0 }
        return completedMeals.map(\.actualCalories).reduce(0, +) / completedMeals.count
    }
}
