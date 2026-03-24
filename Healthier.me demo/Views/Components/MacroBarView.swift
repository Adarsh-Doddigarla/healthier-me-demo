import SwiftUI

struct MacroBarView: View {
    let protein: Double
    let carbs: Double
    let fat: Double

    private var total: Double {
        max(protein + carbs + fat, 1)
    }

    var body: some View {
        HStack(spacing: 0) {
            Rectangle()
                .fill(.green)
                .frame(maxWidth: .infinity)
                .layoutPriority(protein / total)

            Rectangle()
                .fill(.orange)
                .frame(maxWidth: .infinity)
                .layoutPriority(carbs / total)

            Rectangle()
                .fill(.blue)
                .frame(maxWidth: .infinity)
                .layoutPriority(fat / total)
        }
        .frame(height: 12)
        .clipShape(Capsule())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Protein \(Int(protein)) grams, carbs \(Int(carbs)) grams, fat \(Int(fat)) grams")
    }
}
