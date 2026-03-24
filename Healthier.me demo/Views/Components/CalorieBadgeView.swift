import SwiftUI

struct CalorieBadgeView: View {
    let calories: Int

    var body: some View {
        Text("\(calories) kcal")
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color.orange.opacity(0.16))
            .clipShape(Capsule())
            .accessibilityLabel("\(calories) calories")
    }
}
