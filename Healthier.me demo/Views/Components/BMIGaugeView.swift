import SwiftUI

struct BMIGaugeView: View {
    let bmi: Double
    let status: BMIStatus

    private var progress: Double {
        min(max(bmi / 40, 0), 1)
    }

    private var statusColor: Color {
        switch status {
        case .underweight:
            .blue
        case .normal:
            .green
        case .overweight:
            .orange
        case .obese:
            .red
        }
    }

    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .trim(from: 0.5, to: 1.0)
                    .stroke(.gray.opacity(0.2), style: StrokeStyle(lineWidth: 18, lineCap: .round))

                Circle()
                    .trim(from: 0.5, to: 0.5 + (progress / 2))
                    .stroke(statusColor, style: StrokeStyle(lineWidth: 18, lineCap: .round))
            }
            .rotationEffect(.degrees(180))
            .frame(width: 180, height: 100)
            .accessibilityHidden(true)

            Text(String(format: "%.1f", bmi))
                .font(.title.bold())

            Text(status.label)
                .font(.headline)
                .foregroundStyle(statusColor)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("BMI \(String(format: "%.1f", bmi)), \(status.label)")
    }
}
